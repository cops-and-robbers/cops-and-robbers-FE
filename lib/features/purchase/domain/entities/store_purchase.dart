enum StorePlatform { apple, google }

enum StorePurchaseStatus { pending, purchased, canceled, failed }

/// 스토어가 알려 준 구매 한 건
class StorePurchase {
  final String productId;
  final StorePlatform platform;
  final StorePurchaseStatus status;

  /// Apple 거래 번호. Google이면 null
  final String? transactionId;

  /// Google 구매 토큰. Apple이면 null
  final String? purchaseToken;

  /// 스토어에 마무리 호출이 필요한지
  final bool needsFinish;

  /// 게이트웨이 구현만 쓰는 원본. 다른 코드는 읽지 않는다
  final Object? raw;

  const StorePurchase({
    required this.productId,
    required this.platform,
    required this.status,
    this.transactionId,
    this.purchaseToken,
    this.needsFinish = false,
    this.raw,
  });
}

/// 스토어에 등록된 상품
class StoreProduct {
  final String id;

  /// 스토어가 준 현지 통화 표시 가격 (예: "₩1,500")
  final String price;

  /// 계산용 숫자 가격 (₩1,000이면 1000)
  final double rawPrice;

  /// 통화 코드와 기호. 앱이 계산한 금액을 [price]와 같은 통화로 적을 때 쓴다
  final String currencyCode;
  final String currencySymbol;

  /// 게이트웨이 구현만 쓰는 원본
  final Object? raw;

  const StoreProduct({
    required this.id,
    required this.price,
    required this.rawPrice,
    required this.currencyCode,
    required this.currencySymbol,
    this.raw,
  });
}
