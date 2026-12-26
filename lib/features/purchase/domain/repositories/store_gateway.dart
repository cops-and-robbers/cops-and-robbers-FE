import '../entities/store_purchase.dart';

/// 같은 상품의 끝내지 못한 구매가 남아 있어 결제 창을 열 수 없음
class UnfinishedPurchaseException implements Exception {
  const UnfinishedPurchaseException();
}

/// App Store·Google Play 결제 창구
///
/// 플러그인 타입이 도메인으로 새지 않게 감싼다. 테스트에서는 이 경계를 가짜로 바꾼다.
abstract class StoreGateway {
  /// 새 구매와 [requestUnfinished]로 되찾은 구매가 여기로 온다
  Stream<StorePurchase> get purchases;

  /// 끝내지 못한 구매를 스토어에서 다시 찾아 [purchases]로 올린다
  Future<void> requestUnfinished();

  Future<List<StoreProduct>> queryProducts(Set<String> ids);

  /// 결제 창을 띄운다. 결과는 [purchases]로 온다
  ///
  /// [accountToken]은 서버가 준 결제용 UUID다. 스토어 구매에 실려
  /// 서버가 구매자를 대조하는 데 쓰인다.
  ///
  /// 같은 상품의 끝내지 못한 구매가 있으면 [UnfinishedPurchaseException]을 던진다.
  Future<void> buy(
    StoreProduct product, {
    required String accountToken,
    required bool consumable,
  });

  /// 스토어 거래를 마무리한다. 서버가 처리를 끝낸 뒤에만 부른다
  Future<void> finish(StorePurchase purchase);
}
