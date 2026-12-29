import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';
import 'package:in_app_purchase_storekit/store_kit_2_wrappers.dart';

import '../../../../core/errors/app_exception.dart';
import '../../domain/entities/store_purchase.dart';
import '../../domain/repositories/store_gateway.dart';

/// 공식 `in_app_purchase` 플러그인으로 만든 [StoreGateway]
///
/// 플러그인 호출을 옮기기만 한다. 서버 확인이나 마무리 판단은
/// `PurchaseCoordinator`가 한다.
///
/// 플러그인 필드 대응 (storekit 0.4.17+1, android 0.5.5 소스에서 확인):
/// - Apple 거래 번호 = `purchaseID`
/// - Google 구매 토큰 = `verificationData.serverVerificationData`
///   (Google의 `purchaseID`는 주문 번호라 쓰지 않는다)
/// - 결제용 UUID = `PurchaseParam.applicationUserName`
///   (Apple `appAccountToken`, Google `obfuscatedAccountId`로 전달된다)
class InAppPurchaseStoreGateway implements StoreGateway {
  final InAppPurchase _iap;
  final Future<List<SK2Transaction>> Function() _iosUnfinished;

  /// iOS에서 되찾은 구매. Android는 플러그인 스트림으로 바로 온다
  final _recovered = StreamController<PurchaseDetails>.broadcast();

  InAppPurchaseStoreGateway([
    InAppPurchase? iap,
    this._iosUnfinished = SK2Transaction.unfinishedTransactions,
  ]) : _iap = iap ?? InAppPurchase.instance;

  @override
  Stream<StorePurchase> get purchases => Stream.multi((out) {
    void add(PurchaseDetails d) => out.add(_toStorePurchase(d));
    final subs = [
      _iap.purchaseStream
          .expand((list) => list)
          .listen(add, onError: out.addError),
      _recovered.stream.listen(add),
    ];
    out.onCancel = () => Future.wait(subs.map((s) => s.cancel()));
  }, isBroadcast: true);

  @override
  Future<void> requestUnfinished() async {
    if (_isAndroid) return _iap.restorePurchases();
    // iOS의 restorePurchases는 소모성 상품을 돌려주지 않는다
    for (final t in await _iosUnfinished()) {
      _recovered.add(
        SK2PurchaseDetails(
          productID: t.productId,
          purchaseID: t.id,
          verificationData: PurchaseVerificationData(
            localVerificationData: '',
            serverVerificationData: t.receiptData ?? '',
            source: 'app_store',
          ),
          transactionDate: t.purchaseDate,
          status: PurchaseStatus.purchased,
        ),
      );
    }
  }

  @override
  Future<List<StoreProduct>> queryProducts(Set<String> ids) async {
    final response = await _iap.queryProductDetails(ids);
    final error = response.error;
    if (error != null) {
      throw ServerException(
        message: '스토어 상품 조회 실패: ${error.message}',
        messageKey: 'errorUnknown',
        code: error.code,
        originalException: error,
      );
    }
    return response.productDetails
        .map(
          (p) => StoreProduct(
            id: p.id,
            price: p.price,
            rawPrice: p.rawPrice,
            currencyCode: p.currencyCode,
            currencySymbol: p.currencySymbol,
            raw: p,
          ),
        )
        .toList();
  }

  @override
  Future<void> buy(
    StoreProduct product, {
    required String accountToken,
    required bool consumable,
  }) async {
    final param = PurchaseParam(
      productDetails: product.raw! as ProductDetails,
      applicationUserName: accountToken,
    );
    // Android 소비는 서버가 구매를 확인하면서 한다. 앱이 먼저 소비하면
    // 서버 확인이 실패했을 때 그 결제를 되찾을 수 없다.
    // iOS에는 소비 개념이 없고, 플러그인이 false를 assert로 막는다.
    final bool opened;
    try {
      opened = consumable
          ? await _iap.buyConsumable(
              purchaseParam: param,
              autoConsume: !_isAndroid,
            )
          : await _iap.buyNonConsumable(purchaseParam: param);
    } on PlatformException catch (e) {
      if (e.code == 'storekit_duplicate_product_object') {
        throw const UnfinishedPurchaseException();
      }
      rethrow;
    }
    if (!opened) {
      // 결제 창이 안 뜨면 구매 스트림에도 아무것도 오지 않는다
      throw const ServerException(
        message: '스토어 결제 창을 열지 못했습니다.',
        messageKey: 'errorUnknown',
      );
    }
  }

  @override
  Future<void> finish(StorePurchase purchase) =>
      _iap.completePurchase(purchase.raw! as PurchaseDetails);

  bool get _isAndroid => defaultTargetPlatform == TargetPlatform.android;

  StorePurchase _toStorePurchase(PurchaseDetails d) {
    final isGoogle = _isAndroid;
    final token = d.verificationData.serverVerificationData;
    return StorePurchase(
      productId: d.productID,
      platform: isGoogle ? StorePlatform.google : StorePlatform.apple,
      status: switch (d.status) {
        PurchaseStatus.pending => StorePurchaseStatus.pending,
        // 복원된 거래도 서버에 다시 확인받는다
        PurchaseStatus.purchased ||
        PurchaseStatus.restored => StorePurchaseStatus.purchased,
        PurchaseStatus.canceled => StorePurchaseStatus.canceled,
        // 플러그인은 Play 응답 코드를 message에 문자열로만 넣어 준다
        PurchaseStatus.error =>
          d.error?.message == 'BillingResponse.itemAlreadyOwned'
              ? StorePurchaseStatus.alreadyOwned
              : StorePurchaseStatus.failed,
      },
      transactionId: isGoogle ? null : d.purchaseID,
      // 구매 목록 없이 결과만 오면 플러그인이 빈 문자열을 채워 준다
      purchaseToken: isGoogle && token.isNotEmpty ? token : null,
      raw: d,
    );
  }
}
