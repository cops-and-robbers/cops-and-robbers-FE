import 'dart:async';

import 'package:cops_and_robbers/core/errors/app_exception.dart';
import 'package:cops_and_robbers/features/purchase/domain/entities/purchase_outcome.dart';
import 'package:cops_and_robbers/features/purchase/domain/entities/purchase_verification.dart';
import 'package:cops_and_robbers/features/purchase/domain/entities/store_purchase.dart';
import 'package:cops_and_robbers/features/purchase/domain/repositories/store_gateway.dart';
import 'package:cops_and_robbers/features/purchase/domain/repositories/purchase_repository.dart';
import 'package:cops_and_robbers/features/purchase/domain/usecases/purchase_coordinator.dart';
import 'package:flutter_test/flutter_test.dart';

/// 서버 자리. 다음 응답이나 예외를 정해 두고, [hold]로 응답을 붙잡아 둘 수 있다.
class _FakePurchaseRepository implements PurchaseRepository {
  PurchaseVerification? next;
  Object? error;
  Completer<PurchaseVerification>? _held;

  int appleCalls = 0;
  int googleCalls = 0;
  ({String productId, String purchaseToken})? lastGoogle;

  int get verifyCalls => appleCalls + googleCalls;

  void hold() => _held = Completer<PurchaseVerification>();
  void release(PurchaseVerification v) => _held!.complete(v);

  Future<PurchaseVerification> _respond() async {
    if (_held != null) return _held!.future;
    if (error != null) throw error!;
    return next!;
  }

  @override
  Future<PurchaseVerification> verifyApplePurchase({
    required String transactionId,
  }) {
    appleCalls++;
    return _respond();
  }

  @override
  Future<PurchaseVerification> verifyGooglePurchase({
    required String productId,
    required String purchaseToken,
  }) {
    googleCalls++;
    lastGoogle = (productId: productId, purchaseToken: purchaseToken);
    return _respond();
  }

  @override
  Future<String> getAccountToken() => throw UnimplementedError();

  @override
  Future<Map<String, int>> getTicketProducts() => throw UnimplementedError();

  @override
  Future<int> getTicketCount() => throw UnimplementedError();
}

/// 스토어 자리. 마무리된 거래를 [finished]에 쌓는다.
class _FakeStoreGateway implements StoreGateway {
  final finished = <StorePurchase>[];
  Object? finishError;

  @override
  Future<void> finish(StorePurchase purchase) async {
    if (finishError != null) throw finishError!;
    finished.add(purchase);
  }

  @override
  Stream<StorePurchase> get purchases => const Stream.empty();

  @override
  Future<List<StoreProduct>> queryProducts(Set<String> ids) =>
      throw UnimplementedError();

  @override
  Future<void> buy(
    StoreProduct product, {
    required String accountToken,
    required bool consumable,
  }) => throw UnimplementedError();
}

StorePurchase applePurchased(String? transactionId) => StorePurchase(
  productId: 'credits_10',
  platform: StorePlatform.apple,
  status: StorePurchaseStatus.purchased,
  transactionId: transactionId,
  needsFinish: true,
);

StorePurchase googlePurchased(
  String purchaseToken, {
  String productId = 'credits_10',
}) => StorePurchase(
  productId: productId,
  platform: StorePlatform.google,
  status: StorePurchaseStatus.purchased,
  purchaseToken: purchaseToken,
  needsFinish: true,
);

const _granted = PurchaseVerification(
  result: PurchaseResult.granted,
  finish: true,
);

