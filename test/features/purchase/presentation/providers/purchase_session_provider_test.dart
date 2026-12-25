import 'dart:async';

import 'package:cops_and_robbers/core/errors/app_exception.dart';
import 'package:cops_and_robbers/core/services/lifecycle/lifecycle_provider.dart';
import 'package:cops_and_robbers/features/auth/presentation/providers/auth_provider.dart';
import 'package:cops_and_robbers/features/purchase/domain/entities/purchase_outcome.dart';
import 'package:cops_and_robbers/features/purchase/presentation/providers/purchase_provider.dart';
import 'package:cops_and_robbers/features/purchase/presentation/providers/purchase_session_provider.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../purchase_fakes.dart';

final _userId = StateProvider<int?>((ref) => null);

void main() {
  late FakePurchaseRepository repo;
  late FakeStoreGateway gateway;
  late StreamController<AppLifecycleState> lifecycle;
  late ProviderContainer container;
  late List<PurchaseOutcome?> outcomes;

  setUp(() {
    repo = FakePurchaseRepository()..next = granted;
    gateway = FakeStoreGateway();
    lifecycle = StreamController<AppLifecycleState>.broadcast();
    outcomes = [];
    container = ProviderContainer(
      overrides: [
        currentUserIdProvider.overrideWith((ref) => ref.watch(_userId)),
        lifecycleStateProvider.overrideWith((ref) => lifecycle.stream),
        purchaseRepositoryProvider.overrideWithValue(repo),
        storeGatewayProvider.overrideWithValue(gateway),
      ],
    );
    addTearDown(container.dispose);
    addTearDown(lifecycle.close);
    container.listen(purchaseSessionProvider, (_, next) {
      if (next != null) outcomes.add(next);
    });
  });

  Future<void> settle() => pumpEventQueue();

  Future<void> login(int userId) async {
    container.read(_userId.notifier).state = userId;
    await settle();
  }

  // 결제 직후 앱이 꺼졌고, 다시 켰을 때 로그인이 풀려 있던 경우
  test(
    'leftover_is_confirmed_once_after_login_when_app_was_logged_out',
    () async {
      final leftover = applePurchased('tx-1');
      gateway.unfinished.add(leftover);
      gateway.emit(leftover);
      await settle();
      expect(repo.verifyCalls, 0);

      await login(1);

      expect(repo.verifyCalls, 1);
      expect(gateway.finished, [leftover]);
      expect(outcomes, [PurchaseOutcome.granted]);
    },
  );

  // 지하철에서 결제해 서버 확인을 못 받고, 나와서 앱으로 돌아온 경우
  test(
    'leftover_is_confirmed_when_app_resumes_after_network_failure',
    () async {
      await login(1);
      repo.error = const NetworkException(message: '네트워크 연결 없음');
      final purchase = applePurchased('tx-1');
      gateway.unfinished.add(purchase);
      gateway.emit(purchase);
      await settle();
      expect(gateway.finished, isEmpty);

      repo.error = null;
      lifecycle.add(AppLifecycleState.resumed);
      await settle();

      expect(gateway.finished, [purchase]);
      expect(outcomes, [
        PurchaseOutcome.confirmationDelayed,
        PurchaseOutcome.granted,
      ]);
    },
  );

  // 연달아 두 팩을 산 방장. 같은 결과라도 화면은 두 번 다 알아야 한다.
  test('each_purchase_is_reported_when_outcomes_are_the_same', () async {
    await login(1);

    gateway.emit(applePurchased('tx-1'));
    await settle();
    gateway.emit(applePurchased('tx-2'));
    await settle();

    expect(outcomes, [PurchaseOutcome.granted, PurchaseOutcome.granted]);
  });

  // A가 결제한 뒤 확인을 기다리다 로그아웃하고 B가 로그인한 경우.
  // A의 결과가 B의 화면에 "구매 완료"로 뜨면 안 된다.
  test('outcome_is_dropped_when_account_changed_while_confirming', () async {
    await login(1);
    repo.hold();
    gateway.emit(applePurchased('tx-1'));
    await settle();

    await login(2);
    repo.release(granted);
    await settle();

    expect(outcomes, isEmpty);
  });

  // 지급 뒤 상점의 장수. 앱이 더하지 않고 서버 값을 다시 받는다.
  test(
    'ticket_count_is_refetched_from_server_when_purchase_is_granted',
    () async {
      await login(1);
      repo.ticketCount = 2;
      container.listen(ticketCountProvider, (_, _) {});
      expect(await container.read(ticketCountProvider.future), 2);

      repo.ticketCount = 9;
      gateway.emit(applePurchased('tx-1'));
      await settle();

      expect(await container.read(ticketCountProvider.future), 9);
    },
  );

  // 결제 창이 뜨는 동안 구매 버튼을 연타한 경우
  test('buy_opens_one_sheet_when_tapped_repeatedly', () async {
    await login(1);
    gateway.sheet = Completer<void>();
    final session = container.read(purchaseSessionProvider.notifier);

    final taps = [for (var i = 0; i < 3; i++) session.buy(ticket5)];
    await settle();
    expect(gateway.accountTokens, hasLength(1));

    // 결제 창이 닫히면 다시 살 수 있다
    gateway.sheet!.complete();
    await Future.wait(taps);
    await session.buy(ticket5);
    expect(gateway.accountTokens, hasLength(2));
  });

  // 결제 창을 못 연 경우. 스트림으로는 아무것도 오지 않으므로 여기서 알려야 한다.
  test('buy_reports_failure_when_sheet_cannot_open', () async {
    await login(1);
    gateway.buyError = const ServerException(message: '결제 창 열기 실패');

    await container.read(purchaseSessionProvider.notifier).buy(ticket5);

    expect(outcomes, [PurchaseOutcome.failed]);
  });
}
