import 'dart:async';
import 'dart:convert';
import 'dart:ui';

import 'package:dio/dio.dart';
import 'package:fake_async/fake_async.dart';
import 'package:stomp_dart_client/stomp_dart_client.dart';
import 'package:cops_and_robbers/core/constants/game_team.dart';
import 'package:cops_and_robbers/core/theme/role_theme_provider.dart';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cops_and_robbers/features/game/data/datasources/game_event_stomp_datasource.dart';
import 'package:cops_and_robbers/features/game/data/datasources/game_system_api_datasource.dart';
import 'package:cops_and_robbers/features/game/data/models/arrest_request_model.dart';
import 'package:cops_and_robbers/features/game/data/models/arrest_response_model.dart';
import 'package:cops_and_robbers/features/game/data/models/game_area_model.dart';
import 'package:cops_and_robbers/features/game/data/models/game_event_model.dart';
import 'package:cops_and_robbers/features/game/data/models/wanted_round_model.dart';
import 'package:cops_and_robbers/core/utils/iso_timestamp_parser.dart';
import 'package:cops_and_robbers/features/game/data/services/event_arrest_storage.dart';
import 'package:cops_and_robbers/features/game/presentation/providers/game_event_provider.dart';
import 'package:cops_and_robbers/features/game/domain/zone_warning_flow.dart';
import 'package:cops_and_robbers/features/auth/presentation/providers/token_provider.dart';
import 'package:cops_and_robbers/features/session/presentation/providers/game_participant_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/core/i18n/locale_provider.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';

/// STOMP 실제 연결을 차단하는 fake.
/// build()가 datasource를 watch하므로 주입해 네트워크 부작용을 막는다.
class _FakeDatasource extends GameEventStompDatasource {
  @override
  void connect(String wsUrl, String accessToken) {
    // no-op (실제 WS 연결 차단)
  }
}

/// 체포/탈옥 REST 경계 fake — 성공/실패/지연(gate)을 제어한다.
///
/// [arrestGate]가 설정되면 arrest()가 그 Completer 완료까지 대기하여
/// "API 진행 중" 상태를 재현한다(재진입 방어 테스트용).
class _FakeGameSystemApi implements GameSystemApi {
  Object? arrestError;
  Object? escapeError;
  Completer<void>? arrestGate;
  Completer<void>? escapeGate;

  int arrestCount = 0;
  int escapeCount = 0;
  (int, int)? lastArrest;
  int? lastEscapeGameId;

  @override
  Future<ArrestResponseModel> arrest(
    int gameId,
    ArrestRequestModel body,
  ) async {
    arrestCount++;
    lastArrest = (gameId, body.robberParticipantId);
    if (arrestGate != null) await arrestGate!.future;
    if (arrestError != null) throw arrestError!;
    return const ArrestResponseModel(robberNickname: '도둑', remainingThieves: 1);
  }

  Object? forceArrestError;
  int forceArrestCount = 0;

  @override
  Future<ArrestResponseModel> forceArrest(int gameId) async {
    forceArrestCount++;
    if (forceArrestError != null) throw forceArrestError!;
    return const ArrestResponseModel(robberNickname: '도둑', remainingThieves: 1);
  }

  @override
  Future<void> escape(int gameId) async {
    escapeCount++;
    lastEscapeGameId = gameId;
    if (escapeGate != null) await escapeGate!.future;
    if (escapeError != null) throw escapeError!;
  }

  @override
  Future<GameAreaModel> getArea(int gameId) => throw UnimplementedError();

  /// 복구 조회(`GET /state`)가 돌려줄 응답. null이면 호출 자체가 테스트 실수다.
  GameStateModel? gameState;
  int gameStateCalls = 0;

  /// 설정하면 조회 응답이 Completer 완료까지 늦어진다.
  Completer<void>? gameStateGate;

  @override
  Future<GameStateModel> getGameState(int gameId) async {
    gameStateCalls++;
    if (gameStateGate != null) await gameStateGate!.future;
    return gameState ?? (throw UnimplementedError());
  }
}

ProviderContainer _container({required _FakeGameSystemApi api}) {
  final c = ProviderContainer(
    overrides: [
      gameEventStompDatasourceProvider.overrideWithValue(_FakeDatasource()),
      gameSystemApiProvider.overrideWithValue(api),
    ],
  );
  // autoDispose 생존 유지 (notifier가 테스트 중 dispose되지 않도록)
  c.listen(gameEventProvider, (_, _) {}, fireImmediately: true);
  addTearDown(c.dispose);
  return c;
}

/// 이벤트 주입 가능한 STOMP datasource fake — onEvent를 테스트가 직접 발행한다.
/// 서버 `ARREST` 브로드캐스트를 모사해 STOMP 기준 검거 집계(스펙 §3)를 검증한다.
class _EventInjectableDatasource extends GameEventStompDatasource {
  final _events = StreamController<GameEventModel>.broadcast();
  final connections = StreamController<StompConnectionState>.broadcast();
  final errors = StreamController<StompErrorInfo>.broadcast();

  @override
  Stream<StompConnectionState> get onConnectionState => connections.stream;

  @override
  Stream<StompErrorInfo> get onError => errors.stream;

  @override
  void dispose() {
    _events.close();
    connections.close();
    errors.close();
    super.dispose();
  }

  @override
  Stream<GameEventModel> get onEvent => _events.stream;

  @override
  void connect(String wsUrl, String accessToken) {
    // no-op (실제 WS 연결 차단)
  }

  @override
  void subscribeEvents(int gameId, {required String? team, int? round}) {
    // no-op (실제 STOMP 구독 차단)
  }

  /// [policeId]가 null이면 구역 밖 강제 체포(#668) — 서버가 `police: null`로 보낸다.
  void emitArrest({
    required int? policeId,
    required int robberId,
    String robberNickname = '운영진',
  }) {
    _events.add(
      GameEventModel(
        type: GameEventType.arrest,
        data: {
          'police': policeId == null
              ? null
              : {
                  'participantId': policeId,
                  'nickname': '경찰',
                  'status': 'ALIVE',
                },
          'robber': {
            'participantId': robberId,
            'nickname': robberNickname,
            'status': 'ALIVE',
          },
          'remainingThieves': 1,
        },
      ),
    );
  }

  void emitPoliceMoveStart() {
    _events.add(
      GameEventModel(
        type: GameEventType.policeMoveStart,
        timestamp: DateTime.now().toUtc().toIso8601String(),
      ),
    );
  }

  void emitReveal({
    required List<Map<String, dynamic>> locations,
    int? chaser,
    int? runner,
  }) {
    _events.add(
      GameEventModel(
        type: GameEventType.locationReveal,
        timestamp: DateTime.now().toUtc().toIso8601String(),
        data: {
          'locations': locations,
          'chaserVisionRadiusInMeters': chaser,
          'runnerVisionRadiusInMeters': runner,
        },
      ),
    );
  }

  void emitConnected() => connections.add(StompConnectionState.connected);

  void emitStart() {
    _events.add(
      GameEventModel(
        type: GameEventType.start,
        data: {'startTime': DateTime.now().toUtc().toIso8601String()},
      ),
    );
  }
}

/// 연결·구독 호출 수를 세고 소켓이 알고 있는 상태를 테스트가 정하는 fake.
class _CountingDatasource extends _EventInjectableDatasource {
  int connectCount = 0;
  int subscribeCount = 0;
  StompConnectionState socketState = StompConnectionState.disconnected;

  @override
  StompConnectionState get currentState => socketState;

  @override
  void connect(String wsUrl, String accessToken) => connectCount++;

  @override
  void subscribeEvents(int gameId, {required String? team, int? round}) => subscribeCount++;

  /// 소켓 상태가 바뀌고 그 상태가 스트림으로도 나간다.
  void emit(StompConnectionState state) {
    socketState = state;
    connections.add(state);
  }
}

/// connectAndSubscribe가 토큰을 요구하므로 항상 유효 토큰을 주는 fake.
class _FakeTokenProvider implements TokenProvider {
  /// 설정하면 토큰 조회가 완료될 때까지 기다린다 — 재연결이 진행 중인 상태를 만든다.
  Completer<void>? gate;

  @override
  Future<String?> getAccessToken() async {
    if (gate != null) await gate!.future;
    return 'test-token';
  }

  /// 설정하면 토큰 갱신이 완료될 때까지 기다린다.
  Completer<void>? refreshGate;

  @override
  Future<String?> refreshAccessTokenIfNeeded() async {
    if (refreshGate != null) await refreshGate!.future;
    return 'test-token';
  }
}

/// 이벤트 주입 datasource + 이벤트 모드 참가자(내 participantId)를 세팅한 컨테이너.
ProviderContainer _eventContainer({
  required _EventInjectableDatasource datasource,
  required int myParticipantId,
  EventArrestStorage? storage,
  bool isEventGame = true,
}) {
  final c = ProviderContainer(
    overrides: [
      gameEventStompDatasourceProvider.overrideWithValue(datasource),
      gameSystemApiProvider.overrideWithValue(_FakeGameSystemApi()),
      tokenProviderProvider.overrideWithValue(_FakeTokenProvider()),
      if (storage != null)
        eventArrestStorageProvider.overrideWithValue(storage),
    ],
  );
  c.listen(gameEventProvider, (_, _) {}, fireImmediately: true);
  c
      .read(gameParticipantProvider.notifier)
      .setGameInfo(
        gameId: 1,
        nickname: '경찰',
        team: 'police',
        participantId: myParticipantId,
        isEventGame: isEventGame,
      );
  addTearDown(c.dispose);
  return c;
}

/// `WANTED_ROUND_START`의 data. 판마다 1분 뒤에 시작한다. 선택 값은 뺀다.
Map<String, dynamic> _wantedData(int round, {int wantedId = 31}) => {
  'roundNumber': round,
  'totalRounds': 7,
  'wantedParticipantId': wantedId,
  'startedAt': '2027-01-02T14:0$round:00',
};

Map<String, dynamic> _revealedAt(int participantId) => {
  'participantId': participantId,
  'latitude': 37.551,
  'longitude': 127.07,
};

GameParticipantInfo _participant({
  int? policeWaitMinutes,
  String? gameStartTime,
}) => GameParticipantInfo(
  gameId: 1,
  team: 'police',
  nickname: '경찰',
  policeWaitMinutes: policeWaitMinutes,
  gameStartTime: gameStartTime,
);

