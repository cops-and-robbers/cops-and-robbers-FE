import 'dart:async';

import 'package:cops_and_robbers/core/errors/app_exception.dart';
import 'package:cops_and_robbers/core/services/lifecycle/lifecycle_provider.dart';
import 'package:cops_and_robbers/core/widgets/dialogs/app_dialog.dart';
import 'package:cops_and_robbers/features/auth/presentation/providers/auth_provider.dart';
import 'package:cops_and_robbers/features/purchase/domain/entities/purchase_outcome.dart';
import 'package:cops_and_robbers/features/purchase/domain/entities/purchase_verification.dart';
import 'package:cops_and_robbers/features/purchase/domain/entities/store_purchase.dart';
import 'package:cops_and_robbers/features/purchase/domain/entities/ticket_pack.dart';
import 'package:cops_and_robbers/features/purchase/presentation/pages/ticket_shop_page.dart';
import 'package:cops_and_robbers/features/purchase/presentation/providers/purchase_provider.dart';
import 'package:cops_and_robbers/features/purchase/presentation/providers/purchase_session_provider.dart';
import 'package:cops_and_robbers/features/purchase/presentation/widgets/purchase_result_dialog.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../purchase_fakes.dart';

StorePurchase _canceled() => const StorePurchase(
  productId: 'ticket_5',
  platform: StorePlatform.apple,
  status: StorePurchaseStatus.canceled,
);

