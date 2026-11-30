import 'dart:async';

import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/core/constants/game_team.dart';
import 'package:cops_and_robbers/core/theme/role_theme_provider.dart';
import 'package:cops_and_robbers/features/game/data/datasources/game_system_api_datasource.dart';
import 'package:cops_and_robbers/features/game/presentation/providers/game_event_provider.dart';
import 'package:cops_and_robbers/features/lobby/data/models/lobby_event_dto.dart';
import 'package:cops_and_robbers/features/lobby/presentation/providers/lobby_provider.dart';
import 'package:cops_and_robbers/features/session/data/models/game_settings_response.dart';
import 'package:cops_and_robbers/features/session/data/datasources/session_remote_datasource.dart';
import 'package:cops_and_robbers/features/session/data/models/lobby_info_response.dart';
import 'package:cops_and_robbers/features/session/data/models/user_game_status_model.dart';
import 'package:cops_and_robbers/features/session/presentation/pages/waiting_room_page.dart';
import 'package:cops_and_robbers/features/session/presentation/providers/game_participant_provider.dart';
import 'package:cops_and_robbers/features/session/presentation/providers/session_provider.dart';
import 'package:cops_and_robbers/features/session/presentation/widgets/zombie_lobby_sections.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'creation_flow_fakes.dart';

/// STOMP 경계만 대체 — 게임 시작 콜백을 붙잡아 두고 테스트가 직접 쏜다.
class _FakeLobby extends LobbyNotifier {
  void Function(LobbyEventDto event)? onGameStart;

  @override
  LobbyState build() => const LobbyState();

  @override
  Future<void> connectAndSubscribe({
    required int gameId,
    void Function(LobbyEventDto event)? onGameStart,
  }) async {
    this.onGameStart = onGameStart;
    state = state.copyWith(connectionState: StompConnectionState.connected);
  }

  @override
  void disconnectLobby() {}
}

/// HTTP 경계 대체 — `GET /state` 응답을 테스트가 늦추거나 실패시킨다.
class _FakeGameSystemApi implements GameSystemApi {
  final stateCompleter = Completer<GameStateModel>();

