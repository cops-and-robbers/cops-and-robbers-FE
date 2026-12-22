import '../entities/purchase_verification.dart';

/// 인앱 결제의 서버 쪽 창구
///
/// 지급과 잔액은 서버가 원본이다. 앱은 스토어에서 받은 거래를 넘기고
/// 서버가 끝내도 된다고 할 때만 거래를 마무리한다.
abstract class PurchaseRepository {
  /// 결제에 붙일 결제용 UUID
  ///
  /// 스토어 구매에 실어 보내, 서버가 "누가 산 것인지"를 대조하는 데 쓴다.
  Future<String> getAccountToken();

  /// 서버가 파는 상품 ID 목록 (서버가 준 순서 그대로)
  Future<List<String>> getProductIds();

  /// App Store 구매 확인
  Future<PurchaseVerification> verifyApplePurchase({
    required String transactionId,
  });

  /// Google Play 구매 확인
  Future<PurchaseVerification> verifyGooglePurchase({
    required String productId,
    required String purchaseToken,
  });
}
