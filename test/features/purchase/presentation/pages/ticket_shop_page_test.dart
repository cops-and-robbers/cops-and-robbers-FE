import 'package:cops_and_robbers/core/widgets/buttons/app_button.dart';
import 'package:cops_and_robbers/core/widgets/mvp_confetti.dart';
import 'package:cops_and_robbers/features/auth/presentation/providers/auth_provider.dart';
import 'package:cops_and_robbers/features/purchase/data/datasources/purchase_remote_datasource.dart';
import 'package:cops_and_robbers/features/purchase/data/models/purchase_models.dart';
import 'package:cops_and_robbers/features/purchase/domain/entities/store_purchase.dart';
import 'package:cops_and_robbers/features/purchase/domain/entities/ticket_pack.dart';
import 'package:cops_and_robbers/features/purchase/domain/repositories/store_gateway.dart';
import 'package:cops_and_robbers/features/purchase/presentation/pages/ticket_shop_page.dart';
import 'package:cops_and_robbers/features/purchase/presentation/providers/purchase_provider.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

/// 서버 자리. 티켓 1장, 3장, 5장을 판다
class _FakeServer implements PurchaseRemoteDataSource {
  bool isDown = false;
  bool isPaused = false;
  int? tickets = 3;

  @override
  Future<PurchaseProductsResponseModel> getProducts() async {
    if (isDown) throw Exception('서버 점검 중');
    if (isPaused) return const PurchaseProductsResponseModel();
    return PurchaseProductsResponseModel.fromJson({
      'products': [
        // 서버가 순서를 섞어 보내도 화면은 적은 장수부터 놓는다
        {'productId': 'ticket_5', 'count': 5},
        {'productId': 'ticket_1', 'count': 1},
        {'productId': 'ticket_3', 'count': 3},
      ],
    });
  }

