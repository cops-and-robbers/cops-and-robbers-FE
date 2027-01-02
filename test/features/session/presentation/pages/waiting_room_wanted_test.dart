import 'package:cops_and_robbers/core/constants/app_icons.dart';
import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/core/widgets/buttons/flat_icon_button.dart';
import 'package:cops_and_robbers/features/game/presentation/providers/game_event_provider.dart';
import 'package:cops_and_robbers/features/lobby/data/models/lobby_event_dto.dart';
import 'package:cops_and_robbers/features/lobby/presentation/providers/lobby_provider.dart';
import 'package:cops_and_robbers/features/session/data/models/game_settings_response.dart';
import 'package:cops_and_robbers/features/session/data/models/lobby_info_response.dart';
import 'package:cops_and_robbers/features/session/domain/entities/wanted_settings.dart';
import 'package:cops_and_robbers/features/session/presentation/pages/waiting_room_page.dart';
import 'package:cops_and_robbers/features/session/presentation/pages/wanted_rules_page.dart';
import 'package:cops_and_robbers/features/session/presentation/providers/session_provider.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:cops_and_robbers/router/route_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'creation_flow_fakes.dart';

/// STOMP 경계만 대체.
class _FakeLobby extends LobbyNotifier {
  @override
  LobbyState build() => const LobbyState();

  @override
  Future<void> connectAndSubscribe({
    required int gameId,
    void Function(LobbyEventDto event)? onGameStart,
  }) async {
    state = state.copyWith(connectionState: StompConnectionState.connected);
  }

  @override
  void disconnectLobby() {}
}

void main() {
  setUpAll(loadAppFonts);

  testWidgets(
    'host_reads_that_one_fugitive_is_drawn_at_start_when_a_wanted_room_opens',
    (tester) async {
      await _pumpRoom(tester, players: 4);
      expect(find.text('첫 수배범은 누구일까요?'), findsOneWidget);
      expect(find.text('한 명은 수배범, 나머지는 보안관!'), findsOneWidget);
      expect(find.text('현상금을 가장 많이 모으면 이겨요'), findsOneWidget);
      // 이 방 설정(5판 3분)으로 걸리는 시간
      expect(find.text('약 18분 소요'), findsOneWidget);
      expect(find.textContaining('좀비'), findsNothing);
    },
  );

  testWidgets('rules_link_opens_wanted_rules_when_tapped_in_the_intro', (
    tester,
  ) async {
    await _pumpRoom(tester, players: 4);
    await tester.tap(find.text('게임 규칙 보기'));
    await tester.pumpAndSettle();

    expect(find.byType(WantedRulesPage), findsOneWidget);
    expect(find.text('두 가지 역할'), findsOneWidget);
    // 이 방의 설정값
    expect(find.text('5판'), findsOneWidget);
  });

  // 안내는 닫는 것 없이 참가자 목록과 함께 스크롤한다
  testWidgets('wanted_intro_has_no_close_button', (tester) async {
    await _pumpRoom(tester, players: 4);

    expect(find.text('첫 수배범은 누구일까요?'), findsOneWidget);
    expect(find.bySemanticsLabel('닫기'), findsNothing);
  });

  testWidgets(
    'host_reads_that_four_players_are_needed_when_three_wait_in_a_wanted_room',
    (tester) async {
      await _pumpRoom(tester, players: 3);
      expect(find.text('게임을 시작하려면 참가자가 4명 이상 필요해요'), findsOneWidget);
      await tester.tap(find.text('게임 시작'));
      await tester.pumpAndSettle();
      expect(find.text('게임을 시작할까요?'), findsNothing);
    },
  );

  testWidgets(
    'start_confirm_shows_three_sheriffs_and_one_fugitive_when_four_wait',
    (tester) async {
      await _pumpRoom(tester, players: 4);
      await tester.tap(find.text('게임 시작'));
      await tester.pumpAndSettle();
      expect(find.text('보안관 3명'), findsOneWidget);
      expect(find.text('수배범 1명'), findsOneWidget);
    },
  );

  testWidgets('shared_invite_names_the_wanted_mode_when_host_shares_the_code', (
    tester,
  ) async {
    // 공유 시트는 플랫폼 채널 경계
    const channel = MethodChannel('dev.fluttercommunity.plus/share');
    final shared = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      call,
    ) async {
      shared.add((call.arguments as Map)['text'] as String);
      return 'dev.fluttercommunity.plus/share/unavailable';
    });
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        channel,
        null,
      ),
    );
    await _pumpRoom(tester, players: 4);
    await tester.tap(find.text('ABC123'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('공유하기'));
    await tester.pumpAndSettle();
    expect(shared.single, startsWith('친구가 현상수배 모드 방에 초대했어요! 초대 코드 ABC123\n'));
  });

  // 작은 폰에서 글씨를 키운 방장 — 시작 못 하는 이유 문구까지 떠 있다
  testWidgets(
    'wanted_lobby_does_not_overflow_when_phone_is_small_and_text_is_large',
    (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      for (final locale in ['ko', 'en', 'ja', 'es']) {
        await _pumpRoom(
          tester,
          players: 3,
          locale: locale,
          screen: const Size(360, 690),
        );
        expect(tester.takeException(), isNull, reason: locale);
        final l10n = await AppLocalizations.delegate.load(Locale(locale));
        expect(
          find.text(l10n.errorCodeInvalidTeamCompositionWanted),
          findsOneWidget,
          reason: locale,
        );
        await tester.pumpWidget(const SizedBox());
      }
    },
  );

  testWidgets('info_button_opens_wanted_rules_when_room_is_wanted', (
    tester,
  ) async {
    await _pumpRoom(tester, players: 4);
    await tester.tap(_infoButton);
    await tester.pumpAndSettle();

    expect(find.byType(WantedRulesPage), findsOneWidget);
    expect(find.text('tutorial-route'), findsNothing);
    expect(find.text('두 가지 역할'), findsOneWidget);
    // 이 방의 설정값
    for (final value in ['5판', '3분', '30초', '1분마다']) {
      expect(find.text(value), findsOneWidget, reason: value);
    }
  });

  // 경찰과 도둑 튜토리얼은 이 모드의 규칙이 아니다
  testWidgets('tutorial_does_not_open_when_first_entering_a_wanted_room', (
    tester,
  ) async {
    await _pumpRoom(tester, players: 4, tutorialSeen: false);
    await tester.pumpAndSettle();

    expect(find.text('tutorial-route'), findsNothing);
    expect(find.text('게임 시작'), findsOneWidget);
  });

  testWidgets(
    'wanted_rules_do_not_overflow_when_phone_is_small_and_text_is_large',
    (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      for (final locale in ['ko', 'en', 'ja', 'es']) {
        await _pumpRoom(
          tester,
          players: 4,
          locale: locale,
          screen: const Size(360, 690),
        );
        await tester.tap(_infoButton);
        await tester.pumpAndSettle();
        expect(find.byType(WantedRulesPage), findsOneWidget, reason: locale);
        expect(tester.takeException(), isNull, reason: locale);
        await tester.pumpWidget(const SizedBox());
      }
    },
  );
}