void main() {
  // connectAndSubscribe가 ApiEndpoints.gameConnectionUrl(.env)을 읽으므로 dotenv 초기화.
  setUpAll(() => dotenv.loadFromString(envString: '', isOptional: true));

  // canPoliceArrest는 GameEventState의 메서드 → State 직접 생성으로 순수 검증.
  group('GameEventState.canPoliceArrest', () {
    test('returns_true_when_police_is_moving', () {
      const state = GameEventState(isPoliceMoving: true);
      expect(state.canPoliceArrest(participantInfo: null), isTrue);
    });

    test('returns_true_when_wait_minutes_is_zero', () {
      const state = GameEventState();
      expect(
        state.canPoliceArrest(
          participantInfo: _participant(policeWaitMinutes: 0),
        ),
        isTrue,
      );
    });

    test('returns_true_when_wait_time_already_elapsed', () {
      // gameStartTime(state)이 ISO 파싱보다 우선하므로 타임존 영향 없이 검증.
      final state = GameEventState(
        gameStartTime: DateTime.now().subtract(const Duration(minutes: 10)),
      );
      expect(
        state.canPoliceArrest(
          participantInfo: _participant(policeWaitMinutes: 5),
        ),
        isTrue,
      );
    });

    test('returns_false_when_still_within_wait_time', () {
      final state = GameEventState(
        gameStartTime: DateTime.now().subtract(const Duration(minutes: 1)),
      );
      expect(
        state.canPoliceArrest(
          participantInfo: _participant(policeWaitMinutes: 5),
        ),
        isFalse,
      );
    });

    test('returns_false_when_participant_info_is_null', () {
      const state = GameEventState();
      expect(state.canPoliceArrest(participantInfo: null), isFalse);
    });
  });

  group('GameEventNotifier.syncFromParticipants', () {
    test('overwrites_arrested_and_updates_remaining_thieves', () {
      final api = _FakeGameSystemApi();
      final c = _container(api: api);
      final notifier = c.read(gameEventProvider.notifier);

      notifier.syncFromParticipants(arrestedIds: {2, 3}, remainingThieves: 1);

      final state = c.read(gameEventProvider);
      expect(state.arrestedParticipantIds, {2, 3});
      expect(state.remainingThieves, 1);
    });

    test('removes_rearrested_id_from_escaped_set', () async {
      final api = _FakeGameSystemApi();
      final c = _container(api: api);
      final notifier = c.read(gameEventProvider.notifier);

      // 5번 탈옥 상태 시드 (escaped={5})
      notifier.syncFromParticipants(arrestedIds: {5}, remainingThieves: 1);
      await notifier.escape(1, 5);
      expect(c.read(gameEventProvider).escapedParticipantIds, contains(5));

      // 서버 동기화: 5번이 재체포됨 → escaped에서 제거되어야 함
      notifier.syncFromParticipants(arrestedIds: {5, 6}, remainingThieves: 2);

      final state = c.read(gameEventProvider);
      expect(state.arrestedParticipantIds, {5, 6});
      expect(state.escapedParticipantIds, isEmpty);
    });
  });

  group('GameEventNotifier.arrestRobber', () {
    test('adds_robber_to_arrested_when_api_succeeds', () async {
      final api = _FakeGameSystemApi();
      final c = _container(api: api);
      final notifier = c.read(gameEventProvider.notifier);

      await notifier.arrestRobber(1, 5);

      final state = c.read(gameEventProvider);
      expect(state.arrestedParticipantIds, contains(5));
      expect(state.isApiLoading, isFalse);
    });

    test('rolls_back_arrested_and_sets_error_when_api_fails', () async {
      final api = _FakeGameSystemApi()..arrestError = Exception('boom');
      final c = _container(api: api);
      final notifier = c.read(gameEventProvider.notifier);

      await notifier.arrestRobber(1, 5);

      final state = c.read(gameEventProvider);
      expect(state.arrestedParticipantIds, isNot(contains(5)));
      expect(state.errorMessage, isNotNull);
      expect(state.isApiLoading, isFalse);
    });

    test('ignores_second_call_while_first_is_in_flight', () async {
      final api = _FakeGameSystemApi()..arrestGate = Completer<void>();
      final c = _container(api: api);
      final notifier = c.read(gameEventProvider.notifier);

      final first = notifier.arrestRobber(1, 5); // gate에서 대기
      await notifier.arrestRobber(1, 6); // _pendingArrestId != null → 즉시 무시

      final mid = c.read(gameEventProvider);
      expect(mid.arrestedParticipantIds, contains(5));
      expect(mid.arrestedParticipantIds, isNot(contains(6)));
      expect(api.arrestCount, 1); // 두 번째는 API 호출 자체가 차단됨

      api.arrestGate!.complete();
      await first;
    });

    // 경찰이 마지막 도둑의 QR을 찍은 직후 게임이 끝나 결과 화면으로 넘어간 경우 —
    // 체포 응답은 게임 화면이 사라진 뒤에 도착한다. 반영할 화면이 없으니 조용히 끝나야
    // 한다 (riverpod 3은 폐기된 Notifier의 state를 건드리면 던진다).
    test('finishes_quietly_when_arrest_response_arrives_after_the_game_screen_is_gone', () async {
      final api = _FakeGameSystemApi()..arrestGate = Completer<void>();
      final c = _container(api: api);
      final pending = c.read(gameEventProvider.notifier).arrestRobber(1, 5);

      c.dispose();
      api.arrestGate!.complete();

      await expectLater(pending, completes);
      expect(api.arrestCount, 1); // 요청 자체는 서버에 갔다
    });

    // 같은 순간에 신호가 약해 체포 요청이 실패로 돌아온 경우 — 되돌릴 화면도 없다.
    test(
      'finishes_quietly_when_arrest_fails_after_the_game_screen_is_gone',
      () async {
        final api = _FakeGameSystemApi()
          ..arrestGate = Completer<void>()
          ..arrestError = Exception('connection timed out');
        final c = _container(api: api);
        final pending = c.read(gameEventProvider.notifier).arrestRobber(1, 5);

        c.dispose();
        api.arrestGate!.complete();

        await expectLater(pending, completes);
      },
    );
  });

  group('GameEventState.leftParticipantIds', () {
    test('defaults_to_empty_set', () {
      const state = GameEventState();
      expect(state.leftParticipantIds, isEmpty);
    });

    test('copyWith_updates_left_participant_ids', () {
      const state = GameEventState();
      final next = state.copyWith(leftParticipantIds: {2, 3});
      expect(next.leftParticipantIds, {2, 3});
    });

    test('copyWith_preserves_left_participant_ids_when_omitted', () {
      const state = GameEventState(leftParticipantIds: {2});
      final next = state.copyWith(isPoliceMoving: true);
      expect(next.leftParticipantIds, {2});
    });
  });

  group('GameEventNotifier.escape', () {
    for (final loss in ['disconnected', 'error', 'stompError', 'intentional']) {
      test(
        '${loss}_invalidates_old_response_and_manual_confirmation',
        () async {
          SharedPreferences.setMockInitialValues({});
          final oldGate = Completer<void>();
          final api = _FakeGameSystemApi()..escapeGate = oldGate;
          final datasource = _EventInjectableDatasource();
          final c = ProviderContainer(
            overrides: [
              gameEventStompDatasourceProvider.overrideWithValue(datasource),
              gameSystemApiProvider.overrideWithValue(api),
              tokenProviderProvider.overrideWithValue(_FakeTokenProvider()),
            ],
          );
          c.listen(gameEventProvider, (_, _) {}, fireImmediately: true);
          addTearDown(c.dispose);
          addTearDown(datasource.dispose);
          final notifier = c.read(gameEventProvider.notifier)
            ..setLocalParticipantId(5)
            ..syncFromParticipants(arrestedIds: {5}, remainingThieves: 1);
          await notifier.connectAndSubscribe(1, team: 'robber');
          datasource.connections.add(StompConnectionState.connected);
          await Future<void>.delayed(Duration.zero);
          final revision = c.read(gameEventProvider).localArrestRevision;
          final oldRequest = notifier.escape(1, 5);

          if (loss == 'intentional') {
            notifier.disconnect();
            await notifier.connectAndSubscribe(1, team: 'robber');
          } else if (loss == 'stompError') {
            datasource.errors.add(
              const StompErrorInfo(
                title: 'lost',
                status: 500,
                detail: '',
                instance: 'STOMP',
              ),
            );
          } else {
            datasource.connections.add(
              loss == 'error'
                  ? StompConnectionState.error
                  : StompConnectionState.disconnected,
            );
          }
          await Future<void>.delayed(Duration.zero);
          expect(c.read(gameEventProvider).isEscapeInFlight, isFalse);
          datasource.connections.add(StompConnectionState.connected);
          await Future<void>.delayed(Duration.zero);
          // 끊김 중 탈옥→재체포를 놓쳐도 최종 JAILED 집합은 동일하다.
          notifier.syncFromParticipants(arrestedIds: {5}, remainingThieves: 1);
          expect(
            await notifier.escape(1, 5, expectedArrestRevision: revision),
            EscapeRequestResult.ignored,
          );

          final newGate = Completer<void>();
          api.escapeGate = newGate;
          final newRequest = notifier.escape(1, 5);
          oldGate.complete();
          expect(await oldRequest, EscapeRequestResult.stale);
          expect(c.read(gameEventProvider).arrestedParticipantIds, {5});
          expect(c.read(gameEventProvider).escapedParticipantIds, isEmpty);
          expect(c.read(gameEventProvider).isEscapeInFlight, isTrue);
          newGate.complete();
          expect(await newRequest, EscapeRequestResult.success);
          expect(api.escapeCount, 2);
        },
      );
    }

    test('moves_from_arrested_to_escaped_when_api_succeeds', () async {
      final api = _FakeGameSystemApi();
      final c = _container(api: api);
      final notifier = c.read(gameEventProvider.notifier);

      notifier.syncFromParticipants(arrestedIds: {5}, remainingThieves: 1);
      final result = await notifier.escape(1, 5);

      final state = c.read(gameEventProvider);
      expect(result, EscapeRequestResult.success);
      expect(state.arrestedParticipantIds, isNot(contains(5)));
      expect(state.escapedParticipantIds, contains(5));
      expect(state.isApiLoading, isFalse);
    });

    test('restores_arrested_and_sets_error_when_api_fails', () async {
      final api = _FakeGameSystemApi()..escapeError = Exception('boom');
      final c = _container(api: api);
      final notifier = c.read(gameEventProvider.notifier);

      notifier.syncFromParticipants(arrestedIds: {5}, remainingThieves: 1);
      final result = await notifier.escape(1, 5);

      final state = c.read(gameEventProvider);
      expect(result, EscapeRequestResult.failure);
      expect(state.arrestedParticipantIds, contains(5));
      expect(state.escapedParticipantIds, isNot(contains(5)));
      expect(state.errorMessage, isNotNull);
    });

    test('escape_submits_once_when_manual_requests_overlap', () async {
      final gate = Completer<void>();
      final api = _FakeGameSystemApi()..escapeGate = gate;
      final c = _container(api: api);
      final notifier = c.read(gameEventProvider.notifier);
      notifier.syncFromParticipants(arrestedIds: {5}, remainingThieves: 1);

      final firstRequest = notifier.escape(1, 5);
      await Future<void>.delayed(Duration.zero);
      final duplicateRequest = await notifier.escape(1, 5);

      expect(duplicateRequest, EscapeRequestResult.ignored);
      expect(api.escapeCount, 1);
      expect(c.read(gameEventProvider).isEscapeInFlight, isTrue);

      gate.complete();
      expect(await firstRequest, EscapeRequestResult.success);
      expect(c.read(gameEventProvider).isEscapeInFlight, isFalse);
    });

    test('late_failure_does_not_overwrite_a_new_arrest_cycle', () async {
      final gate = Completer<void>();
      final api = _FakeGameSystemApi()
        ..escapeGate = gate
        ..escapeError = Exception('boom');
      final c = _container(api: api);
      final notifier = c.read(gameEventProvider.notifier);
      notifier.setLocalParticipantId(5);
      notifier.syncFromParticipants(arrestedIds: {5}, remainingThieves: 1);

      final oldRequest = notifier.escape(1, 5);
      await Future<void>.delayed(Duration.zero);
      notifier.syncFromParticipants(arrestedIds: {}, remainingThieves: 2);
      notifier.syncFromParticipants(arrestedIds: {5}, remainingThieves: 1);
      gate.complete();

      expect(await oldRequest, EscapeRequestResult.stale);
      final state = c.read(gameEventProvider);
      expect(state.arrestedParticipantIds, contains(5));
      expect(state.escapedParticipantIds, isNot(contains(5)));
      expect(state.errorMessage, isNull);
      expect(state.isEscapeInFlight, isFalse);
    });

    test('rearrest_event_wins_over_an_in_flight_escape_response', () async {
      SharedPreferences.setMockInitialValues({});
      final gate = Completer<void>();
      final api = _FakeGameSystemApi()..escapeGate = gate;
      final datasource = _EventInjectableDatasource();
      final c = ProviderContainer(
        overrides: [
          gameEventStompDatasourceProvider.overrideWithValue(datasource),
          gameSystemApiProvider.overrideWithValue(api),
          tokenProviderProvider.overrideWithValue(_FakeTokenProvider()),
        ],
      );
      c.listen(gameEventProvider, (_, _) {}, fireImmediately: true);
      addTearDown(c.dispose);
      final notifier = c.read(gameEventProvider.notifier)
        ..setLocalParticipantId(5)
        ..syncFromParticipants(arrestedIds: {5}, remainingThieves: 1);
      await notifier.connectAndSubscribe(1, team: 'robber');

      final escape = notifier.escape(1, 5);
      await Future<void>.delayed(Duration.zero);
      datasource.emitArrest(policeId: 2, robberId: 5);
      await Future<void>.delayed(Duration.zero);
      gate.complete();
      expect(await escape, EscapeRequestResult.stale);

      final state = c.read(gameEventProvider);
      expect(state.arrestedParticipantIds, contains(5));
      expect(state.escapedParticipantIds, isNot(contains(5)));
      expect(state.isEscapeInFlight, isFalse);
    });

    test('ignores_confirmation_opened_in_a_previous_arrest_cycle', () async {
      final api = _FakeGameSystemApi();
      final c = _container(api: api);
      final notifier = c.read(gameEventProvider.notifier);
      notifier.setLocalParticipantId(5);
      notifier.syncFromParticipants(arrestedIds: {5}, remainingThieves: 1);
      final previousRevision = c.read(gameEventProvider).localArrestRevision;

      notifier.syncFromParticipants(arrestedIds: {}, remainingThieves: 2);
      notifier.syncFromParticipants(arrestedIds: {5}, remainingThieves: 1);
      final result = await notifier.escape(
        1,
        5,
        expectedArrestRevision: previousRevision,
      );

      expect(result, EscapeRequestResult.ignored);
      expect(api.escapeCount, 0);
      expect(c.read(gameEventProvider).arrestedParticipantIds, contains(5));
    });
  });

  group('GameEventNotifier.requestEventArrest (체포 트리거 전용)', () {
    test(
      'returns_true_and_leaves_local_set_untouched_when_api_succeeds',
      () async {
        final api = _FakeGameSystemApi();
        final c = _container(api: api);
        final notifier = c.read(gameEventProvider.notifier);

        final ok = await notifier.requestEventArrest(1, 7);

        expect(ok, isTrue);
        expect(api.lastArrest, (1, 7));
        final s = c.read(gameEventProvider);
        // 카운트·집합은 STOMP ARREST 수신이 담당 — 트리거만으로는 비어 있어야 함
        expect(s.myArrestedRobberIds, isEmpty);
        expect(s.arrestedParticipantIds, isEmpty);
        expect(s.isApiLoading, isFalse);
      },
    );

    test('returns_false_and_keeps_set_empty_when_api_fails', () async {
      final api = _FakeGameSystemApi()..arrestError = Exception('boom');
      final c = _container(api: api);
      final notifier = c.read(gameEventProvider.notifier);

      final ok = await notifier.requestEventArrest(1, 7);

      expect(ok, isFalse);
      final s = c.read(gameEventProvider);
      expect(s.myArrestedRobberIds, isEmpty);
      expect(s.isApiLoading, isFalse);
    });

    test('ignores_second_request_while_first_in_flight', () async {
      final api = _FakeGameSystemApi()..arrestGate = Completer<void>();
      final c = _container(api: api);
      final notifier = c.read(gameEventProvider.notifier);

      final first = notifier.requestEventArrest(1, 7); // gate에서 대기
      final second = await notifier.requestEventArrest(1, 8); // pending → false

      expect(second, isFalse);
      expect(api.arrestCount, 1); // 두 번째는 API 호출 자체가 차단됨

      api.arrestGate!.complete();
      expect(await first, isTrue);
    });
  });

  group('GameEventNotifier event-mode arrest (STOMP ARREST 기준, 스펙 §3)', () {
    setUp(() => SharedPreferences.setMockInitialValues({}));
    tearDown(() => SharedPreferences.setMockInitialValues({}));

    test('arrest_event_increments_local_count_when_police_is_me', () async {
      final ds = _EventInjectableDatasource();
      final c = _eventContainer(datasource: ds, myParticipantId: 100);
      final notifier = c.read(gameEventProvider.notifier);
      await notifier.connectAndSubscribe(1, team: 'police'); // _eventSub 배선

      ds.emitArrest(policeId: 100, robberId: 7, robberNickname: '운영진A');
      await Future<void>.delayed(Duration.zero); // broadcast 전달 대기

      final s = c.read(gameEventProvider);
      expect(s.myArrestedRobberIds, {7});
      expect(s.myArrestSeq, 1); // 증거 다이얼로그 트리거 신호
      expect(s.lastMyArrestNickname, '운영진A');
      expect(s.arrestedParticipantIds, isEmpty); // 전역 수감 미변경(도둑 ALIVE)
    });

    test('arrest_event_ignored_when_police_is_other', () async {
      final ds = _EventInjectableDatasource();
      final c = _eventContainer(datasource: ds, myParticipantId: 100);
      final notifier = c.read(gameEventProvider.notifier);
      await notifier.connectAndSubscribe(1, team: 'police');

      ds.emitArrest(policeId: 999, robberId: 7); // 다른 경찰의 체포
      await Future<void>.delayed(Duration.zero);

      final s = c.read(gameEventProvider);
      expect(s.myArrestedRobberIds, isEmpty);
      expect(s.myArrestSeq, 0);
    });

    test('duplicate_arrest_event_does_not_double_count', () async {
      final ds = _EventInjectableDatasource();
      final c = _eventContainer(datasource: ds, myParticipantId: 100);
      final notifier = c.read(gameEventProvider.notifier);
      await notifier.connectAndSubscribe(1, team: 'police');

      ds.emitArrest(policeId: 100, robberId: 7);
      await Future<void>.delayed(Duration.zero);
      ds.emitArrest(policeId: 100, robberId: 7); // 같은 도둑 중복 수신
      await Future<void>.delayed(Duration.zero);

      final s = c.read(gameEventProvider);
      expect(s.myArrestedRobberIds, {7});
      expect(s.myArrestSeq, 1); // 중복은 카운트/신호 미증가
    });

    test('restore_then_arrest_preserves_persisted_ids', () async {
      // 입장 시 복원({7}) 후 신규 체포(8) → {7,8} 유지 & 영속화
      SharedPreferences.setMockInitialValues({
        'event_game_arrest': '{"gameId":1,"arrestedRobberIds":[7]}',
      });
      final ds = _EventInjectableDatasource();
      final c = _eventContainer(datasource: ds, myParticipantId: 100);
      final notifier = c.read(gameEventProvider.notifier);
      await notifier.connectAndSubscribe(1, team: 'police');

      await notifier.loadMyArrests(1); // 입장 복원
      ds.emitArrest(policeId: 100, robberId: 8); // 신규 체포
      // 영속화는 fire-and-forget — load 전에 settle 시간을 준다.
      await Future<void>.delayed(const Duration(milliseconds: 20));

      final s = c.read(gameEventProvider);
      expect(s.myArrestedRobberIds, {7, 8});
      expect(await c.read(eventArrestStorageProvider).load(1), {7, 8});
    });

    test('loadMyArrests_restores_persisted_set_for_same_game', () async {
      SharedPreferences.setMockInitialValues({
        'event_game_arrest': '{"gameId":1,"arrestedRobberIds":[7,8]}',
      });
      final c = _container(api: _FakeGameSystemApi());
      final notifier = c.read(gameEventProvider.notifier);

      await notifier.loadMyArrests(1);

      expect(c.read(gameEventProvider).myArrestedRobberIds, {7, 8});
    });

    test('arrest_event_still_counts_when_persistence_throws', () async {
      final ds = _EventInjectableDatasource();
      final c = _eventContainer(
        datasource: ds,
        myParticipantId: 100,
        storage: _ThrowingArrestStorage(),
      );
      final notifier = c.read(gameEventProvider.notifier);
      await notifier.connectAndSubscribe(1, team: 'police');

      ds.emitArrest(policeId: 100, robberId: 7, robberNickname: '운영진A');
      await Future<void>.delayed(Duration.zero);

      final s = c.read(gameEventProvider);
      // 영속화 실패해도 인메모리 집계·신호는 유지된다.
      expect(s.myArrestedRobberIds, contains(7));
      expect(s.myArrestSeq, 1);
    });
  });

  group('GameEventNotifier start banners (일반 게임은 역할 배너·출동 카운팅이 대신 알림)', () {
    // START 처리가 백그라운드 인프라를 켜며 WidgetsBinding을 쓴다.
    TestWidgetsFlutterBinding.ensureInitialized();
    setUp(() => SharedPreferences.setMockInitialValues({}));

    Future<ProviderContainer> connected(
      _EventInjectableDatasource ds, {
      required bool isEventGame,
    }) async {
      final c = _eventContainer(
        datasource: ds,
        myParticipantId: 100,
        isEventGame: isEventGame,
      );
      await c
          .read(gameEventProvider.notifier)
          .connectAndSubscribe(1, team: 'police');
      return c;
    }

    test('police_dispatch_leaves_top_banner_empty_when_normal_game', () async {
      final ds = _EventInjectableDatasource();
      final c = await connected(ds, isEventGame: false);
      ds.emitPoliceMoveStart();
      await Future<void>.delayed(Duration.zero);
      final s = c.read(gameEventProvider);
      expect(s.isPoliceMoving, isTrue);
      expect(s.policeMoveStartTime, isNotNull);
      expect(s.bannerMessage, isNull);
    });

    test('police_dispatch_shows_top_banner_when_event_game', () async {
      final ds = _EventInjectableDatasource();
      final c = await connected(ds, isEventGame: true);
      ds.emitPoliceMoveStart();
      await Future<void>.delayed(Duration.zero);
      expect(c.read(gameEventProvider).bannerMessage, isNotNull);
    });

    test('game_start_event_leaves_top_banner_empty_when_normal_game', () async {
      final ds = _EventInjectableDatasource();
      final c = await connected(ds, isEventGame: false);
      ds.emitStart();
      await Future<void>.delayed(Duration.zero);
      final s = c.read(gameEventProvider);
      expect(s.gameStartTime, isNotNull);
      expect(s.bannerMessage, isNull);
    });
  });

  group('강제 체포 ARREST (#668, police: null)', () {
    setUp(() => SharedPreferences.setMockInitialValues({}));

    Future<ProviderContainer> connected(_EventInjectableDatasource ds) async {
      final c = ProviderContainer(
        overrides: [
          gameEventStompDatasourceProvider.overrideWithValue(ds),
          gameSystemApiProvider.overrideWithValue(_FakeGameSystemApi()),
          tokenProviderProvider.overrideWithValue(_FakeTokenProvider()),
        ],
      );
      c.listen(gameEventProvider, (_, _) {}, fireImmediately: true);
      addTearDown(c.dispose);
      await c
          .read(gameEventProvider.notifier)
          .connectAndSubscribe(1, team: 'police');
      return c;
    }

    test(
      'robber_caught_for_staying_outside_shows_forced_banner_without_police',
      () async {
        final ds = _EventInjectableDatasource();
        final c = await connected(ds);

        ds.emitArrest(policeId: null, robberId: 7, robberNickname: '번개도둑');
        await Future<void>.delayed(Duration.zero);

        final s = c.read(gameEventProvider);
        // 테스트 기본 언어는 기기 설정을 따르므로 현재 언어의 전용 문구와 비교한다
        final l10n = lookupAppLocalizations(c.read(appLocaleProvider).locale);
        expect(s.lastArrestForced, isTrue);
        expect(s.bannerMessage, l10n.gameEventForcedArrestNotice('번개도둑'));
        expect(s.arrestedParticipantIds, contains(7));
      },
    );

    test('forced_arrest_still_counts_for_system_chat', () async {
      final ds = _EventInjectableDatasource();
      final c = await connected(ds);
      final before = c.read(gameEventProvider).arrestEventCount;

      ds.emitArrest(policeId: null, robberId: 7, robberNickname: '번개도둑');
      await Future<void>.delayed(Duration.zero);

      expect(c.read(gameEventProvider).arrestEventCount, before + 1);
    });

    test('police_arrest_keeps_police_wording', () async {
      final ds = _EventInjectableDatasource();
      final c = await connected(ds);

      ds.emitArrest(policeId: 2, robberId: 7, robberNickname: '번개도둑');
      await Future<void>.delayed(Duration.zero);

      final s = c.read(gameEventProvider);
      expect(s.lastArrestForced, isFalse);
      expect(s.bannerMessage, contains('경찰'));
    });
  });

  group('강제 체포 호출 (#668)', () {
    DioException rejected(String code) => DioException(
      requestOptions: RequestOptions(path: '/api/games/1/system/force-arrest'),
      response: Response(
        requestOptions: RequestOptions(
          path: '/api/games/1/system/force-arrest',
        ),
        statusCode: 400,
        data: {
          'title': 'error',
          'status': 400,
          'detail': 'msg',
          'instance': '/api/games/1/system/force-arrest',
          'errorCode': code,
        },
      ),
      type: DioExceptionType.badResponse,
    );

    test('force_arrest_succeeds_for_robber_outside_too_long', () async {
      final api = _FakeGameSystemApi();
      final c = _container(api: api);
      expect(
        await c.read(gameEventProvider.notifier).forceArrest(1),
        ForceArrestResult.success,
      );
      expect(api.forceArrestCount, 1);
    });

    test('already_jailed_rejection_is_terminal', () async {
      final api = _FakeGameSystemApi()
        ..forceArrestError = rejected('ALREADY_ARRESTED');
      final c = _container(api: api);
      expect(
        await c.read(gameEventProvider.notifier).forceArrest(1),
        ForceArrestResult.terminal,
      );
    });

    test('game_already_over_is_terminal', () async {
      final api = _FakeGameSystemApi()
        ..forceArrestError = rejected('GAME_NOT_IN_PROGRESS');
      final c = _container(api: api);
      expect(
        await c.read(gameEventProvider.notifier).forceArrest(1),
        ForceArrestResult.terminal,
      );
    });

    test('network_failure_is_retried', () async {
      final api = _FakeGameSystemApi()
        ..forceArrestError = DioException(
          requestOptions: RequestOptions(path: '/x'),
          type: DioExceptionType.connectionError,
        );
      final c = _container(api: api);
      expect(
        await c.read(gameEventProvider.notifier).forceArrest(1),
        ForceArrestResult.retry,
      );
    });
  });

  group('좀비 모드 위치 공개와 시야', () {
    TestWidgetsFlutterBinding.ensureInitialized();
    setUp(() => SharedPreferences.setMockInitialValues({}));

    Future<(ProviderContainer, _EventInjectableDatasource)> connected() async {
      final ds = _EventInjectableDatasource();
      final c = _eventContainer(
        datasource: ds,
        myParticipantId: 100,
        isEventGame: false,
      );
      await c
          .read(gameEventProvider.notifier)
          .connectAndSubscribe(1, team: 'police');
      return (c, ds);
    }

    Map<String, dynamic> at(int id, String? team, double lat) => {
      'participantId': id,
      'team': ?team,
      'latitude': lat,
      'longitude': 127.07,
    };

    Future<void> tick() => Future<void>.delayed(Duration.zero);

    // 구역 반경 500m, 생존자 8명 중 2명 감염 → 서버가 양쪽 300m를 보낸다
    test('reveal_stores_each_side_and_both_radii_when_zombie_room_reveals_locations', () async {
      final (c, ds) = await connected();
      ds.emitReveal(
        locations: [at(11, 'POLICE', 37.55), at(22, 'ROBBER', 37.551)],
        chaser: 300,
        runner: 300,
      );
      await tick();
      final s = c.read(gameEventProvider);
      expect(s.revealedTeams, {11: 'POLICE', 22: 'ROBBER'});
      expect(
        (s.chaserVisionRadiusMeters, s.runnerVisionRadiusMeters),
        (300, 300),
      );
    });

    // 절반(4명)이 감염되면 생존자 시야가 구역 전체(null)로 풀린다
    test(
      'survivor_radius_becomes_unlimited_when_next_reveal_sends_null_after_300',
      () async {
        final (c, ds) = await connected();
        final locs = [at(11, 'POLICE', 37.55), at(22, 'ROBBER', 37.551)];
        ds.emitReveal(locations: locs, chaser: 300, runner: 300);
        await tick();
        ds.emitReveal(locations: locs, chaser: 100, runner: null);
        await tick();
        final s = c.read(gameEventProvider);
        expect(
          (s.chaserVisionRadiusMeters, s.runnerVisionRadiusMeters),
          (100, null),
        );
      },
    );

    test(
      'reveal_has_no_radii_and_all_runner_sides_when_room_is_cops_and_robbers',
      () async {
        final (c, ds) = await connected();
        ds.emitReveal(locations: [at(22, null, 37.55)]);
        await tick();
        final s = c.read(gameEventProvider);
        expect(s.revealedTeams, {22: 'ROBBER'});
        expect(
          (s.chaserVisionRadiusMeters, s.runnerVisionRadiusMeters),
          (null, null),
        );
      },
    );

    late _FakeGameSystemApi lastApi;

    Future<ProviderContainer> connectAs({
      GameMode mode = GameMode.zombie,
      GameStateModel state = const GameStateModel(
        runnerVisionRadiusInMeters: 100,
      ),
      Future<void> Function(_EventInjectableDatasource ds)? beforeConnected,
      required Duration startedAgo,
      required int policeWaitMinutes,
      int locationRevealIntervalMinutes = 5,
    }) async {
      final ds = _EventInjectableDatasource();
      final api = _FakeGameSystemApi()..gameState = state;
      lastApi = api;
      final c = ProviderContainer(
        overrides: [
          gameEventStompDatasourceProvider.overrideWithValue(ds),
          gameSystemApiProvider.overrideWithValue(api),
          tokenProviderProvider.overrideWithValue(_FakeTokenProvider()),
        ],
      );
      c.listen(gameEventProvider, (_, _) {}, fireImmediately: true);
      addTearDown(c.dispose);
      final info = c.read(gameParticipantProvider.notifier);
      info.setGameInfo(
        gameId: 1,
        nickname: '민수',
        participantId: 100,
        gameMode: mode,
      );
      info.initFromLobby(
        participantId: 100,
        policeWaitMinutes: policeWaitMinutes,
        locationRevealIntervalMinutes: locationRevealIntervalMinutes,
      );
      info.setGameStartTime(
        DateTime.now().subtract(startedAgo).toUtc().toIso8601String(),
      );
      await c
          .read(gameEventProvider.notifier)
          .connectAndSubscribe(1, team: 'police');
      await beforeConnected?.call(ds);
      ds.emitConnected();
      await tick();
      await tick();
      return c;
    }

    // 좀비 방이 막 시작됐다. 좀비는 3분 대기 중이고 아직 공개가 한 번도 없다.
    // 서버 /state: 위치 목록은 비어 있고 생존자 시야는 구역 반경의 20%인 100m.
    test('survivor_sight_is_100m_when_zombie_game_connects_before_the_first_reveal', () async {
      final c = await connectAs(
        startedAgo: const Duration(seconds: 10),
        policeWaitMinutes: 3,
      );
      final s = c.read(gameEventProvider);
      expect(
        (s.chaserVisionRadiusMeters, s.runnerVisionRadiusMeters),
        (null, 100),
      );
      expect(s.robberLocations, isEmpty);
    });

    // 구역 500m, 생존자 8명 — 첫 감염 전 생존자 시야 100m. 한 명이 감염되면 서버 계산이
    // 좀비 400m·생존자 200m로 바뀐다. 다음 위치 공개(수 분 뒤)까지 기다리지 않고 바로 반영돼야 한다
    test('both_sights_follow_server_right_after_infection_without_waiting_for_next_reveal', () async {
      final c = await connectAs(
        startedAgo: const Duration(minutes: 5),
        policeWaitMinutes: 3,
        beforeConnected: (ds) async {},
      );
      final ds = c.read(
        gameEventStompDatasourceProvider,
      ) as _EventInjectableDatasource;
      lastApi.gameState = const GameStateModel(
        chaserVisionRadiusInMeters: 400,
        runnerVisionRadiusInMeters: 200,
      );
      ds.emitArrest(policeId: 11, robberId: 22, robberNickname: '하늘');
      await tick();
      await tick();
      final s = c.read(gameEventProvider);
      expect(
        (s.chaserVisionRadiusMeters, s.runnerVisionRadiusMeters),
        (400, 200),
      );
    });

    // 방장이 위치 공유 간격을 0(공유 안 함)으로 둔 방 — 공개 이벤트가 오지 않아도 시야는 있어야 한다
    test(
      'survivor_sight_is_known_when_zombie_room_never_shares_locations',
      () async {
        final c = await connectAs(
          startedAgo: const Duration(minutes: 10),
          policeWaitMinutes: 3,
          locationRevealIntervalMinutes: 0,
        );
        expect(c.read(gameEventProvider).runnerVisionRadiusMeters, 100);
      },
    );

    // 경찰과 도둑 방: 내 경찰 출발 대기(3분) 중에 소켓이 붙는다 — 기존대로 조회 자체를 안 한다
    test('recovery_does_not_ask_server_when_cops_and_robbers_police_is_still_waiting', () async {
      final c = await connectAs(
        mode: GameMode.copsAndRobbers,
        startedAgo: const Duration(seconds: 10),
        policeWaitMinutes: 3,
      );
      final s = c.read(gameEventProvider);
      expect(lastApi.gameStateCalls, 0);
      expect(s.runnerVisionRadiusMeters, isNull);
      expect(s.robberLocations, isEmpty);
    });

    // 경찰과 도둑 방: 이미 지도에 찍힌 도둑이 재연결 때 빈 목록 응답으로 지워지면 안 된다
    test('shown_robber_stays_when_cops_and_robbers_server_returns_empty_list_on_reconnect', () async {
      final c = await connectAs(
        mode: GameMode.copsAndRobbers,
        state: const GameStateModel(),
        startedAgo: const Duration(minutes: 10),
        policeWaitMinutes: 3,
        beforeConnected: (ds) async {
          ds.emitReveal(locations: [at(22, null, 37.55)]);
          await tick();
        },
      );
      expect(lastApi.gameStateCalls, 1);
      expect(c.read(gameEventProvider).robberLocations.keys, [22]);
    });

    // 술래잡기 방: 서버가 반경을 줘도(원래는 항상 null) 이 모드는 시야 반경을 상태에 넣지 않는다
    test(
      'sight_radius_stays_null_when_hide_and_seek_room_reconnects',
      () async {
        final c = await connectAs(
          mode: GameMode.hideAndSeek,
          startedAgo: const Duration(minutes: 10),
          policeWaitMinutes: 3,
        );
        final s = c.read(gameEventProvider);
        expect(lastApi.gameStateCalls, 1);
        expect(
          (s.chaserVisionRadiusMeters, s.runnerVisionRadiusMeters),
          (null, null),
        );
      },
    );
  });

  group('좀비 모드 감염', () {
    // GAME_OVER 처리가 백그라운드 인프라를 끄며 WidgetsBinding을 쓴다.
    TestWidgetsFlutterBinding.ensureInitialized();
    setUp(() => SharedPreferences.setMockInitialValues({}));

    late _StompBoundaryDatasource datasource;
    late ProviderContainer container;
    late GameEventNotifier notifier;

    /// 10명 방(시작 좀비 2명)에 [team]으로 들어와 STOMP 연결까지 마친다.
    Future<void> enter({
      required int myParticipantId,
      required String team,
      GameMode mode = GameMode.zombie,
      bool connected = true,
    }) async {
      datasource = _StompBoundaryDatasource();
      container = ProviderContainer(
        overrides: [
          gameEventStompDatasourceProvider.overrideWithValue(datasource),
          gameSystemApiProvider.overrideWithValue(_FakeGameSystemApi()),
          tokenProviderProvider.overrideWithValue(_FakeTokenProvider()),
        ],
      );
      container.listen(gameEventProvider, (_, _) {}, fireImmediately: true);
      addTearDown(container.dispose);
      // 배너 문구를 한국어로 고정한다(기본값은 기기 언어를 따른다)
      await container
          .read(appLocaleProvider.notifier)
          .setLocale(const Locale('ko'));
      container.read(gameParticipantProvider.notifier)
        ..setGameInfo(
          gameId: 1,
          nickname: '지우',
          team: team,
          participantId: myParticipantId,
          gameMode: mode,
        )
        ..setGameStartTime(DateTime.now().toUtc().toIso8601String());
      notifier = container.read(gameEventProvider.notifier)
        ..setLocalParticipantId(myParticipantId);
      await notifier.connectAndSubscribe(1, team: team.toLowerCase());
      if (connected) datasource.simulateConnected();
    }

    Future<void> startAsSurvivor({required int myParticipantId}) =>
        enter(myParticipantId: myParticipantId, team: GameTeam.robber);

    Future<void> emit(Map<String, dynamic> event) async {
      datasource.deliverSystem(event);
      await Future<void>.delayed(Duration.zero); // broadcast 전달 대기
    }

    Map<String, dynamic> arrestEvent(Map<String, dynamic> data) => {
      'type': 'ARREST',
      'data': data,
    };

    Map<String, dynamic> gameOverEvent({
      required String winnerTeam,
      required String reason,
    }) => {
      'type': 'GAME_OVER',
      'data': {'winnerTeam': winnerTeam, 'reason': reason},
    };

    Map<String, dynamic> revealEvent({
      required List<Map<String, dynamic>> locations,
    }) => {
      'type': 'LOCATION_REVEAL',
      'timestamp': DateTime.now().toUtc().toIso8601String(),
      'data': {'locations': locations},
    };

    // 10명 방, 좀비 민수(11)가 생존자 지우(22)를 잡았다. 남은 생존자 7명.
    Map<String, dynamic> infection({int? chaserId = 11, int runnerId = 22}) => {
      if (chaserId != null)
        'police': {
          'participantId': chaserId,
          'nickname': '민수',
          'status': 'ALIVE',
        },
      'robber': {
        'participantId': runnerId,
        'nickname': '지우',
        'status': 'ALIVE',
      },
      'remainingThieves': 7,
    };

    test(
      'arrest_announces_infection_without_jailing_when_room_is_zombie_mode',
      () async {
        await enter(myParticipantId: 33, team: GameTeam.robber);
        await emit(arrestEvent(infection()));
        final s = container.read(gameEventProvider);
        expect(s.arrestedParticipantIds, isEmpty);
        expect(s.remainingThieves, 7);
        expect(s.arrestEventCount, 1);
        expect(s.bannerMessage, '[민수]님이 [지우]님을 감염시켰어요!');
      },
    );

    test(
      'i_become_zombie_and_listen_on_zombie_ping_channel_when_i_am_infected',
      () async {
        await startAsSurvivor(myParticipantId: 22);
        await emit(arrestEvent(infection(runnerId: 22)));
        expect(container.read(gameParticipantProvider)!.team, GameTeam.police);
        expect(container.read(roleThemeProvider), isTrue);
        expect(datasource.pingTeam, 'police');
      },
    );

    // 마지막 생존자인 내가 감염되면 바로 뒤에 GAME_OVER가 온다. 시스템 채널을 끊었다 다시 걸면 그것을 놓친다.
    test('system_channel_stays_subscribed_and_game_over_arrives_when_i_am_the_last_one_infected', () async {
      await startAsSurvivor(myParticipantId: 22);
      final before = datasource.systemSubscribeCount; // 처음 연결 때의 1번
      await emit(arrestEvent(infection(runnerId: 22)));
      await emit(gameOverEvent(winnerTeam: 'POLICE', reason: 'ALL_ARRESTED'));
      expect(datasource.systemSubscribeCount, before); // 다시 구독하지 않았다
      expect(datasource.pingTeam, 'police'); // 핑만 좀비 쪽으로 바뀌었다
      expect(container.read(gameEventProvider).isGameOver, isTrue);
    });

    test('my_team_stays_survivor_when_someone_else_is_infected', () async {
      await startAsSurvivor(myParticipantId: 33);
      await emit(arrestEvent(infection(runnerId: 22)));
      expect(container.read(gameParticipantProvider)!.team, GameTeam.robber);
      expect(datasource.pingTeam, 'robber');
    });

    test('infected_player_moves_to_zombie_side_on_map_when_last_reveal_showed_them_as_survivor', () async {
      await enter(myParticipantId: 11, team: GameTeam.police);
      await emit(
        revealEvent(
          locations: [
            {
              'participantId': 22,
              'team': 'ROBBER',
              'latitude': 37.55,
              'longitude': 127.07,
            },
          ],
        ),
      );
      await emit(arrestEvent(infection()));
      expect(container.read(gameEventProvider).revealedTeams[22], 'POLICE');
    });

    test(
      'banner_names_only_the_infected_when_survivor_stayed_outside_the_zone',
      () async {
        await enter(myParticipantId: 33, team: GameTeam.robber);
        await emit(
          arrestEvent(infection(chaserId: null)),
        ); // 강제 체포는 chaser가 null
        expect(
          container.read(gameEventProvider).bannerMessage,
          '[지우]님이 구역 밖에 오래 있어서 감염됐어요!',
        );
      },
    );

    test(
      'scanned_survivor_is_not_jailed_optimistically_when_room_is_zombie_mode',
      () async {
        await enter(myParticipantId: 11, team: GameTeam.police);
        await notifier.arrestRobber(1, 22);
        expect(
          container.read(gameEventProvider).arrestedParticipantIds,
          isEmpty,
        );
      },
    );

    // 쫓는 쪽 인원 — 혼자면 무전을 쓸 상대가 없다 (#741)
    test('chaser_count_is_unknown_before_the_first_roster_arrives', () async {
      await enter(myParticipantId: 11, team: GameTeam.police);
      expect(container.read(gameEventProvider).policeCount, isNull);
    });

    // 4명 방, 시작 좀비는 민수(11) 혼자다. 첫 생존자 지우(22)를 잡으면 좀비가 둘이 된다.
    test(
      'chaser_count_becomes_two_when_lone_zombie_infects_the_first_survivor',
      () async {
        await enter(myParticipantId: 11, team: GameTeam.police);
        notifier.syncFromParticipants(
          arrestedIds: {},
          remainingThieves: 3,
          robberIds: {22, 33, 44},
          policeIds: {11},
        );
        expect(container.read(gameEventProvider).policeCount, 1);

        await emit(arrestEvent(infection()));

        expect(container.read(gameEventProvider).policeCount, 2);
      },
    );

    // 재접속 명단을 받는 사이 민수(11)가 지우(22)를 감염시켰다 — 응답은 감염 전 명단이라 11만 실려 온다.
    // 감염은 되돌아가지 않으니 이미 센 좀비를 응답 때문에 빼면 안 된다.
    test('chaser_count_stays_two_when_roster_fetched_before_infection_arrives_after_it', () async {
      await enter(myParticipantId: 11, team: GameTeam.police);
      notifier.syncFromParticipants(
        arrestedIds: {},
        remainingThieves: 3,
        robberIds: {22, 33, 44},
        policeIds: {11},
      );
      await emit(arrestEvent(infection()));

      notifier.syncFromParticipants(
        arrestedIds: {},
        remainingThieves: 3,
        robberIds: {22, 33, 44},
        policeIds: {11},
      );

      expect(container.read(gameEventProvider).policeCount, 2);
    });

    // 경찰 둘이던 판에서 동료 경찰(12)이 게임을 나갔다 — 남은 경찰은 혼자다.
    // 나간 사람이 다음 명단에 그대로 실려 와도 다시 세지 않는다.
    test('police_count_drops_to_one_when_the_other_officer_leaves', () async {
      await enter(
        myParticipantId: 11,
        team: GameTeam.police,
        mode: GameMode.copsAndRobbers,
      );
      void roster() => notifier.syncFromParticipants(
        arrestedIds: {},
        remainingThieves: 3,
        robberIds: {22, 33, 44},
        policeIds: {11, 12},
      );
      roster();
      expect(container.read(gameEventProvider).policeCount, 2);

      await emit({
        'type': 'PLAYER_LEFT',
        'data': {'participantId': 12, 'nickname': '서연', 'team': 'POLICE'},
      });
      expect(container.read(gameEventProvider).policeCount, 1);

      roster();
      expect(container.read(gameEventProvider).policeCount, 1);
    });

    test(
      'i_become_zombie_when_reconnect_roster_lists_me_among_chasers',
      () async {
        await startAsSurvivor(myParticipantId: 22);
        notifier.adoptTeam(GameTeam.police);
        expect(container.read(gameParticipantProvider)!.team, GameTeam.police);
        expect(datasource.pingTeam, 'police');
      },
    );

    // 방금 감염됐는데, 감염 전에 떠난 /participants 응답이 늦게 도착해 나를 생존자로 적어 왔다
    test(
      'my_team_stays_zombie_when_stale_roster_lists_me_as_survivor',
      () async {
        await startAsSurvivor(myParticipantId: 22);
        await emit(arrestEvent(infection(runnerId: 22)));
        notifier.adoptTeam(GameTeam.robber);
        expect(container.read(gameParticipantProvider)!.team, GameTeam.police);
        expect(datasource.pingTeam, 'police');
      },
    );

    // 연결이 서기 전에 재연결 명단이 나를 좀비로 적어 왔다 — 연결되면 처음부터 좀비 핑을 듣는다
    test('first_connection_listens_on_zombie_ping_when_team_was_adopted_before_connecting', () async {
      await enter(myParticipantId: 22, team: GameTeam.robber, connected: false);
      notifier.adoptTeam(GameTeam.police);
      expect(datasource.systemSubscribeCount, 0); // 연결 전에는 아무것도 구독하지 않는다
      datasource.simulateConnected();
      expect(datasource.pingTeam, 'police');
      expect(datasource.systemSubscribeCount, 1);
    });

    // 회귀: 기존 두 모드에서 내가 잡히면 수감되고, 팀·핑 채널은 그대로다
    for (final mode in [GameMode.copsAndRobbers, GameMode.hideAndSeek]) {
      test(
        'caught_robber_is_jailed_and_keeps_team_when_room_is_${mode.name}',
        () async {
          await enter(myParticipantId: 22, team: GameTeam.robber, mode: mode);
          await emit(arrestEvent(infection(runnerId: 22)));
          final s = container.read(gameEventProvider);
          expect(s.arrestedParticipantIds, {22});
          expect(s.arrestEventCount, 1);
          expect(
            container.read(gameParticipantProvider)!.team,
            GameTeam.robber,
          );
          expect(datasource.pingTeam, 'robber');
        },
      );
    }
  });

  group('forceReconnect', () {
    late _CountingDatasource datasource;
    late _FakeTokenProvider tokens;
    late ProviderContainer c;

    setUp(() async {
      dotenv.loadFromString(envString: 'API_BASE_URL=http://localhost:8080');
      // 재시도 한도 초과 문구가 저장된 언어를 읽는다
      SharedPreferences.setMockInitialValues({});
      datasource = _CountingDatasource();
      tokens = _FakeTokenProvider();
      c = ProviderContainer(
        overrides: [
          gameEventStompDatasourceProvider.overrideWithValue(datasource),
          gameSystemApiProvider.overrideWithValue(_FakeGameSystemApi()),
          tokenProviderProvider.overrideWithValue(tokens),
        ],
      );
      c.listen(gameEventProvider, (_, _) {}, fireImmediately: true);
      addTearDown(c.dispose);
      await c
          .read(gameEventProvider.notifier)
          .connectAndSubscribe(1, team: 'robber');
    });

    test(
      'forceReconnect_opens_new_connection_when_socket_reports_connected',
      () async {
        datasource.socketState = StompConnectionState.connected;

        await c.read(gameEventProvider.notifier).forceReconnect();

        expect(datasource.connectCount, 2);
        // 끊길 소켓에 구독을 다시 걸지 않는다 — 새 연결의 onConnect가 구독한다
        expect(datasource.subscribeCount, 1);
      },
    );

    test(
      'forceReconnect_opens_new_connection_when_socket_is_still_connecting',
      () async {
        datasource.socketState = StompConnectionState.connecting;

        await c.read(gameEventProvider.notifier).forceReconnect();

        expect(datasource.connectCount, 2);
      },
    );

    test('forceReconnect_does_nothing_when_disconnected_on_purpose', () async {
      final notifier = c.read(gameEventProvider.notifier)..disconnect();

      await notifier.forceReconnect();

      expect(datasource.connectCount, 1);
    });

    test(
      'forceReconnect_connects_once_when_a_reconnect_is_waiting_for_token',
      () async {
        final notifier = c.read(gameEventProvider.notifier);
        tokens.gate = Completer<void>();
        final manual = notifier.manualReconnect();
        final forced = notifier.forceReconnect();

        tokens.gate!.complete();
        await Future.wait([manual, forced]);

        expect(datasource.connectCount, 2);
      },
    );
  });

  group('automatic reconnect', () {
    const authExpired = StompErrorInfo(
      title: 'expired',
      status: 401,
      detail: '',
      instance: 'STOMP',
    );
    const serverError = StompErrorInfo(
      title: 'error',
      status: 500,
      detail: '',
      instance: 'STOMP',
    );

    /// 게임 소켓에 한 번 붙인 상태에서 가상 시간으로 돌린다.
    void run(
      void Function(
        FakeAsync async,
        _CountingDatasource socket,
        _FakeTokenProvider tokens,
        GameEventNotifier notifier,
        ProviderContainer c,
      )
      body,
    ) {
      dotenv.loadFromString(envString: 'API_BASE_URL=http://localhost:8080');
      SharedPreferences.setMockInitialValues({});
      fakeAsync((async) {
        final socket = _CountingDatasource();
        final tokens = _FakeTokenProvider();
        final c = ProviderContainer(
          overrides: [
            gameEventStompDatasourceProvider.overrideWithValue(socket),
            gameSystemApiProvider.overrideWithValue(_FakeGameSystemApi()),
            tokenProviderProvider.overrideWithValue(tokens),
          ],
        );
        c.listen(gameEventProvider, (_, _) {}, fireImmediately: true);
        final notifier = c.read(gameEventProvider.notifier);
        notifier.connectAndSubscribe(1, team: 'robber');
        async.flushMicrotasks();

        body(async, socket, tokens, notifier, c);
        c.dispose();
      });
    }

    /// 접속 한 번이 [outcome] 순서로 실패하고, 가장 긴 백오프(10초)가 지난다.
    void failAttempt(
      FakeAsync async,
      _CountingDatasource socket, {
      List<StompConnectionState> outcome = const [StompConnectionState.error],
      StompErrorInfo? stompError,
    }) {
      socket.emit(StompConnectionState.connecting);
      async.flushMicrotasks();
      socket.emit(outcome.first);
      if (stompError != null) socket.errors.add(stompError);
      async.flushMicrotasks();
      for (final state in outcome.skip(1)) {
        socket.emit(state);
        async.flushMicrotasks();
      }
      async.elapse(const Duration(seconds: 10));
    }

    test('forceReconnect_retries_after_backoff_when_the_new_connect_fails', () {
      run((async, socket, tokens, notifier, c) {
        socket.socketState = StompConnectionState.connected;
        notifier.forceReconnect();
        async.flushMicrotasks();
        expect(socket.connectCount, 2);

        failAttempt(async, socket);

        expect(socket.connectCount, 3);
      });
    });

    test('auto_reconnect_reconnects_once_when_auth_expires', () {
      run((async, socket, tokens, notifier, c) {
        tokens.refreshGate = Completer<void>();
        socket.emit(StompConnectionState.error);
        socket.errors.add(authExpired);
        async.flushMicrotasks();
        // 토큰 갱신이 백오프보다 오래 걸려도 옛 토큰으로 먼저 붙지 않는다
        async.elapse(const Duration(seconds: 5));
        expect(socket.connectCount, 1);

        tokens.refreshGate!.complete();
        async.elapse(const Duration(seconds: 30));

        expect(socket.connectCount, 2);
      });
    });

    for (final (name, outcome, stompError) in [
      ('every_connect_fails', [StompConnectionState.error], null),
      (
        'a_drop_reports_error_then_disconnected',
        [StompConnectionState.error, StompConnectionState.disconnected],
        null,
      ),
      (
        'the_server_rejects_every_connect',
        [StompConnectionState.error, StompConnectionState.disconnected],
        serverError,
      ),
    ]) {
      test('auto_reconnect_gives_up_after_5_retries_when_$name', () {
        run((async, socket, tokens, notifier, c) {
          for (var i = 0; i < 8; i++) {
            failAttempt(
              async,
              socket,
              outcome: outcome,
              stompError: stompError,
            );
          }

          // 처음 접속 1번 + 재시도 5번
          expect(socket.connectCount, 6);
        });
      });
    }

    test('forceReconnect_restores_auto_retries_when_they_were_used_up', () {
      run((async, socket, tokens, notifier, c) {
        for (var i = 0; i < 8; i++) {
          failAttempt(async, socket);
        }
        expect(
          c.read(gameEventProvider).connectionState,
          StompConnectionState.error,
        );

        notifier.forceReconnect();
        async.flushMicrotasks();
        expect(socket.connectCount, 7);

        failAttempt(async, socket);
        expect(socket.connectCount, 8);
      });
    });
  });

  group('현상수배 판 상태', () {
    // GAME_OVER 처리가 백그라운드 인프라를 끄며 WidgetsBinding을 쓴다.
    TestWidgetsFlutterBinding.ensureInitialized();
    setUp(() => SharedPreferences.setMockInitialValues({}));

    late _StompBoundaryDatasource socket;
    late _FakeGameSystemApi api;
    late ProviderContainer container;
    late GameEventNotifier notifier;

    GameEventState read() => container.read(gameEventProvider);

    /// 7판짜리 방에 보안관(100번)으로 들어와 STOMP 연결까지 마친다.
    Future<void> enter() async {
      socket = _StompBoundaryDatasource();
      api = _FakeGameSystemApi();
      container = ProviderContainer(
        overrides: [
          gameEventStompDatasourceProvider.overrideWithValue(socket),
          gameSystemApiProvider.overrideWithValue(api),
          tokenProviderProvider.overrideWithValue(_FakeTokenProvider()),
        ],
      );
      container.listen(gameEventProvider, (_, _) {}, fireImmediately: true);
      addTearDown(container.dispose);
      container
          .read(gameParticipantProvider.notifier)
          .setGameInfo(
            gameId: 1,
            nickname: '경찰',
            team: GameTeam.police,
            participantId: 100,
            gameMode: GameMode.wanted,
          );
      notifier = container.read(gameEventProvider.notifier)
        ..setLocalParticipantId(100);
      await notifier.connectAndSubscribe(1, team: 'police');
      socket.simulateConnected();
    }

    Future<void> emit(String type, Map<String, dynamic> data) async {
      socket.deliverSystem({'type': type, 'data': data});
      await Future<void>.delayed(Duration.zero); // broadcast 전달 대기
    }

    Future<void> startRound(int round) =>
        emit('WANTED_ROUND_START', _wantedData(round));

    // 보안관 100번이 수배범을 잡았다
    Future<void> caught(int wantedId, {int? roundNumber}) => emit('ARREST', {
      'police': {'participantId': 100, 'nickname': '경찰'},
      'robber': {'participantId': wantedId, 'nickname': '지우'},
      'remainingThieves': 0,
      'roundNumber': ?roundNumber,
    });

    // 1판에서 수배범이 잡히고 한 명이 나간 뒤 2판이 시작된다
    test(
      'round_values_are_cleared_when_bigger_round_number_arrives',
      () async {
        await enter();
        await startRound(1);
        await emit('PLAYER_LEFT', {'participantId': 44, 'nickname': '나간이'});
        notifier.syncFromParticipants(
          arrestedIds: {},
          remainingThieves: 1,
          robberIds: {31},
          policeIds: {100, 32},
        );
        await emit('LOCATION_REVEAL', {
          'locations': [
            {'participantId': 31, 'latitude': 37.55, 'longitude': 127.07},
          ],
        });
        await emit('POLICE_MOVE_START', {});
        await caught(31);
        final before = read();
        expect(before.arrestedParticipantIds, {31});

        await startRound(2);

        final s = read();
        expect(s.wantedRound?.roundNumber, 2);
        expect(
          s.gameStartTime,
          IsoTimestampParser.parse('2027-01-02T14:02:00'),
        );
        expect(s.arrestedParticipantIds, isEmpty);
        expect(s.arrestEventCount, 0);
        expect(s.lastArrestNickname, isNull);
        expect(s.remainingThieves, isNull);
        expect(s.robberParticipantIds, isNull);
        expect(s.policeParticipantIds, isNull);
        expect(s.robberLocations, isEmpty);
        expect(s.revealedTeams, isEmpty);
        expect(s.lastLocationRevealTime, isNull);
        expect(s.isPoliceMoving, isFalse);
        expect(s.bannerMessage, isNull);
        expect(s.leftParticipantIds, {44});
        expect(s.localArrestRevision, before.localArrestRevision + 1);
      },
    );

    // 재연결 뒤 같은 판·지난 판 정보가 다시 와도 지금 판의 검거 기록은 남는다
    test(
      'arrest_list_is_kept_when_same_or_older_round_arrives_again',
      () async {
        await enter();
        await startRound(2);
        await caught(31);

        await emit('WANTED_ROUND_START', _wantedData(2, wantedId: 99));
        await startRound(1);
        notifier.applyWantedRound(WantedRoundModel.fromJson(_wantedData(1)));

        expect(read().arrestedParticipantIds, {31});
        expect(read().wantedRound, WantedRoundModel.fromJson(_wantedData(2)));
      },
    );

    // 앱을 다시 켜 3판 중간에 들어왔다. 처음 채우는 것은 전환이 아니다
    test('first_round_keeps_existing_state_when_no_round_was_known', () async {
      await enter();
      await caught(31);

      await emit('WANTED_ROUND_START', {
        ..._wantedData(3),
        'gameStartedAt': '2027-01-02T14:00:00',
        'previous': {
          'roundNumber': 2,
          'winnerParticipantId': 12,
          'reason': 'CAUGHT',
        },
      });

      final s = read();
      expect(s.arrestedParticipantIds, {31});
      expect(s.arrestEventCount, 1);
      expect(s.wantedRound?.gameStartedAt, '2027-01-02T14:00:00');
      expect(
        s.wantedRound?.previous,
        const WantedPreviousRound(
          roundNumber: 2,
          winnerParticipantId: 12,
          reason: 'CAUGHT',
        ),
      );
      expect(s.gameStartTime, IsoTimestampParser.parse('2027-01-02T14:03:00'));
    });

    // 2판이 시작된 뒤 1판의 검거 알림이 늦게 왔다
    test(
      'late_event_is_ignored_when_it_carries_an_older_round_number',
      () async {
        await enter();
        await startRound(2);

        await caught(31, roundNumber: 1);
        expect(read().arrestedParticipantIds, isEmpty);
        expect(read().arrestEventCount, 0);

        await caught(32, roundNumber: 2);
        expect(read().arrestedParticipantIds, {32});
      },
    );

    // 판 정보가 깨져 오면 버리고, 다음 정상 알림은 그대로 받는다
    test(
      'round_event_is_skipped_when_required_fields_are_missing',
      () async {
        await enter();
        await emit('WANTED_ROUND_START', {'roundNumber': 1});
        expect(read().wantedRound, isNull);

        await startRound(1);
        expect(read().wantedRound?.roundNumber, 1);
      },
    );

    // 게임이 끝난 뒤 늦게 도착한 다음 판 알림이 결과를 지우면 안 된다
    test('round_change_is_ignored_when_game_is_over', () async {
      await enter();
      await startRound(1);
      await emit('GAME_OVER', {'winnerTeam': 'POLICE', 'reason': 'TIME_OVER'});

      await startRound(2);

      expect(read().isGameOver, isTrue);
      expect(read().wantedRound?.roundNumber, 1);
    });

    // 1판 검거 요청이 2판으로 넘어간 뒤 실패했다
    test(
      'late_arrest_failure_leaves_new_round_untouched_when_round_changed',
      () async {
        await enter();
        await startRound(1);
        final gate = api.arrestGate = Completer<void>();
        final request = notifier.arrestRobber(1, 31);
        await startRound(2);

        api.arrestError = Exception('boom');
        gate.complete();
        await request;

        expect(read().arrestedParticipantIds, isEmpty);
        expect(read().errorMessage, isNull);
        expect(read().isApiLoading, isFalse);
      },
    );

    // 1판 검거 요청의 실패 응답이 2판 검거 요청 중에 도착했다
    test(
      'late_arrest_failure_keeps_new_round_request_when_round_changed',
      () async {
        await enter();
        await startRound(1);
        final firstGate = api.arrestGate = Completer<void>();
        final first = notifier.arrestRobber(1, 31);
        await startRound(2);
        final secondGate = api.arrestGate = Completer<void>();
        final second = notifier.arrestRobber(1, 32);

        api.arrestError = Exception('boom');
        firstGate.complete();
        await first;

        expect(read().isApiLoading, isTrue);
        expect(read().arrestedParticipantIds, {32});
        expect(read().errorMessage, isNull);

        api.arrestError = null;
        secondGate.complete();
        await second;
      },
    );

    // 1판 검거 요청의 성공 응답이 2판 검거 요청 중에 도착했다
    test(
      'late_arrest_success_keeps_new_round_request_when_round_changed',
      () async {
        await enter();
        await startRound(1);
        final firstGate = api.arrestGate = Completer<void>();
        final first = notifier.arrestRobber(1, 31);
        await startRound(2);
        final secondGate = api.arrestGate = Completer<void>();
        final second = notifier.arrestRobber(1, 32);

        firstGate.complete();
        await first;
        final third = notifier.arrestRobber(1, 33); // 2판 요청이 살아 있으니 무시

        expect(read().isApiLoading, isTrue);
        expect(read().arrestedParticipantIds, {32});
        expect(api.arrestCount, 2);

        secondGate.complete();
        await Future.wait([second, third]);
      },
    );

    // 첫 판 정보가 검거 요청 중에 처음 채워졌다. 전환이 아니니 로딩은 풀려야 한다
    test(
      'arrest_loading_ends_when_first_round_is_filled_during_the_request',
      () async {
        await enter();
        final gate = api.arrestGate = Completer<void>();
        final request = notifier.arrestRobber(1, 31);
        await startRound(1);

        gate.complete();
        await request;

        expect(read().wantedRound?.roundNumber, 1);
        expect(read().isApiLoading, isFalse);
      },
    );

    // 1판의 탈옥 요청 응답이 2판에 도착했다
    test(
      'late_escape_response_leaves_new_round_untouched_when_round_changed',
      () async {
        await enter();
        await startRound(1);
        await caught(100);
        final gate = api.escapeGate = Completer<void>();
        final request = notifier.escape(1, 100);
        await startRound(2);

        gate.complete();

        expect(await request, EscapeRequestResult.stale);
        expect(read().escapedParticipantIds, isEmpty);
        expect(read().isEscapeInFlight, isFalse);
      },
    );

    test('first_arrest_of_next_round_is_counted_when_round_changed', () async {
      await enter();
      await startRound(1);
      await caught(31);
      await startRound(2);

      await caught(32);

      expect(read().arrestEventCount, 1);
      expect(read().arrestedParticipantIds, {32});
    });

    // 판이 바뀌면 지난 판 수배범(31)은 보안관이 되어 명단에서 옮겨 간다
    test('police_list_is_replaced_when_wanted_sync', () async {
      await enter();
      notifier.syncFromParticipants(
        arrestedIds: {},
        remainingThieves: 1,
        policeIds: {100, 32},
      );

      notifier.syncFromParticipants(
        arrestedIds: {},
        remainingThieves: 1,
        policeIds: {100, 31},
        replacePolice: true,
      );

      expect(read().policeParticipantIds, {100, 31});
    });
  });

  group('현상수배 재연결 위치 복구', () {
    late _EventInjectableDatasource socket;
    late _FakeGameSystemApi api;
    late ProviderContainer container;

    GameEventState read() => container.read(gameEventProvider);

    GameStateModel response({int? round}) => GameStateModel.fromJson({
      'robberLocations': [
        {
          'participantId': 31,
          'nickname': '지우',
          'latitude': 37.55,
          'longitude': 127.07,
        },
      ],
      if (round != null) 'wanted': _wantedData(round),
    });

    /// 게임 시작 10분 뒤의 보안관. 조회 응답은 [gate]가 열릴 때까지 늦는다.
    Future<Completer<void>> fetchInFlight({
      required GameStateModel state,
      int? knownRound,
      bool revealedBefore = false,
    }) async {
      socket = _EventInjectableDatasource();
      final gate = Completer<void>();
      api = _FakeGameSystemApi()
        ..gameState = state
        ..gameStateGate = gate;
      container = ProviderContainer(
        overrides: [
          gameEventStompDatasourceProvider.overrideWithValue(socket),
          gameSystemApiProvider.overrideWithValue(api),
          tokenProviderProvider.overrideWithValue(_FakeTokenProvider()),
        ],
      );
      container.listen(gameEventProvider, (_, _) {}, fireImmediately: true);
      addTearDown(container.dispose);
      container.read(gameParticipantProvider.notifier)
        ..setGameInfo(
          gameId: 1,
          nickname: '경찰',
          participantId: 100,
          gameMode: GameMode.wanted,
        )
        ..initFromLobby(
          participantId: 100,
          policeWaitMinutes: 1,
          locationRevealIntervalMinutes: 5,
        )
        ..setGameStartTime(
          DateTime.now()
              .subtract(const Duration(minutes: 10))
              .toUtc()
              .toIso8601String(),
        );
      final notifier = container.read(gameEventProvider.notifier);
      if (knownRound != null) {
        notifier.applyWantedRound(
          WantedRoundModel.fromJson(_wantedData(knownRound)),
        );
      }
      await notifier.connectAndSubscribe(1, team: 'police');
      if (revealedBefore) {
        socket.emitReveal(locations: [_revealedAt(22)]);
        await Future<void>.delayed(Duration.zero);
      }
      socket.emitConnected();
      await Future<void>.delayed(Duration.zero);
      expect(api.gameStateCalls, 1);
      return gate;
    }

    Future<void> arrive(Completer<void> gate) async {
      gate.complete();
      await Future<void>.delayed(Duration.zero);
    }

    void switchTo(int round) => container
        .read(gameEventProvider.notifier)
        .applyWantedRound(WantedRoundModel.fromJson(_wantedData(round)));

    test(
      'previous_round_locations_are_dropped_when_fetch_returns_after_switch',
      () async {
        final gate = await fetchInFlight(state: response(), knownRound: 1);
        switchTo(2);

        await arrive(gate);

        expect(read().wantedRound?.roundNumber, 2);
        expect(read().robberLocations, isEmpty);
      },
    );

    // 앱을 다시 켜면 위치 복구와 판 정보 조회가 동시에 돈다
    test(
      'recovered_locations_are_kept_when_first_round_is_filled_during_fetch',
      () async {
        final gate = await fetchInFlight(state: response());
        switchTo(3);

        await arrive(gate);

        expect(read().wantedRound?.roundNumber, 3);
        expect(read().robberLocations.keys, [31]);
      },
    );

    // 끊긴 사이 판이 넘어갔고 2·3판 시작 알림은 놓쳤다
    test(
      'round_advances_with_its_locations_when_state_response_has_newer_round',
      () async {
        final gate = await fetchInFlight(
          state: response(round: 3),
          knownRound: 1,
        );

        await arrive(gate);

        expect(read().wantedRound?.roundNumber, 3);
        expect(read().robberLocations.keys, [31]);
      },
    );

    // 재연결하면 화면의 상태 동기화와 위치 복구가 함께 돌고, 화면이 먼저 3판을 적용할 수 있다.
    // 끊기기 전에 1판의 위치 공개를 한 번 받았다
    test(
      'recovered_locations_are_kept_when_page_enters_the_response_round_first',
      () async {
        final gate = await fetchInFlight(
          state: response(round: 3),
          knownRound: 1,
          revealedBefore: true,
        );
        switchTo(3);

        await arrive(gate);

        expect(read().wantedRound?.roundNumber, 3);
        expect(read().robberLocations.keys, [31]);
      },
    );

    // 1판 검거 뒤 끊겨 2판 시작 알림을 놓쳤고, 조회 중에 위치 공개가 왔다
    test(
      'newer_round_is_applied_when_a_reveal_arrives_during_the_fetch',
      () async {
        final gate = await fetchInFlight(
          state: response(round: 2),
          knownRound: 1,
        );
        socket.emitArrest(policeId: 32, robberId: 31);
        socket.emitReveal(locations: [_revealedAt(22)]);
        await Future<void>.delayed(Duration.zero);
        expect(read().arrestedParticipantIds, {31});

        await arrive(gate);

        expect(read().wantedRound?.roundNumber, 2);
        expect(read().arrestedParticipantIds, isEmpty);
        expect(read().robberLocations.keys, [31]);
      },
    );

    test(
      'revealed_location_stays_when_same_round_response_arrives_after_it',
      () async {
        final gate = await fetchInFlight(
          state: response(round: 1),
          knownRound: 1,
        );
        socket.emitReveal(locations: [_revealedAt(22)]);
        await Future<void>.delayed(Duration.zero);

        await arrive(gate);

        expect(read().robberLocations.keys, [22]);
      },
    );

    test(
      'locations_are_dropped_when_state_response_has_older_round',
      () async {
        final gate = await fetchInFlight(state: response(round: 2));
        switchTo(3);

        await arrive(gate);

        expect(read().wantedRound?.roundNumber, 3);
        expect(read().robberLocations, isEmpty);
      },
    );
  });
}