void main() {
  late FakePurchaseRepository repo;
  late FakeStoreGateway store;
  late StreamController<AppLifecycleState> lifecycle;
  late int leftShop;
  late int openedContact;

  setUp(() {
    repo = FakePurchaseRepository()
      ..next = granted
      ..ticketCount = 3;
    store = FakeStoreGateway();
    lifecycle = StreamController<AppLifecycleState>.broadcast();
    addTearDown(lifecycle.close);
    leftShop = 0;
    openedContact = 0;
  });

  Widget app(Widget home, {String locale = 'ko'}) => ProviderScope(
    retry: (_, _) => null,
    overrides: [
      currentUserIdProvider.overrideWithValue(1),
      lifecycleStateProvider.overrideWith((ref) => lifecycle.stream),
      purchaseRepositoryProvider.overrideWithValue(repo),
      storeGatewayProvider.overrideWithValue(store),
      ticketPacksProvider.overrideWith(
        (ref) async => const [TicketPack(product: ticket5, count: 5)],
      ),
    ],
    child: ScreenUtilInit(
      designSize: const Size(393, 852),
      builder: (_, _) => MaterialApp(
        locale: Locale(locale),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: home,
      ),
    ),
  );

  Future<void> openShop(WidgetTester tester) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      app(
        Consumer(
          builder: (_, ref, _) => TicketShopPage(
            isDarkMode: false,
            onBack: () => leftShop++,
            onContact: () => openedContact++,
            // app_router.dart와 같은 연결
            onBuy: (pack) =>
                ref.read(purchaseSessionProvider.notifier).buy(pack.product),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> buyFive(WidgetTester tester) async {
    await tester.tap(find.text('티켓 5장').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('5장 받기'));
    await tester.pumpAndSettle();
  }

  // 3장 있던 방장이 5장을 사고 바로 게임으로 돌아간다
  testWidgets('host_sees_new_balance_and_leaves_shop_when_tickets_arrive', (
    tester,
  ) async {
    await openShop(tester);
    await buyFive(tester);

    repo.ticketCount = 8;
    store.emit(applePurchased('tx-1'));
    await tester.pumpAndSettle();

    expect(find.text('티켓을 받았어요'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(AppDialog),
        matching: find.text('남은 티켓 8장'),
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('게임하러 가기'));
    await tester.pumpAndSettle();
    expect(find.byType(AppDialog), findsNothing);
    expect(leftShop, 1);
  });

  testWidgets('nothing_pops_up_when_host_closes_payment_sheet', (tester) async {
    await openShop(tester);
    await buyFive(tester);

    store.emit(_canceled());
    await tester.pumpAndSettle();

    expect(find.byType(AppDialog), findsNothing);
  });

  // 결제 직후 지하철에서 인터넷이 끊겼다가 돌아온 경우
  testWidgets('checking_message_turns_into_arrival_when_network_returns', (
    tester,
  ) async {
    await openShop(tester);
    await buyFive(tester);
    repo.error = const NetworkException(message: '네트워크 연결 없음');
    final purchase = applePurchased('tx-1');
    store.unfinished.add(purchase);
    store.emit(purchase);
    await tester.pumpAndSettle();
    expect(find.text('티켓을 확인하고 있어요'), findsOneWidget);

    repo.error = null;
    lifecycle.add(AppLifecycleState.resumed);
    await tester.pumpAndSettle();

    expect(find.byType(AppDialog), findsOneWidget);
    expect(find.text('티켓을 받았어요'), findsOneWidget);
  });

  // 스토어가 잠깐 멈춰 "확인 중"이 떠 있다가, 복귀 때 스토어에 없는 거래로
  // 밝혀진 경우. 문의로 이어지고, 다시 복귀해도 창이 또 뜨지 않는다.
  testWidgets(
    'checking_message_turns_into_contact_when_purchase_is_not_found',
    (tester) async {
      await openShop(tester);
      await buyFive(tester);
      repo.error = const ServerException(
        message: '503',
        code: 'STORE_UNAVAILABLE',
      );
      final purchase = applePurchased('tx-1');
      store.unfinished.add(purchase);
      store.emit(purchase);
      await tester.pumpAndSettle();
      expect(find.text('티켓을 확인하고 있어요'), findsOneWidget);

      repo.error = const ServerException(
        message: '404',
        code: 'PURCHASE_NOT_FOUND',
      );
      lifecycle.add(AppLifecycleState.resumed);
      await tester.pumpAndSettle();
      expect(find.byType(AppDialog), findsOneWidget);
      expect(find.text('결제 내역을 찾지 못했어요'), findsOneWidget);

      await tester.tap(find.text('문의하기'));
      await tester.pumpAndSettle();
      expect(openedContact, 1);

      lifecycle.add(AppLifecycleState.paused);
      await tester.pump();
      lifecycle.add(AppLifecycleState.resumed);
      await tester.pumpAndSettle();
      expect(store.recheckCalls, greaterThanOrEqualTo(3));
      expect(repo.verifyCalls, 2);
      expect(find.byType(AppDialog), findsNothing);
    },
  );

  // 승인을 기다리던 결제가 나중에 취소된 경우. 기다리지 않아도 된다고 알린다
  testWidgets('host_learns_waiting_payment_was_canceled', (tester) async {
    await openShop(tester);
    repo.next = const PurchaseVerification(
      result: PurchaseResult.canceled,
      finish: true,
    );
    store.emit(applePurchased('tx-1'));
    await tester.pumpAndSettle();

    expect(find.text('결제가 취소됐어요'), findsOneWidget);
    expect(find.text('이미 환불된 구매예요'), findsNothing);
  });

  // 어제 보호자 승인을 요청해 두고 오늘 상점만 구경하는 경우
  testWidgets('old_waiting_purchase_stays_quiet_when_host_only_looks_around', (
    tester,
  ) async {
    repo.next = const PurchaseVerification(
      result: PurchaseResult.pending,
      finish: false,
    );
    store.unfinished.add(applePurchased('tx-1'));
    await openShop(tester);

    lifecycle.add(AppLifecycleState.resumed);
    await tester.pumpAndSettle();

    expect(repo.verifyCalls, greaterThan(0));
    expect(find.byType(AppDialog), findsNothing);
  });

  // 결제 창이 닫히며 앱이 복귀하면 같은 거래가 두 번 올라온다
  testWidgets('one_message_shows_when_same_purchase_is_delivered_twice', (
    tester,
  ) async {
    await openShop(tester);
    await buyFive(tester);
    store.emit(applePurchased('tx-1'));
    await tester.pumpAndSettle();
    repo.next = const PurchaseVerification(
      result: PurchaseResult.alreadyGranted,
      finish: true,
    );
    store.emit(applePurchased('tx-1'));
    // 닫고 다시 띄우면 전환 중에 창이 둘이 된다
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.byType(AppDialog), findsOneWidget);
    }
    await tester.pumpAndSettle();

    expect(find.byType(AppDialog), findsOneWidget);
  });

  const messages = {
    PurchaseOutcome.granted: '티켓을 받았어요',
    PurchaseOutcome.grantedToOwner: '다른 계정에서 산 티켓이에요',
    PurchaseOutcome.refunded: '이미 환불된 구매예요',
    PurchaseOutcome.paymentCanceled: '결제가 취소됐어요',
    PurchaseOutcome.notFound: '결제 내역을 찾지 못했어요',
    PurchaseOutcome.closed: '구매 처리가 끝났어요',
    PurchaseOutcome.pending: '결제 승인을 기다리고 있어요',
    PurchaseOutcome.confirmationDelayed: '티켓을 확인하고 있어요',
    PurchaseOutcome.failed: '결제하지 못했어요',
  };
  for (final outcome in messages.keys) {
    for (final locale in ['ko', 'en', 'ja', 'es']) {
      testWidgets('${outcome.name}_message_fits_small_phone_in_$locale', (
        tester,
      ) async {
        tester.view.physicalSize = const Size(320, 568);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          app(
            Builder(
              builder: (context) => TextButton(
                onPressed: () => showPurchaseResultDialog(
                  context,
                  outcome: outcome,
                  isDarkMode: true,
                  onPlay: () {},
                  onContact: () {},
                ),
                child: const Text('open'),
              ),
            ),
            locale: locale,
          ),
        );
        await tester.tap(find.text('open'));
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(find.byType(AppDialog), findsOneWidget);
        if (locale == 'ko') {
          expect(find.text(messages[outcome]!), findsOneWidget);
        }
      });
    }
  }
}
