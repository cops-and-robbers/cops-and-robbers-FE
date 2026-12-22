import 'package:flutter/foundation.dart';

import '../entities/purchase_outcome.dart';
import '../entities/purchase_verification.dart';
import '../entities/store_purchase.dart';
import '../repositories/store_gateway.dart';
import '../repositories/purchase_repository.dart';

/// 스토어 구매를 서버 확인까지 이어 주는 처리기
///
/// 규칙은 하나다. **서버가 끝내도 된다고 할 때만 스토어 거래를 마무리한다.**
/// 마무리하지 않은 거래는 스토어에 남아 있어 나중에 다시 확인할 수 있다.
/// 다시 가져오는 방법은 플랫폼마다 다르다([StoreGateway.purchases] 참고).
class PurchaseCoordinator {
  static const _tag = '[Purchase]';

  final PurchaseRepository _repository;
  final StoreGateway _gateway;

  /// 처리 중인 거래. 같은 거래가 겹쳐 올라오면 서버를 다시 부르지 않고
  /// 진행 중인 처리의 결과를 함께 기다린다.
  final _inFlight = <String, Future<PurchaseOutcome>>{};

  PurchaseCoordinator({required this._repository, required this._gateway});

  /// 스토어가 알려 준 구매 한 건을 끝까지 처리한다
  Future<PurchaseOutcome> handle(StorePurchase purchase) async {
    switch (purchase.status) {
      case StorePurchaseStatus.pending:
        return PurchaseOutcome.pending;
      case StorePurchaseStatus.canceled:
        await _finishIfNeeded(purchase);
        return PurchaseOutcome.canceled;
      case StorePurchaseStatus.failed:
        await _finishIfNeeded(purchase);
        return PurchaseOutcome.failed;
      case StorePurchaseStatus.purchased:
        final key = _keyOf(purchase);
        if (key == null) {
          // 서버에 보낼 번호가 없어 확인할 수 없다. 거래는 건드리지 않는다.
          debugPrint('$_tag ⚠️ 거래 식별 값 없음: ${purchase.productId}');
          return PurchaseOutcome.failed;
        }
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
      debugPrint('$_tag ❌ 서버 확인 실패, 거래를 남겨 둠: $e');
      return PurchaseOutcome.confirmationDelayed;
    }

    if (!verification.finish) return PurchaseOutcome.pending;

    try {
      await _gateway.finish(purchase);
    } catch (e) {
      // 서버는 이미 처리를 끝냈다. Android에서 서버가 먼저 소비 처리하면
      // 앱의 마무리 호출이 실패할 수 있는데, 지급에는 영향이 없다.
      debugPrint('$_tag ⚠️ 스토어 마무리 실패(지급은 완료): $e');
    }
    return PurchaseOutcome.completed;
  }

  Future<void> _finishIfNeeded(StorePurchase purchase) async {
    if (!purchase.needsFinish) return;
    try {
      await _gateway.finish(purchase);
    } catch (e) {
      debugPrint('$_tag ⚠️ 취소·실패 거래 정리 실패: $e');
    }
  }

  String? _keyOf(StorePurchase purchase) => switch (purchase.platform) {
    StorePlatform.apple => purchase.transactionId,
    StorePlatform.google => purchase.purchaseToken,
  };
}
