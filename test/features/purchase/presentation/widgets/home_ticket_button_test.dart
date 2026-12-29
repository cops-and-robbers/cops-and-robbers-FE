import 'package:cops_and_robbers/features/purchase/data/datasources/purchase_remote_datasource.dart';
import 'package:cops_and_robbers/features/purchase/data/models/purchase_models.dart';
import 'package:cops_and_robbers/features/purchase/presentation/providers/purchase_provider.dart';
import 'package:cops_and_robbers/features/purchase/presentation/widgets/home_ticket_button.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:cops_and_robbers/router/route_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

/// 서버 자리. null이면 조회가 실패한다
class _FakeServer implements PurchaseRemoteDataSource {
  _FakeServer(this.tickets);

  int? tickets;

  @override
  Future<TicketCountResponseModel> getTicketCount() async {
    if (tickets == null) throw Exception('잔액 조회 실패');
    return TicketCountResponseModel(count: tickets!);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  Future<void> open(WidgetTester tester, _FakeServer server) async {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) =>
              const Scaffold(body: Center(child: HomeTicketButton())),
        ),
        GoRoute(
          path: RoutePaths.ticketShop,
          builder: (context, _) =>
              TextButton(onPressed: context.pop, child: const Text('상점 닫기')),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        retry: (_, _) => null, // main.dart와 같이 자동 재시도를 끈다
        overrides: [purchaseRemoteDataSourceProvider.overrideWithValue(server)],
        child: ScreenUtilInit(
          designSize: const Size(393, 852),
          builder: (_, _) => MaterialApp.router(
            routerConfig: router,
            locale: const Locale('ko'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  // 방장이 3장을 갖고 상점에 들어가 5장을 더 사고 홈으로 돌아온다
  testWidgets('home_shows_new_balance_when_host_returns_from_shop', (
    tester,
  ) async {
    final server = _FakeServer(3);
    await open(tester, server);

    await tester.tap(find.text('티켓 3장'));
    await tester.pumpAndSettle();
    server.tickets = 8;
    await tester.tap(find.text('상점 닫기'));
    await tester.pumpAndSettle();

    expect(find.text('티켓 8장'), findsOneWidget);
  });

  // 장수를 모르는데 0장이라고 적으면 산 티켓이 사라진 줄 안다
  testWidgets('home_opens_shop_without_count_when_balance_fails', (
    tester,
  ) async {
    await open(tester, _FakeServer(null));
    expect(find.textContaining('장'), findsNothing);

    await tester.tap(find.text('티켓'));
    await tester.pumpAndSettle();

    expect(find.text('상점 닫기'), findsOneWidget);
  });

  // 쓴 티켓까지 환불된 방장. 왜 시작이 막히는지 알 수 있게 음수를 그대로 보인다
  testWidgets('home_shows_minus_when_used_tickets_were_refunded', (
    tester,
  ) async {
    await open(tester, _FakeServer(-2));

    expect(find.text('티켓 -2장'), findsOneWidget);
  });
}
