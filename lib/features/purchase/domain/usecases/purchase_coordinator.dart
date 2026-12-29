import 'package:flutter/foundation.dart';

import '../../../../core/errors/app_exception.dart';
import '../entities/purchase_outcome.dart';
import '../entities/purchase_verification.dart';
import '../entities/store_purchase.dart';
import '../repositories/store_gateway.dart';
import '../repositories/purchase_repository.dart';

/// 스토어 구매를 서버 확인까지 이어 주는 처리기
///
/// 규칙은 하나다. **서버가 끝내도 된다고 할 때만 스토어 거래를 마무리한다.**
/// 마무리하지 않은 거래는 스토어에 남아 있어 [recheck]로 다시 확인할 수 있다.
///
/// 취소·실패한 거래는 마무리하지 않는다. iOS는 취소에 거래 번호가 없어
/// 플러그인이 죽고, Android는 확인받지 않은 구매를 확정해 버릴 수 있다.
class PurchaseCoordinator {
  static const _tag = '[Purchase]';
  static final _uuid = RegExp(
    r'^[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}$',
    caseSensitive: false,
  );

  final PurchaseRepository _repository;
  final StoreGateway _gateway;

  /// 처리 중인 거래. 같은 거래가 겹쳐 올라오면 서버를 다시 부르지 않고
  /// 진행 중인 처리의 결과를 함께 기다린다.
  final _inFlight = <String, Future<PurchaseOutcome>>{};

  /// 서버가 스토어에 없다고 답한 거래와 그 상품. 다시 보내지 않는다.
  /// 앱을 새로 켜면 비워져 한 번 더 확인한다. 서버 쪽이 고쳐졌을 때
  /// 남은 거래를 풀 방법이 이것뿐이다.
  final _notFound = <String, String>{};

  PurchaseCoordinator({required this._repository, required this._gateway});

  /// 결제 창을 띄운다
  ///
  /// 창이 열렸으면 null이고 결과는 스토어 스트림으로 온다. 열지 못했으면
  /// 스트림에는 아무것도 오지 않으므로 그 이유를 돌려준다.
  Future<PurchaseOutcome?> buy(StoreProduct product) async {
    // 앞 거래가 남아 있어 스토어가 같은 상품을 다시 팔지 않는다
    if (_notFound.containsValue(product.id)) return PurchaseOutcome.notFound;
    try {
      final accountToken = await _repository.getAccountToken();
      // iOS 플러그인은 UUID가 아닌 값을 오류 없이 빠뜨린다. 그대로 결제하면
      // 누가 샀는지 모르는 구매가 된다.
      if (!_uuid.hasMatch(accountToken)) {
        debugPrint('$_tag ❌ 계정 값이 UUID가 아니라 결제 창을 열지 않음');
        return PurchaseOutcome.failed;
      }
      await _gateway.buy(product, accountToken: accountToken, consumable: true);
      return null;
    } on UnfinishedPurchaseException {
      await recheck();
      return PurchaseOutcome.confirmationDelayed;
    } catch (e) {
      debugPrint('$_tag ❌ 결제 창 열기 실패: ${e.runtimeType}');
      return PurchaseOutcome.failed;
    }
  }

  /// 끝내지 못한 구매를 다시 찾는다. 찾은 구매는 스토어 스트림으로 온다
  Future<void> recheck() async {
    try {
      await _gateway.requestUnfinished();
    } catch (e) {
      debugPrint('$_tag ⚠️ 미완료 거래 조회 실패, 다음에 다시 시도: ${e.runtimeType}');
    }
  }

  /// 스토어가 알려 준 구매 한 건을 끝까지 처리한다
  ///
  /// 이미 [PurchaseOutcome.notFound]로 알린 거래가 다시 올라오면 null이다.
  Future<PurchaseOutcome?> handle(StorePurchase purchase) async {
    switch (purchase.status) {
      case StorePurchaseStatus.pending:
        return PurchaseOutcome.pending;
      case StorePurchaseStatus.canceled:
        return PurchaseOutcome.canceled;
      case StorePurchaseStatus.alreadyOwned:
        await recheck();
        return PurchaseOutcome.confirmationDelayed;
      case StorePurchaseStatus.failed:
        return PurchaseOutcome.failed;
      case StorePurchaseStatus.purchased:
        final key = _keyOf(purchase);
        if (key == null) {
          // 서버에 보낼 번호가 없어 확인할 수 없다. 거래는 건드리지 않는다.
          // 돈은 나갔을 수 있으므로 실패라고 하지 않는다.
          debugPrint('$_tag ⚠️ 거래 식별 값 없음: ${purchase.productId}');
          return PurchaseOutcome.confirmationDelayed;
        }
        if (_notFound.containsKey(key)) return null;
        // 콜백은 반드시 블록으로 둔다. `=> _inFlight.remove(key)`로 쓰면
        // 지운 Future(자기 자신)를 돌려줘 whenComplete가 영원히 기다린다.
        return _inFlight[key] ??= _confirm(purchase).whenComplete(() {
          _inFlight.remove(key);
        });
    }
  }

  Future<PurchaseOutcome> _confirm(StorePurchase purchase) async {
    final PurchaseVerification verification;
    try {
      verification = switch (purchase.platform) {
        StorePlatform.apple => await _repository.verifyApplePurchase(
          transactionId: purchase.transactionId!,
        ),
        StorePlatform.google => await _repository.verifyGooglePurchase(
          productId: purchase.productId,
          purchaseToken: purchase.purchaseToken!,
        ),
      };
    } catch (e) {
      // 코드 없는 404는 서버에 API가 없는 경우일 수 있어 코드로만 가른다
      if (e is AppException && e.code == 'PURCHASE_NOT_FOUND') {
        debugPrint('$_tag ❌ 스토어에 없는 거래, 거래를 남겨 둠');
        _notFound[_keyOf(purchase)!] = purchase.productId;
        return PurchaseOutcome.notFound;
      }
      debugPrint('$_tag ❌ 서버 확인 실패, 거래를 남겨 둠: ${e.runtimeType}');
      return PurchaseOutcome.confirmationDelayed;
    }

    if (!verification.finish) {
      return verification.result == PurchaseResult.pending
          ? PurchaseOutcome.pending
          : PurchaseOutcome.confirmationDelayed;
    }

    try {
      await _gateway.finish(purchase);
    } catch (e) {
      // 서버는 이미 처리를 끝냈다. Android에서 서버가 먼저 소비 처리하면
      // 앱의 마무리 호출이 실패할 수 있는데, 지급에는 영향이 없다.
      debugPrint('$_tag ⚠️ 스토어 마무리 실패(서버 처리는 완료): ${e.runtimeType}');
    }
    return switch (verification.result) {
      PurchaseResult.granted ||
      PurchaseResult.alreadyGranted => PurchaseOutcome.granted,
      PurchaseResult.grantedToOwner => PurchaseOutcome.grantedToOwner,
      PurchaseResult.refunded => PurchaseOutcome.refunded,
      PurchaseResult.canceled => PurchaseOutcome.paymentCanceled,
      PurchaseResult.pending ||
      PurchaseResult.held ||
      PurchaseResult.unknown => PurchaseOutcome.closed,
    };
  }

  String? _keyOf(StorePurchase purchase) => switch (purchase.platform) {
    StorePlatform.apple => purchase.transactionId,
    StorePlatform.google => purchase.purchaseToken,
  };
}