Finder get _infoButton => find.byWidgetPredicate(
  (w) => w is FlatIconButton && w.assetPath == AppIcons.info,
);

/// [players]명이 모인 현상수배 대기방을 방장(11번)으로 연다.
Future<void> _pumpRoom(
  WidgetTester tester, {
  required int players,
  String locale = 'ko',
  Size screen = const Size(393, 852),
  bool tutorialSeen = true,
}) async {
  SharedPreferences.setMockInitialValues({
    'tutorial_seen_classic': tutorialSeen,
  });
  final oldLocation = GeolocatorPlatform.instance;
  GeolocatorPlatform.instance = FakeLocation();
  addTearDown(() => GeolocatorPlatform.instance = oldLocation);
  tester.view.physicalSize = screen * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  final container = ProviderContainer(
    overrides: [
      lobbyProvider.overrideWith(_FakeLobby.new),
      fetchLobbyInfoProvider(7).overrideWith(
        (ref) async => LobbyInfoResponse(
          myParticipantId: 11,
          hostParticipantId: 11,
          inviteCode: 'ABC123',
          participants: [
            for (var i = 0; i < players; i++)
              LobbyParticipantInfo(
                participantId: 11 + i,
                nickname: 'p$i',
                team: 'POLICE',
              ),
          ],
        ),
      ),
      fetchGameSettingsProvider(7).overrideWith(
        (ref) async => GameSettingsResponse(
          roundDurationMinutes: 30,
          locationRevealIntervalMinutes: 5,
          policeWaitMinutes: 5,
          maxParticipants: 30,
          gameMode: GameMode.wanted,
          wanted: const WantedSettings(
            rounds: 5,
            roundSeconds: 180,
            headStartSeconds: 30,
            revealIntervalSeconds: 60,
          ),
        ),
      ),
    ],
  );
  addTearDown(container.dispose);
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => const WaitingRoomPage(sessionId: '7'),
      ),
      GoRoute(
        path: RoutePaths.gameTutorial,
        builder: (_, _) => const Scaffold(body: Text('tutorial-route')),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: ScreenUtilInit(
        designSize: const Size(393, 852),
        builder: (_, _) => MaterialApp.router(
          routerConfig: router,
          locale: Locale(locale),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    ),
  );
  for (var i = 0; i < 20; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}
