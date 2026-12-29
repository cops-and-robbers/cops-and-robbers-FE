import 'package:cops_and_robbers/core/errors/app_exception.dart';
import 'package:cops_and_robbers/features/purchase/domain/entities/purchase_outcome.dart';
import 'package:cops_and_robbers/features/purchase/domain/entities/purchase_verification.dart';
import 'package:cops_and_robbers/features/purchase/domain/entities/store_purchase.dart';
import 'package:cops_and_robbers/features/purchase/domain/repositories/store_gateway.dart';
import 'package:cops_and_robbers/features/purchase/domain/usecases/purchase_coordinator.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../purchase_fakes.dart';

void main() {
  late FakePurchaseRepository repo;
  late FakeStoreGateway gateway;
  late PurchaseCoordinator coordinator;

  setUp(() {
    repo = FakePurchaseRepository();
    gateway = FakeStoreGateway();
    coordinator = PurchaseCoordinator(repository: repo, gateway: gateway);
  });

  group('서버가 처리를 끝낸 구매', () {
    // 방장이 10크레딧을 결제했고 서버가 바로 지급한 경우
    test('handle_finishes_store_purchase_when_server_grants', () async {
      repo.next = granted;

      final outcome = await coordinator.handle(applePurchased('tx-1'));

      expect(outcome, PurchaseOutcome.granted);
      expect(gateway.finished.map((p) => p.transactionId), ['tx-1']);
    });

    // 결제 직후 앱이 꺼졌다가 다시 켜져, 스토어가 같은 거래를 다시 올린 경우.
    // 서버는 이미 지급했다고 답하고, 앱은 남아 있던 거래를 정리해야 한다.
    test(
      'handle_finishes_store_purchase_when_server_says_alreadygranted',
      () async {
        repo.next = const PurchaseVerification(
          result: PurchaseResult.alreadyGranted,
          finish: true,
        );

        expect(
          await coordinator.handle(applePurchased('tx-1')),
          PurchaseOutcome.granted,
        );
        expect(gateway.finished, hasLength(1));
      },
    );

    // 결제한 뒤 환불받았는데 거래가 기기에 남아 있는 경우.
    // "구매 완료"라고 알리면 안 되지만, 거래를 정리하지 않으면 앱을 켤 때마다
    // 다시 올라온다.
    test(
      'handle_reports_refunded_and_finishes_when_already_refunded',
      () async {
        repo.next = const PurchaseVerification(
          result: PurchaseResult.refunded,
          finish: true,
        );

        expect(
          await coordinator.handle(googlePurchased('tok-1')),
          PurchaseOutcome.refunded,
        );
        expect(gateway.finished, hasLength(1));
      },
    );

    // 친구 폰에서 친구가 결제하다 멈춘 거래가, 내 계정으로 로그인한 뒤 올라온
    // 경우. 티켓은 친구에게 갔으므로 나에게 "구매 완료"라고 하면 안 된다.
    test(
      'handle_reports_granted_to_owner_and_finishes_when_other_account_paid',
      () async {
        repo.next = const PurchaseVerification(
          result: PurchaseResult.grantedToOwner,
          finish: true,
        );

        expect(
          await coordinator.handle(applePurchased('tx-1')),
          PurchaseOutcome.grantedToOwner,
        );
        expect(gateway.finished, hasLength(1));
      },
    );

    // 편의점 결제를 고르고 돈을 내지 않아 취소된 경우. 환불이 아니고,
    // 결제 창을 직접 닫은 것과도 다르다.
    test(
      'handle_reports_payment_canceled_and_finishes_when_payment_was_canceled',
      () async {
        repo.next = const PurchaseVerification(
          result: PurchaseResult.canceled,
          finish: true,
        );

        expect(
          await coordinator.handle(googlePurchased('tok-1')),
          PurchaseOutcome.paymentCanceled,
        );
        expect(gateway.finished, hasLength(1));
      },
    );

    // 서버가 먼저 바뀌어 이 버전이 모르는 결과로 끝낸 경우.
    // 지급됐는지 알 수 없으니 "지급"이라고 하지 않는다.
    test(
      'handle_reports_closed_when_server_finishes_with_unknown_result',
      () async {
        repo.next = const PurchaseVerification(
          result: PurchaseResult.unknown,
          finish: true,
        );

        expect(
          await coordinator.handle(applePurchased('tx-1')),
          PurchaseOutcome.closed,
        );
        expect(gateway.finished, hasLength(1));
      },
    );

    // 안드로이드에서 서버가 구매를 확인하며 먼저 소비 처리해,
    // 앱의 마무리 호출이 "보유하지 않은 상품" 오류로 끝난 경우. 지급은 끝났다.
    test(
      'handle_returns_granted_when_store_finish_fails_after_server_grant',
      () async {
        repo.next = granted;
        gateway.finishError = Exception('item not owned');

        expect(
          await coordinator.handle(googlePurchased('tok-1')),
          PurchaseOutcome.granted,
        );
      },
    );

    test(
      'handle_sends_purchase_token_and_product_id_when_platform_is_google',
      () async {
        repo.next = granted;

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

    // 앱 밖에서 산 구매처럼 주인을 몰라 서버가 보류한 경우.
    // 운영자가 연결해 주면 다시 확인해야 하므로 거래를 남긴다.
    test('handle_leaves_purchase_unfinished_when_server_holds_it', () async {
      repo.next = const PurchaseVerification(
        result: PurchaseResult.held,
        finish: false,
      );

      expect(
        await coordinator.handle(applePurchased('tx-1')),
        PurchaseOutcome.confirmationDelayed,
      );
      expect(gateway.finished, isEmpty);
    });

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
      repo.next = granted;

      expect(
        await coordinator.handle(applePurchased('tx-1')),
        PurchaseOutcome.granted,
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

  group('서버가 조회하지 못한 구매', () {
    const notFound = ServerException(
      message: 'not found',
      code: 'PURCHASE_NOT_FOUND',
    );

    // 스토어에 없는 거래라고 답한 뒤 앱을 여러 번 오간 경우. 다시 보내도
    // 답이 같으니 서버를 부르지 않고, 안내도 되풀이하지 않는다.
    test('handle_asks_server_only_once_when_purchase_is_not_found', () async {
      repo.error = notFound;

      expect(
        await coordinator.handle(applePurchased('tx-1')),
        PurchaseOutcome.notFound,
      );
      expect(await coordinator.handle(applePurchased('tx-1')), isNull);
      expect(repo.verifyCalls, 1);
      expect(gateway.finished, isEmpty);
    });

    // 그 상품을 다시 사려는 경우. 앞 거래가 남아 있어 스토어가 막으므로
    // "자동으로 들어와요" 대신 문의로 보낸다. 다른 상품은 살 수 있다.
    test('buy_reports_not_found_only_for_the_product_that_is_stuck', () async {
      repo.error = notFound;
      await coordinator.handle(googlePurchased('tok-1', productId: ticket5.id));

      expect(await coordinator.buy(ticket5), PurchaseOutcome.notFound);
      expect(gateway.accountTokens, isEmpty);

      const ticket1 = StoreProduct(
        id: 'ticket_1',
        price: '₩1,000',
        rawPrice: 1000,
        currencyCode: 'KRW',
        currencySymbol: '₩',
      );
      expect(await coordinator.buy(ticket1), isNull);
    });

    // 스토어가 잠깐 멈춘 경우와, 서버에 주소가 없어 코드 없이 404가 온 경우.
    // 둘 다 나중에 다시 보내야 한다.
    for (final (name, error) in [
      (
        'store_is_unavailable',
        const ServerException(message: '503', code: 'STORE_UNAVAILABLE'),
      ),
      ('404_has_no_error_code', const ServerException(message: '404')),
    ]) {
      test('handle_sends_purchase_again_later_when_$name', () async {
        repo.error = error;
        expect(
          await coordinator.handle(applePurchased('tx-1')),
          PurchaseOutcome.confirmationDelayed,
        );
        expect(gateway.finished, isEmpty);

        repo.error = null;
        repo.next = granted;
        expect(
          await coordinator.handle(applePurchased('tx-1')),
          PurchaseOutcome.granted,
        );
      });
    }
  });

  group('결제가 되지 않은 구매', () {
    // 방장이 결제 창을 닫은 경우. iOS는 취소에 거래 번호가 없어 마무리를 부르면
    // 플러그인이 죽고, Android는 확인받지 않은 구매를 확정해 버릴 수 있다.
    test('handle_does_not_finish_when_user_cancels', () async {
      const purchase = StorePurchase(
        productId: 'credits_10',
        platform: StorePlatform.apple,
        status: StorePurchaseStatus.canceled,
      );

      expect(await coordinator.handle(purchase), PurchaseOutcome.canceled);
      expect(repo.verifyCalls, 0);
      expect(gateway.finished, isEmpty);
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

    // 스토어가 거래 번호 없이 구매 완료를 알려 준 경우. 돈은 나갔을 수 있어
    // "실패"라고 하지 않고, 거래를 남겨 다음 재확인에서 찾는다.
    test(
      'handle_reports_delayed_without_finishing_when_transaction_id_is_missing',
      () async {
        expect(
          await coordinator.handle(applePurchased(null)),
          PurchaseOutcome.confirmationDelayed,
        );
        expect(repo.verifyCalls, 0);
        expect(gateway.finished, isEmpty);
      },
    );

    // 지난번에 확인을 못 받은 5장 팩을 안드로이드에서 다시 산 경우.
    // Play는 "이미 보유"라고 답한다. 남은 거래를 다시 확인해야 풀린다.
    test('handle_rechecks_leftovers_when_play_says_already_owned', () async {
      const purchase = StorePurchase(
        productId: '',
        platform: StorePlatform.google,
        status: StorePurchaseStatus.alreadyOwned,
      );

      expect(
        await coordinator.handle(purchase),
        PurchaseOutcome.confirmationDelayed,
      );
      expect(gateway.recheckCalls, 1);
    });
  });

  group('결제 시작', () {
    // 서버가 구매자를 대조할 수 있도록, 받은 UUID를 그대로 넘겨야 한다
    test('buy_passes_server_account_token_to_store', () async {
      expect(await coordinator.buy(ticket5), isNull);
      expect(gateway.accountTokens, [repo.accountToken]);
    });

    // iOS는 UUID가 아닌 계정 값을 오류 없이 빠뜨린다. 그러면 돈을 냈는데
    // 누가 샀는지 모르는 구매가 된다.
    test('buy_does_not_open_sheet_when_account_token_is_not_uuid', () async {
      repo.accountToken = 'user-42';

      expect(await coordinator.buy(ticket5), PurchaseOutcome.failed);
      expect(gateway.accountTokens, isEmpty);
    });

    // 지난번에 확인을 못 받은 5장 팩을 아이폰에서 다시 산 경우.
    // 플러그인이 결제 창을 열지 않고 오류를 낸다.
    test('buy_rechecks_leftovers_when_same_product_is_unfinished', () async {
      gateway.buyError = const UnfinishedPurchaseException();

      expect(
        await coordinator.buy(ticket5),
        PurchaseOutcome.confirmationDelayed,
      );
      expect(gateway.recheckCalls, 1);
    });

    test('buy_reports_failed_when_sheet_cannot_open', () async {
      gateway.buyError = const ServerException(message: '결제 창 열기 실패');

      expect(await coordinator.buy(ticket5), PurchaseOutcome.failed);
    });
  });

  // 구매 직후 스트림과 앱 재개 때의 복구가 같은 거래를 거의 동시에 올린 경우.
  // 서버 확인이 두 번 나가면 안 된다.
  test(
    'handle_calls_server_once_when_same_purchase_arrives_twice_at_once',
    () async {
      repo.hold();

      final first = coordinator.handle(applePurchased('tx-1'));
      final second = coordinator.handle(applePurchased('tx-1'));
      repo.release(granted);

      expect(await first, PurchaseOutcome.granted);
      expect(await second, PurchaseOutcome.granted);
      expect(repo.verifyCalls, 1);
      expect(gateway.finished, hasLength(1));
    },
  );

  // 방장이 두 번 연달아 결제해 서로 다른 거래 두 건이 함께 올라온 경우.
  // 둘은 따로 확인받아야 한다.
  test(
    'handle_confirms_each_purchase_when_two_different_purchases_arrive',
    () async {
      repo.next = granted;

      await Future.wait([
        coordinator.handle(applePurchased('tx-1')),
        coordinator.handle(applePurchased('tx-2')),
      ]);

      expect(repo.verifyCalls, 2);
      expect(gateway.finished.map((p) => p.transactionId), ['tx-1', 'tx-2']);
    },
  );
}
