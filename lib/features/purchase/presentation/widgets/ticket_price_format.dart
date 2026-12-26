import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/store_purchase.dart';

/// 앱이 계산한 금액을 스토어 가격과 같은 통화로 적는다
///
/// 소수 자릿수는 통화 코드가, 기호는 스토어가 정한다. 앱 언어의 기호를 쓰면
/// 스토어 가격은 "$10.00"인데 계산한 값은 "US$8.00"으로 갈릴 수 있다.
String formatTicketPrice(
  BuildContext context,
  StoreProduct product,
  double amount,
) => NumberFormat.currency(
  locale: Localizations.localeOf(context).languageCode,
  name: product.currencyCode,
  symbol: product.currencySymbol,
  customPattern: '¤#,##0.00',
).format(amount);
