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
    'host_reads_that_two_players_are_needed_when_alone_in_a_new_zombie_room',
    (tester) async {
      await _pumpRoom(tester, players: 1, startChaserCount: 1);
      expect(find.text(_needTwo), findsOneWidget);
    },
  );

  // 좀비 3명으로 방을 만들었는데 친구가 둘만 온 상황 — 2명 이상이라 앞 문구는 틀린 말이다
  testWidgets(
    'host_reads_the_allowed_zombie_count_when_zombies_would_be_everyone',
    (tester) async {
      await _pumpRoom(tester, players: 3, startChaserCount: 3);
      expect(find.text('시작 좀비 수는 1명부터 2명까지 설정할 수 있어요'), findsOneWidget);
      expect(find.text(_needTwo), findsNothing);
    },
  );

  testWidgets('host_sees_no_reason_when_the_zombie_game_can_start', (
    tester,
  ) async {
    await _pumpRoom(tester, players: 4, startChaserCount: 1);
    expect(find.text(_needTwo), findsNothing);
    expect(find.textContaining('시작 좀비 수는'), findsNothing);
  });

  testWidgets('guest_sees_no_reason_when_zombies_would_be_everyone', (
    tester,
  ) async {
    await _pumpRoom(tester, players: 3, startChaserCount: 3, asHost: false);
    expect(find.textContaining('시작 좀비 수는'), findsNothing);
    expect(find.text(_needTwo), findsNothing);
  });

  testWidgets('host_sees_no_reason_when_the_room_is_not_a_zombie_room', (
    tester,
  ) async {
    for (final mode in [GameMode.copsAndRobbers, GameMode.hideAndSeek]) {
      await _pumpRoom(tester, players: 1, startChaserCount: 1, mode: mode);
      expect(find.text('게임 시작'), findsOneWidget, reason: '$mode 방장 화면');
      expect(find.textContaining('참가자가 2명 이상'), findsNothing, reason: '$mode');
      await tester.pumpWidget(const SizedBox());
    }
  });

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
          lobbyProvider.overrideWith(() => lobby),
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
      expect(container.read(gameParticipantProvider)!.gameStartTime, isNull);

      api.stateCompleter.complete(_stateWith({11: 'POLICE', 22: 'ROBBER'}));
      await tester.pumpAndSettle();

      expect(container.read(gameParticipantProvider)!.team, GameTeam.robber);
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
          lobbyProvider.overrideWith(_FakeLobby.new),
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
              // 방장이 맛보기 티켓으로 시작해 5분 게임이 됐다 (#818)
              roundDurationMinutes: remote.started ? 5 : 30,
              locationRevealIntervalMinutes: remote.started ? 2 : 5,
              policeWaitMinutes: remote.started ? 1 : 5,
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
      expect(container.read(gameParticipantProvider)!.team, GameTeam.police);

      // 내려 둔 사이 시작됐고 서버는 나(22)를 생존자로 뽑았다
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      remote.started = true;
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();

      final info = container.read(gameParticipantProvider)!;
      expect(info.team, GameTeam.robber);
      expect(
        (
          info.roundTimeMinutes,
          info.locationRevealIntervalMinutes,
          info.policeWaitMinutes,
        ),
        (5, 2, 1),
      );
      expect(
        router.routerDelegate.currentConfiguration.uri.toString(),
        contains('team=ROBBER'),
      );
    },
  );
}

/// [players]명이 모인 대기방을 연다. 방장은 11번이고 [asHost]면 내가 11번이다.
Future<void> _pumpRoom(
  WidgetTester tester, {
  required int players,
  required int startChaserCount,
  GameMode mode = GameMode.zombie,
  bool asHost = true,
}) async {
  SharedPreferences.setMockInitialValues({
    'tutorial_seen_zombie': true,
    'tutorial_seen_classic': true,
    'tutorial_seen_tag': true,
  });
  final oldLocation = GeolocatorPlatform.instance;
  GeolocatorPlatform.instance = FakeLocation();
  addTearDown(() => GeolocatorPlatform.instance = oldLocation);
  tester.view.physicalSize = const Size(393, 852) * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  final container = ProviderContainer(
    overrides: [
      lobbyProvider.overrideWith(_FakeLobby.new),
      fetchLobbyInfoProvider(7).overrideWith(
        (ref) async => LobbyInfoResponse(
          myParticipantId: asHost ? 11 : 12,
          hostParticipantId: 11,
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
          gameMode: mode,
          startChaserCount: startChaserCount,
        ),
      ),
    ],
  );
  addTearDown(container.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: ScreenUtilInit(
        designSize: const Size(393, 852),
        builder: (_, _) => MaterialApp(
          home: const WaitingRoomPage(sessionId: '7'),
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
}

const _needTwo = '게임을 시작하려면 참가자가 2명 이상 필요해요';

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
