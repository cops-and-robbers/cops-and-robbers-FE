import 'package:cops_and_robbers/features/purchase/domain/entities/store_purchase.dart';
import 'package:cops_and_robbers/features/purchase/presentation/widgets/ticket_price_format.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // 나라마다 스토어가 주는 가격 모양이 다르다. 계산한 금액도 같은 모양이어야 한다
  const stores = [
    (price: '₩3,100', code: 'KRW', symbol: '₩', amount: 1900.0, text: '₩1,900'),
    (price: '₩900', code: 'KRW', symbol: '₩', amount: 1900.0, text: '₩1,900'),
    (price: r'$3.99', code: 'USD', symbol: r'$', amount: 2.46, text: r'$2.46'),
    (
      price: r'$1,039.00',
      code: 'MXN',
      symbol: r'$',
      amount: 2050.5,
      text: r'$2,050.50',
    ),
    (
      price: r'$3.990',
      code: 'CLP',
      symbol: r'$',
      amount: 1460.0,
      text: r'$1.460',
    ),
    (price: '3,99 €', code: 'EUR', symbol: '€', amount: 2.46, text: '2,46 €'),
  ];
  for (final s in stores) {
    test('amount_reads_${s.text}_when_store_price_is_${s.price}', () {
      final product = StoreProduct(
        id: 'ticket_5',
        price: s.price,
        rawPrice: 0,
        currencyCode: s.code,
        currencySymbol: s.symbol,
      );
      // 통화 패턴의 공백은 줄바꿈되지 않는 공백일 수 있다
      expect(
        formatTicketPrice(product, s.amount).replaceAll('\u00A0', ' '),
        s.text,
      );
    });
  }
}
