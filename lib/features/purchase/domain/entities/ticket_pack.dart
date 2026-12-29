import 'store_purchase.dart';

/// 상점에서 파는 티켓 묶음 하나
class TicketPack {
  final StoreProduct product;

  /// 사면 받는 장수. 1 이상이다
  final int count;

  const TicketPack({required this.product, required this.count});

  double get unitPrice => product.rawPrice / count;

  /// 낱장([single])으로 같은 장수를 살 때와 비교한 절약
  ///
  /// 나라마다 가격을 따로 정하므로 묶음이 더 싸지 않은 나라도 있을 수 있다.
  /// 1%도 아끼지 못하면 null이고, 화면은 절약 표시를 뺀다.
  TicketSaving? savingOver(TicketPack single) {
    if (count <= single.count || !_sameCurrency(single)) return null;
    final saving = TicketSaving(
      singlesTotal: single.unitPrice * count,
      packPrice: product.rawPrice,
    );
    return saving.percent >= 1 ? saving : null;
  }

  /// 이 팩 대신 더 큰 [bigger]를 고르면 더 내는 돈과 더 받는 장수
  ///
  /// 더 내는 돈이 없거나 장수가 늘지 않으면 null이다.
  ({double price, int count})? stepUpTo(TicketPack bigger) {
    final price = bigger.product.rawPrice - product.rawPrice;
    final more = bigger.count - count;
    if (price <= 0 || more <= 0 || !_sameCurrency(bigger)) return null;
    return (price: price, count: more);
  }

  bool _sameCurrency(TicketPack other) =>
      product.currencyCode == other.product.currencyCode;
}

/// 묶음으로 사서 아낀 돈
class TicketSaving {
  /// 낱장으로 같은 장수를 살 때 드는 돈
  final double singlesTotal;
  final double packPrice;

  const TicketSaving({required this.singlesTotal, required this.packPrice});

  double get amount => singlesTotal - packPrice;

  /// 낱장 값에서 아낀 몫 (0~1)
  double get ratio => amount / singlesTotal;

  /// 절약률. 부풀려 보이지 않게 소수점은 버린다.
  /// 아주 작은 값을 더하는 이유는 딱 30%가 29.999…로 계산되기 때문이다.
  int get percent => (ratio * 100 + 1e-6).floor();
}