  @override
  Future<TicketCountResponseModel> getTicketCount() async {
    if (tickets == null) throw Exception('잔액 조회 실패');
    return TicketCountResponseModel(count: tickets!);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// 스토어 자리. 가격은 계산을 확인하려고 지어낸 값이다
class _FakeStore implements StoreGateway {
  _FakeStore(this.products);

  final List<StoreProduct> products;

  @override
  Future<List<StoreProduct>> queryProducts(Set<String> ids) async =>
      products.where((p) => ids.contains(p.id)).toList();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

StoreProduct _krw(int count, String price, double raw) => StoreProduct(
  id: 'ticket_$count',
  price: price,
  rawPrice: raw,
  currencyCode: 'KRW',
  currencySymbol: '₩',
);
StoreProduct _usd(int count, double raw) => StoreProduct(
  id: 'ticket_$count',
  price: '\$$raw',
  rawPrice: raw,
  currencyCode: 'USD',
  currencySymbol: r'$',
);

final _korea = [
  _krw(1, '₩1,000', 1000),
  _krw(3, '₩2,600', 2600),
  _krw(5, '₩3,100', 3100),
];
StoreProduct _eur(int n, String price, double raw) => StoreProduct(
  id: 'ticket_$n',
  price: price,
  rawPrice: raw,
  currencyCode: 'EUR',
  currencySymbol: '€',
);

final _spain = [
  _eur(1, '1,29 €', 1.29),
  _eur(3, '3,19 €', 3.19),
  _eur(5, '3,99 €', 3.99),
];
final _america = [_usd(1, 1.29), _usd(3, 3.19), _usd(5, 3.99)];

void main() {
  late _FakeServer server;
  setUp(() => server = _FakeServer());

  Future<void> open(
    WidgetTester tester, {
    List<StoreProduct>? store,
    String locale = 'ko',
    Size size = const Size(393, 852),
    bool isDarkMode = false,
    bool reduceMotion = false,
    ValueChanged<TicketPack>? onBuy,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        // main.dart와 같은 설정. 실패한 조회를 스스로 되풀이하지 않는다
        retry: (_, _) => null,
        overrides: [
          purchaseRemoteDataSourceProvider.overrideWithValue(server),
          storeGatewayProvider.overrideWithValue(_FakeStore(store ?? _korea)),
          currentUserIdProvider.overrideWithValue(null),
        ],
        child: ScreenUtilInit(
          designSize: const Size(393, 852),
          builder: (_, _) => MaterialApp(
            locale: Locale(locale),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(disableAnimations: reduceMotion),
              child: child!,
            ),
            home: TicketShopPage(
              isDarkMode: isDarkMode,
              onBack: () {},
              onBuy: onBuy ?? (_) {},
              onContact: () {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> pick(WidgetTester tester, String name) async {
    await tester.tap(find.text(name).first);
    await tester.pumpAndSettle();
  }

  // 상점을 열자마자 구매 버튼이 살아 있으면 모르고 결제할 수 있다
  testWidgets('shop_cannot_buy_when_no_pack_is_picked', (tester) async {
    await open(tester);

    expect(find.text('팩을 골라 주세요'), findsOneWidget);
    expect(tester.widget<AppButton>(find.byType(AppButton)).onPressed, isNull);
  });

  testWidgets('shop_buys_the_pack_picked_last_when_host_changes_mind', (
    tester,
  ) async {
    TicketPack? bought;
    await open(tester, onBuy: (pack) => bought = pack);

    await pick(tester, '티켓 5장');
    await pick(tester, '티켓 3장');
    await tester.tap(find.text('3장 받기'));

    expect(bought?.product.id, 'ticket_3');
  });

  // 낱장 다섯 번 5,000원, 5장 팩 3,100원
  testWidgets('shop_shows_money_saved_when_five_pack_is_picked', (
    tester,
  ) async {
    await open(tester);
    await pick(tester, '티켓 5장');

    expect(find.text('₩1,900 절약'), findsOneWidget);
    expect(find.text('₩5,000'), findsOneWidget);
    expect(find.text('38% 절약'), findsOneWidget);
    expect(find.text('1장당 ₩620'), findsOneWidget);
  });

  testWidgets('five_pack_shows_extra_cost_when_three_pack_is_picked', (
    tester,
  ) async {
    await open(tester);
    expect(find.text('38% 절약'), findsOneWidget);

    await pick(tester, '티켓 3장');

    expect(find.text('+₩500에 2장 더'), findsOneWidget);
  });

  // 한국어 앱을 쓰지만 스토어 계정은 미국인 방장
  testWidgets('shop_uses_store_currency_when_it_differs_from_app_language', (
    tester,
  ) async {
    await open(tester, store: _america);
    await pick(tester, '티켓 5장');

    expect(find.text(r'$2.46 절약'), findsOneWidget);
    expect(find.text(r'1장당 $0.80'), findsOneWidget);
  });

  // 한국 스토어를 쓰는 사람이 앱만 스페인어로 바꾼 경우. "₩3,100" 옆에 "₩1.900"이 오면 안 된다
  testWidgets('saving_uses_store_separators_when_app_is_spanish', (
    tester,
  ) async {
    await open(tester, store: _korea, locale: 'es');
    await tester.tap(find.byKey(const ValueKey('ticket_5')));
    await tester.pumpAndSettle();

    expect(find.text('Ahorra ₩1,900'), findsOneWidget);
    expect(find.text('₩620 cada uno'), findsOneWidget);
  });

  // 스페인 스토어는 "3,99 €"처럼 쉼표와 뒤 기호를 쓴다
  testWidgets('saving_is_written_like_store_price_when_store_is_in_spain', (
    tester,
  ) async {
    await open(tester, store: _spain);
    await pick(tester, '티켓 5장');

    expect(find.text('2,46 € 절약'), findsOneWidget);
  });

  // 1장짜리 상품이 아직 심사 중이라 스토어가 돌려주지 않은 경우
  testWidgets('shop_hides_saving_when_single_ticket_is_not_on_sale', (
    tester,
  ) async {
    await open(tester, store: _korea.sublist(1));
    await pick(tester, '티켓 5장');

    expect(find.text('5판 더 놀 수 있어요'), findsOneWidget);
    expect(find.textContaining('절약'), findsNothing);
  });

  testWidgets('shop_shows_packs_when_retry_succeeds_after_failure', (
    tester,
  ) async {
    server.isDown = true;
    await open(tester);
    expect(find.text('티켓을 불러오지 못했어요'), findsOneWidget);

    server.isDown = false;
    await tester.tap(find.text('다시 시도'));
    await tester.pumpAndSettle();

    expect(find.text('티켓 5장'), findsOneWidget);
  });

  // 판매를 멈춘 동안 "다시 시도"를 계속 누르게 하지 않는다
  testWidgets('shop_says_not_on_sale_when_server_paused_selling', (
    tester,
  ) async {
    server.isPaused = true;
    await open(tester);

    expect(find.text('지금은 티켓을 판매하지 않아요'), findsOneWidget);
    expect(find.text('다시 시도'), findsNothing);
  });

  // 서버는 파는데 스토어가 상품을 하나도 못 준 경우. 판매 중지가 아니다
  testWidgets('shop_offers_retry_when_store_returns_no_product', (
    tester,
  ) async {
    await open(tester, store: []);

    expect(find.text('티켓을 불러오지 못했어요'), findsOneWidget);
    expect(find.text('다시 시도'), findsOneWidget);
  });

  // 3장을 사서 다 쓴 뒤 2장이 환불된 방장. 1장을 더 사도 아직 시작하지 못한다
  testWidgets('shop_explains_shortage_when_used_tickets_were_refunded', (
    tester,
  ) async {
    server.tickets = -2;
    await open(tester);
    expect(find.text('환불로 티켓이 2장 부족해요'), findsOneWidget);

    await pick(tester, '티켓 1장');

    expect(find.textContaining('더 놀 수 있어요'), findsNothing);
  });

  // 장수를 모르는데 0장이라고 적으면 산 티켓이 사라진 줄 안다
  testWidgets('shop_hides_balance_when_ticket_count_fails', (tester) async {
    await open(tester);
    expect(find.text('남은 티켓 3장'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    server.tickets = null;
    await open(tester);

    expect(find.textContaining('남은 티켓'), findsNothing);
    expect(find.text('티켓 5장'), findsOneWidget);
  });

  // '동작 줄이기'를 켠 사람에게는 결과만 바로 보여 준다
  testWidgets('shop_skips_motion_when_reduce_motion_is_on', (tester) async {
    await open(tester, reduceMotion: true);
    await tester.tap(find.text('티켓 5장'));
    await tester.pump();

    expect(find.text('₩1,900 절약'), findsOneWidget);
    expect(find.byType(MvpConfetti), findsNothing);
  });

  for (final size in const [Size(320, 568), Size(375, 667), Size(820, 1180)]) {
    for (final locale in ['ko', 'en', 'ja', 'es']) {
      testWidgets('shop_fits_when_screen_is_${size.width.toInt()}_in_$locale', (
        tester,
      ) async {
        await open(
          tester,
          size: size,
          locale: locale,
          store: _america,
          isDarkMode: true,
        );
        for (final id in ['ticket_1', 'ticket_3', 'ticket_5']) {
          await tester.tap(find.byKey(ValueKey(id)));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        }
      });
    }
  }
}