/// STOMP 클라이언트 경계 fake — 목적지별 구독·해제를 기록하고,
/// 지금 살아 있는 구독에만 프레임을 전달한다(해제된 채널의 메시지는 사라진다).
class _RecordingStompClient implements StompClient {
  final _active = <String, (Object, StompFrameCallback)>{};
  final subscribed = <String>[];

  Iterable<String> get activeDestinations => _active.keys;

  @override
  StompUnsubscribe subscribe({
    required String destination,
    required StompFrameCallback callback,
    Map<String, String>? headers,
  }) {
    final token = Object();
    subscribed.add(destination);
    _active[destination] = (token, callback);
    return ({Map<String, String>? unsubscribeHeaders}) {
      if (identical(_active[destination]?.$1, token)) {
        _active.remove(destination);
      }
    };
  }

  void deliver(String destination, Map<String, dynamic> body) =>
      _active[destination]?.$2(
        StompFrame(command: 'MESSAGE', body: jsonEncode(body)),
      );

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

/// 실제 [GameEventStompDatasource]의 구독 로직을 그대로 쓰고 STOMP 클라이언트만 바꾼 fake.
class _StompBoundaryDatasource extends GameEventStompDatasource {
  final _client = _RecordingStompClient();
  bool _connected = false;

  @override
  StompClient? get stompClient => _client;