void main() {
  late _FakePurchaseRepository repo;
  late _FakeStoreGateway gateway;
  late PurchaseCoordinator coordinator;

  setUp(() {
    repo = _FakePurchaseRepository();
    gateway = _FakeStoreGateway();
    coordinator = PurchaseCoordinator(repository: repo, gateway: gateway);
  });

  group('서버가 처리를 끝낸 구매', () {
    // 방장이 10크레딧을 결제했고 서버가 바로 지급한 경우
    test('handle_finishes_store_purchase_when_server_grants', () async {
      repo.next = _granted;

      final outcome = await coordinator.handle(applePurchased('tx-1'));

      expect(outcome, PurchaseOutcome.completed);
      expect(gateway.finished.map((p) => p.transactionId), ['tx-1']);
    });

    // 결제 직후 앱이 꺼졌다가 다시 켜져, 스토어가 같은 거래를 다시 올린 경우.
    // 서버는 이미 지급했다고 답하고, 앱은 남아 있던 거래를 정리해야 한다.
    test(
      'handle_finishes_store_purchase_when_server_says_already_granted',
      () async {
        repo.next = const PurchaseVerification(
          result: PurchaseResult.alreadyGranted,
          finish: true,
        );

        expect(
          await coordinator.handle(applePurchased('tx-1')),
          PurchaseOutcome.completed,
        );
        expect(gateway.finished, hasLength(1));
      },
    );

    // 결제한 뒤 환불받았는데 거래가 기기에 남아 있는 경우.
    // 지급할 것은 없지만 거래를 정리하지 않으면 앱을 켤 때마다 다시 올라온다.
    test('handle_finishes_store_purchase_when_server_says_refunded', () async {
      repo.next = const PurchaseVerification(
        result: PurchaseResult.refunded,
        finish: true,
      );

      expect(
        await coordinator.handle(googlePurchased('tok-1')),
        PurchaseOutcome.completed,
      );
      expect(gateway.finished, hasLength(1));
    });

    // 안드로이드에서 서버가 구매를 확인하며 먼저 소비 처리해,
    // 앱의 마무리 호출이 "보유하지 않은 상품" 오류로 끝난 경우. 지급은 끝났다.
    test(
      'handle_returns_completed_when_store_finish_fails_after_server_grant',
      () async {
        repo.next = _granted;
        gateway.finishError = Exception('item not owned');

        expect(
          await coordinator.handle(googlePurchased('tok-1')),
          PurchaseOutcome.completed,
        );
      },
    );

    test(
      'handle_sends_purchase_token_and_product_id_when_platform_is_google',
      () async {
        repo.next = _granted;

        await coordinator.handle(
          googlePurchased('tok-1', productId: 'credits_10'),
        );

        expect(repo.lastGoogle, (
          productId: 'credits_10',
          purchaseToken: 'tok-1',
        ));
        expect(repo.appleCalls, 0);
      },
    );
  });

  group('아직 끝나지 않은 구매', () {
    // 편의점 결제처럼 Google 쪽 결제가 아직 끝나지 않은 경우
    test(
      'handle_leaves_purchase_unfinished_when_server_says_pending',
      () async {
        repo.next = const PurchaseVerification(
          result: PurchaseResult.pending,
          finish: false,
        );

        expect(
          await coordinator.handle(googlePurchased('tok-1')),
          PurchaseOutcome.pending,
        );
        expect(gateway.finished, isEmpty);
      },
    );

    // 결제는 됐는데 지하철에서 네트워크가 끊겨 서버 확인을 못 받은 경우.
    // 거래를 남겨 둬야 다음에 다시 확인할 수 있다.
    test(
      'handle_leaves_purchase_unfinished_when_server_is_unreachable',
      () async {
        repo.error = const NetworkException(message: '네트워크 연결 없음');

        expect(
          await coordinator.handle(applePurchased('tx-1')),
          PurchaseOutcome.confirmationDelayed,
        );
        expect(gateway.finished, isEmpty);
      },
    );

    // 네트워크가 끊겨 확인을 못 받은 뒤, 연결이 돌아와 같은 거래가 다시 올라온 경우
    test('handle_completes_purchase_when_it_arrives_again_after_a_failed_confirmation', () async {
      repo.error = const NetworkException(message: '네트워크 연결 없음');
      await coordinator.handle(applePurchased('tx-1'));

      repo.error = null;
      repo.next = _granted;

      expect(
        await coordinator.handle(applePurchased('tx-1')),
        PurchaseOutcome.completed,
      );
      expect(repo.verifyCalls, 2);
      expect(gateway.finished, hasLength(1));
    });

    // 미성년자 계정의 "구매 요청"처럼 스토어가 승인 대기를 알려 준 경우
    test('handle_does_not_call_server_when_store_reports_pending', () async {
      const purchase = StorePurchase(
        productId: 'credits_10',
        platform: StorePlatform.apple,
        status: StorePurchaseStatus.pending,
      );

      expect(await coordinator.handle(purchase), PurchaseOutcome.pending);
      expect(repo.verifyCalls, 0);
      expect(gateway.finished, isEmpty);
    });
  });

  group('결제가 되지 않은 구매', () {
    // 방장이 결제 창을 닫은 경우
    test('handle_finishes_without_calling_server_when_user_cancels', () async {
      const purchase = StorePurchase(
        productId: 'credits_10',
        platform: StorePlatform.apple,
        status: StorePurchaseStatus.canceled,
        needsFinish: true,
      );

      expect(await coordinator.handle(purchase), PurchaseOutcome.canceled);
      expect(repo.verifyCalls, 0);
      expect(gateway.finished, hasLength(1));
    });

    // 카드 한도 초과 등으로 스토어가 결제 실패를 알려 준 경우
    test('handle_returns_failed_when_store_reports_failure', () async {
      const purchase = StorePurchase(
        productId: 'credits_10',
        platform: StorePlatform.google,
        status: StorePurchaseStatus.failed,
      );

      expect(await coordinator.handle(purchase), PurchaseOutcome.failed);
      expect(repo.verifyCalls, 0);
      expect(gateway.finished, isEmpty);
    });

    // 스토어가 거래 번호 없이 구매 완료를 알려 준 경우 (플러그인은 번호가
    // 0 이하면 null을 준다). 서버에 확인할 수 없으므로 거래를 남겨 둔다.
    test(
      'handle_returns_failed_without_finishing_when_transaction_id_is_missing',
      () async {
        expect(
          await coordinator.handle(applePurchased(null)),
          PurchaseOutcome.failed,
        );
        expect(repo.verifyCalls, 0);
        expect(gateway.finished, isEmpty);
      },
    );
  });

  // 구매 직후 스트림과 앱 재개 때의 복구가 같은 거래를 거의 동시에 올린 경우.
  // 서버 확인이 두 번 나가면 안 된다.
  test(
    'handle_calls_server_once_when_same_purchase_arrives_twice_at_once',
    () async {
      repo.hold();

      final first = coordinator.handle(applePurchased('tx-1'));
      final second = coordinator.handle(applePurchased('tx-1'));
      repo.release(_granted);

      expect(await first, PurchaseOutcome.completed);
      expect(await second, PurchaseOutcome.completed);
      expect(repo.verifyCalls, 1);
      expect(gateway.finished, hasLength(1));
    },
  );

  // 방장이 두 번 연달아 결제해 서로 다른 거래 두 건이 함께 올라온 경우.
  // 둘은 따로 확인받아야 한다.
  test(
    'handle_confirms_each_purchase_when_two_different_purchases_arrive',
    () async {
      repo.next = _granted;

      await Future.wait([
        coordinator.handle(applePurchased('tx-1')),
        coordinator.handle(applePurchased('tx-2')),
      ]);

      expect(repo.verifyCalls, 2);
      expect(gateway.finished.map((p) => p.transactionId), ['tx-1', 'tx-2']);
    },
  );
}