  @override
  Future<GameStateModel> getGameState(int gameId) => stateCompleter.future;

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

GameStateModel _stateWith(Map<int, String> teams) => GameStateModel(
  participants: [
    for (final e in teams.entries)
      ParticipantInfoModel(
        participantId: e.key,
        nickname: 'p${e.key}',
        team: e.value,
        status: 'ALIVE',
      ),
  ],
);

void main() {
  setUpAll(loadAppFonts);

  testWidgets(
    'waiting_room_stays_light_and_then_enters_as_survivor_when_zombie_game_starts',
    (tester) async {
      // 첫 입장 튜토리얼이 대기방 위로 열리지 않게 본 것으로 둔다
      // (좀비 모드 방은 좀비 튜토리얼을 열고, 그 "봤음" 키가 tutorial_seen_zombie다)
      SharedPreferences.setMockInitialValues({'tutorial_seen_zombie': true});
      final oldLocation = GeolocatorPlatform.instance;
      GeolocatorPlatform.instance = FakeLocation();
      addTearDown(() => GeolocatorPlatform.instance = oldLocation);
      tester.view.physicalSize = const Size(393, 852) * 3;
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);

      final lobby = _FakeLobby();
      final api = _FakeGameSystemApi();
      // 로비 팀이 POLICE로 남아 있는 내(22)가 생존자로 뽑힌 경우
      final container = ProviderContainer(
        overrides: [
          lobbyNotifierProvider.overrideWith(() => lobby),
          gameSystemApiProvider.overrideWithValue(api),
          fetchLobbyInfoProvider(7).overrideWith(
            (ref) async => const LobbyInfoResponse(
              myParticipantId: 22,
              hostParticipantId: 11,
              participants: [
                LobbyParticipantInfo(
                  participantId: 11,
                  nickname: '방장',
                  team: 'POLICE',
                ),
                LobbyParticipantInfo(
                  participantId: 22,
                  nickname: '나',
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
              maxParticipants: 10,
              gameMode: GameMode.zombie,
            ),
          ),
        ],
      );
      addTearDown(container.dispose);
      final router = GoRouter(
        initialLocation: '/room',
        routes: [
          GoRoute(
            path: '/room',
            builder: (_, _) => const WaitingRoomPage(sessionId: '7'),
          ),
          GoRoute(
            path: '/game/:id',
            builder: (_, _) => const Scaffold(body: Text('게임 화면')),
          ),
        ],
      );
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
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
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(find.byType(ZombieLobbySections), findsOneWidget);

      lobby.onGameStart!(
        const LobbyEventDto(
          eventId: 'e1',
          gameId: 7,
          type: LobbyEventType.gameStart,
          timestamp: '2026-12-01T19:00:00+09:00',
          data: {'startTime': '2026-12-01T19:00:00+09:00'},
        ),
      );
      await tester.pump();

      // 팀 조회를 기다리는 동안: 아직 대기방이고 밝다
      expect(find.byType(ZombieLobbySections), findsOneWidget);
      expect(container.read(roleThemeProvider), isFalse);
      expect(
        container.read(gameParticipantNotifierProvider)!.gameStartTime,
        isNull,
      );

      api.stateCompleter.complete(_stateWith({11: 'POLICE', 22: 'ROBBER'}));
      await tester.pumpAndSettle();

      expect(
        container.read(gameParticipantNotifierProvider)!.team,
        GameTeam.robber,
      );
      expect(
        router.routerDelegate.currentConfiguration.uri.toString(),
        contains('team=ROBBER'),
      );
    },
  );

  // 앱을 내려 둔 사이 좀비 게임이 시작됐다. 로비 팀은 POLICE, 서버가 준 팀은 ROBBER.
  testWidgets(
    'participant_team_follows_server_when_game_started_while_app_was_in_background',
    (tester) async {
      SharedPreferences.setMockInitialValues({'tutorial_seen_zombie': true});
      final oldLocation = GeolocatorPlatform.instance;
      GeolocatorPlatform.instance = FakeLocation();
      addTearDown(() => GeolocatorPlatform.instance = oldLocation);
      tester.view.physicalSize = const Size(393, 852) * 3;
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);

      final remote = _FakeSessionRemote();
      final container = ProviderContainer(
        overrides: [
          lobbyNotifierProvider.overrideWith(_FakeLobby.new),
          sessionRemoteDataSourceProvider.overrideWithValue(remote),
          fetchLobbyInfoProvider(7).overrideWith(
            (ref) async => const LobbyInfoResponse(
              myParticipantId: 22,
              hostParticipantId: 11,
              participants: [
                LobbyParticipantInfo(
                  participantId: 11,
                  nickname: '방장',
                  team: 'POLICE',
                ),
                LobbyParticipantInfo(
                  participantId: 22,
                  nickname: '나',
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
              maxParticipants: 10,
              gameMode: GameMode.zombie,
              gameStartTime: remote.started
                  ? '2026-12-01T19:00:00+09:00'
                  : null,
            ),
          ),
        ],
      );
      addTearDown(container.dispose);
      final router = GoRouter(
        initialLocation: '/room',
        routes: [
          GoRoute(
            path: '/room',
            builder: (_, _) => const WaitingRoomPage(sessionId: '7'),
          ),
          GoRoute(
            path: '/game/:id',
            builder: (_, _) => const Scaffold(body: Text('게임 화면')),
          ),
        ],
      );
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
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
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(find.byType(ZombieLobbySections), findsOneWidget);
      expect(
        container.read(gameParticipantNotifierProvider)!.team,
        GameTeam.police,
      );

      // 내려 둔 사이 시작됐고 서버는 나(22)를 생존자로 뽑았다
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      remote.started = true;
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();

      expect(
        container.read(gameParticipantNotifierProvider)!.team,
        GameTeam.robber,
      );
      expect(
        router.routerDelegate.currentConfiguration.uri.toString(),
        contains('team=ROBBER'),
      );
    },
  );
}

/// HTTP 경계 대체 — 앱 복귀 때 묻는 "내 게임 상태"만 답한다.
class _FakeSessionRemote implements SessionRemoteDataSource {
  bool started = false;

  @override
  Future<UserGameStatusModel> getMyActiveGame() async => UserGameStatusModel(
    isParticipating: true,
    participationInfo: UserGameParticipationModel(
      gameId: 7,
      participantId: 22,
      gameStatus: started ? 'IN_PROGRESS' : 'WAITING',
      team: started ? 'ROBBER' : 'POLICE',
    ),
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}
