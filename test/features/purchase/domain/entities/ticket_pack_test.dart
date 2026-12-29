import 'package:cops_and_robbers/features/purchase/domain/entities/store_purchase.dart';
import 'package:cops_and_robbers/features/purchase/domain/entities/ticket_pack.dart';
import 'package:flutter_test/flutter_test.dart';

// 가격은 계산을 확인하려고 지어낸 값이다.
TicketPack _pack(int count, double price, {String currency = 'KRW'}) =>
    TicketPack(
      count: count,
      product: StoreProduct(
        id: 'ticket_$count',
        price: '$price',
        rawPrice: price,
        currencyCode: currency,
        currencySymbol: '',
      ),
    );

void main() {
  // 1,000원짜리 다섯 장(5,000원) 대신 3,100원짜리 5장 팩을 고른 방장
  test('saving_is_difference_from_buying_singles_when_pack_is_cheaper', () {
    final saving = _pack(5, 3100).savingOver(_pack(1, 1000))!;

    expect(saving.singlesTotal, 5000);
    expect(saving.amount, 1900);
    expect(saving.percent, 38);
  });

  // 37.9% 절약을 38%라고 적으면 과장이다
  test('saving_percent_drops_decimals_when_not_whole', () {
    expect(_pack(5, 3105).savingOver(_pack(1, 1000))!.percent, 37);
  });

  // 달러 가격은 소수라 딱 떨어지는 할인율이 1% 모자라게 계산되기 쉽다
  test('saving_percent_is_exact_when_usd_discount_is_whole', () {
    for (var percent = 1; percent < 100; percent++) {
      final single = _pack(1, 1.1, currency: 'USD');
      final pack = _pack(3, 1.1 * 3 * (100 - percent) / 100, currency: 'USD');

      expect(pack.savingOver(single)!.percent, percent);
    }
  });

  // 어떤 나라에서는 묶음 가격이 낱장과 같게 정해질 수 있다
  test('saving_is_absent_when_pack_costs_same_as_singles', () {
    final single = _pack(1, 1.1, currency: 'USD');

    expect(_pack(3, 3.3, currency: 'USD').savingOver(single), isNull);
    expect(_pack(3, 3.9, currency: 'USD').savingOver(single), isNull);
  });

  test('comparison_is_absent_when_currencies_differ', () {
    final usd = _pack(1, 1.1, currency: 'USD');

    expect(_pack(5, 3100).savingOver(usd), isNull);
    expect(usd.stepUpTo(_pack(5, 3100)), isNull);
  });

  // 3장을 고른 방장에게 "+500원에 2장 더"를 보여 줄 때
  test('step_up_is_extra_price_and_tickets_when_bigger_pack_costs_more', () {
    expect(_pack(3, 2600).stepUpTo(_pack(5, 3100)), (price: 500.0, count: 2));
  });

  // 5장이 3장보다 싸거나 같으면 "더 내면"이라는 말이 맞지 않는다
  test('step_up_is_absent_when_bigger_pack_is_not_more_expensive', () {
    expect(_pack(3, 3100).stepUpTo(_pack(5, 3100)), isNull);
  });
}