  @override
  StompConnectionState get currentState => _connected
      ? StompConnectionState.connected
      : StompConnectionState.disconnected;

  @override
  void connect(String wsUrl, String accessToken) {
    // no-op (실제 WS 연결 차단) — 연결 성공은 [simulateConnected]로 재현한다
  }

  void simulateConnected() {
    _connected = true;
    onConnected();
  }

  /// 지금 핑을 듣는 편(앱 키). 핑 구독이 하나가 아니면 그 목록을 그대로 돌려 단언이 깨지게 한다.
  String get pingTeam {
    final pings = _client.activeDestinations
        .where((d) => d.contains('/ping/'))
        .toList();
    if (pings.length != 1) return pings.toString();
    return switch (pings.single.split('/').last) {
      'chaser' => 'police',
      'runner' => 'robber',
      final other => other,
    };
  }

  int get systemSubscribeCount =>
      _client.subscribed.where((d) => d.endsWith('/system')).length;

  void deliverSystem(Map<String, dynamic> event) =>
      _client.deliver('/subscribe/game/1/system', event);
}

/// load/save 모두 throw — 영속화 실패가 체포 성공을 무효화하지 않는지 검증용.
class _ThrowingArrestStorage extends EventArrestStorage {
  @override
  Future<Set<int>> load(int gameId) async => throw Exception('io');
  @override
  Future<void> save(int gameId, Set<int> ids) async => throw Exception('io');
}
