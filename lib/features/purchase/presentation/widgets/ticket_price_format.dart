import 'package:intl/intl.dart';

import '../../domain/entities/store_purchase.dart';

/// 쉼표가 소수점인 가격 ("3,99 €", "$1.990")
///
/// 한계: 소수 세 자리 통화(쿠웨이트 디나르 등)의 "1.500"은 천 단위로 잘못 읽는다.
/// 그런 나라에서 팔게 되면 통화별 자릿수로 가른다.
final _commaDecimal = RegExp(r'(,\d{1,2}|\.\d{3})(?!\d)');
final _startsWithDigit = RegExp(r'^\s*\d');

/// 앱이 계산한 금액을 스토어 가격과 같은 모양으로 적는다
///
/// 소수 자릿수는 통화 코드가, 기호와 구분 표시는 스토어 가격이 정한다. 앱 언어를
/// 따르면 스페인어 화면에서 "₩3,100" 옆에 "₩1.900"이 나온다.
String formatTicketPrice(StoreProduct product, double amount) =>
    NumberFormat.currency(
      locale: _commaDecimal.hasMatch(product.price) ? 'es' : 'en',
      name: product.currencyCode,
      symbol: product.currencySymbol,
      customPattern: _startsWithDigit.hasMatch(product.price)
          ? '#,##0.00 ¤'
          : '¤#,##0.00',
    ).format(amount);
