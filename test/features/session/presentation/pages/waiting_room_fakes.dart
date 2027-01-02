import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/features/game/presentation/providers/game_event_provider.dart';
import 'package:cops_and_robbers/features/lobby/data/models/lobby_event_dto.dart';
import 'package:cops_and_robbers/features/lobby/presentation/providers/lobby_provider.dart';
import 'package:cops_and_robbers/features/session/data/models/game_settings_response.dart';
import 'package:cops_and_robbers/features/session/data/models/lobby_info_response.dart';
import 'package:cops_and_robbers/features/session/domain/entities/wanted_settings.dart';
import 'package:cops_and_robbers/features/session/presentation/pages/waiting_room_page.dart';
import 'package:cops_and_robbers/features/session/presentation/providers/session_provider.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:cops_and_robbers/router/route_paths.dart';
import 'package:flutter/material.dart';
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

/// [players]명이 모인 [gameMode] 대기방을 연다. 방장은 11번, 보는 사람은 [me].
///
/// 현상수배가 아닌 방은 참가자가 경찰·도둑으로 번갈아 들어온다.
Future<void> pumpRoom(
  WidgetTester tester, {
  required int players,
  String locale = 'ko',
  Size screen = const Size(393, 852),
  bool tutorialSeen = true,
  GameMode gameMode = GameMode.wanted,
  int me = 11,
}) async {
  SharedPreferences.setMockInitialValues({
    'tutorial_seen_classic': tutorialSeen,
    'tutorial_seen_tag': tutorialSeen,
    'tutorial_seen_zombie': tutorialSeen,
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
          myParticipantId: me,
          hostParticipantId: 11,
          inviteCode: 'ABC123',
          participants: [
            for (var i = 0; i < players; i++)
              LobbyParticipantInfo(
                participantId: 11 + i,
                nickname: 'p$i',
                team: gameMode == GameMode.wanted || i.isEven
                    ? 'POLICE'
                    : 'ROBBER',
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
          gameMode: gameMode,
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
