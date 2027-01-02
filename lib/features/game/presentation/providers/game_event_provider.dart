import 'package:dio/dio.dart';

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/utils/iso_timestamp_parser.dart';
import '../../../../core/services/vibration_service.dart';
import '../../../../core/services/lifecycle/app_lifecycle_service.dart';
import '../../../../core/services/background/background_service_provider.dart';
import '../../../../core/services/fcm/firebase_messaging_service.dart';
import '../../../../core/constants/game_event_messages.dart';
import '../../../../core/constants/game_mode.dart';
import '../../../../core/constants/game_team.dart';
import '../../../../core/i18n/error_message_mapper.dart';
import '../../../../core/i18n/locale_provider.dart';
import '../../../../core/i18n/role_names.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/network/dio_exception_handler.dart';
import '../../domain/zone_warning_flow.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../auth/presentation/providers/token_provider.dart';
import '../../data/datasources/game_event_stomp_datasource.dart';
import '../../data/datasources/game_system_api_datasource.dart';
import '../../data/models/arrest_request_model.dart';
import '../../data/services/event_arrest_storage.dart';
import '../../data/models/game_area_model.dart';
import '../../data/models/game_event_model.dart';
import '../../data/models/wanted_result_model.dart';
import '../../data/models/wanted_round_model.dart';
import '../../../session/presentation/providers/game_participant_provider.dart';
import 'player_game_record_provider.dart';

export '../../data/datasources/game_event_stomp_datasource.dart'
    show StompConnectionState;

part 'game_event_provider.g.dart';

/// copyWith에서 "값을 전달하지 않음"과 "명시적 null"을 구분하기 위한 sentinel 객체
const _sentinel = Object();

enum EscapeRequestResult { success, failure, ignored, stale }

/// GameEventStompDatasource Provider (싱글톤)
@riverpod
GameEventStompDatasource gameEventStompDatasource(Ref ref) {
  final datasource = GameEventStompDatasource();
  ref.onDispose(() => datasource.dispose());
  return datasource;
}

/// GameSystemApi Provider
@riverpod
GameSystemApi gameSystemApi(Ref ref) {
  final dio = ref.watch(dioProvider);
  return GameSystemApi(dio);
}

/// 게임 이벤트 상태
class GameEventState {
  /// STOMP 연결 상태
  final StompConnectionState connectionState;

  /// 에러 메시지
  final String? errorMessage;

  /// 체포된 참가자 ID 집합 (ARREST 이벤트 누적)
  final Set<int> arrestedParticipantIds;

  /// 탈옥한 참가자 ID 집합 (ESCAPE 이벤트 누적)
  final Set<int> escapedParticipantIds;

  /// 중도 퇴장한 참가자 ID 집합 (PLAYER_LEFT 이벤트 누적, 참가자 목록 재조회 트리거)
  final Set<int> leftParticipantIds;

  /// 경찰 이동 시작 여부 (POLICE_MOVE_START 이후 true)
  final bool isPoliceMoving;

  /// 마지막 ARREST 기준 남은 도둑 수
  final int? remainingThieves;

  /// 마지막 참가자 동기화 기준 도둑 participantId 명단 (동기화 전 null).
  /// 잠금 화면이 추가 REST 없이 도주 중 수를 세는 기준 — 수감 여부는 위 집합들이 담는다.
  final Set<int>? robberParticipantIds;

  /// 마지막 참가자 동기화 기준 쫓는 쪽(경찰·좀비) participantId 명단 (동기화 전 null).
  /// 좀비 모드에서는 감염될 때마다 늘어난다.
  final Set<int>? policeParticipantIds;

  /// 지금 게임에 남아 있는 쫓는 쪽 인원 (명단을 받기 전 null) — 혼자면 무전이 필요 없다 (#741).
  /// 나간 사람이 명단에 남아 와도 세지 않도록 퇴장 집합을 뺀다.
  int? get policeCount =>
      policeParticipantIds?.difference(leftParticipantIds).length;

  /// 가장 최근 체포된 도둑 닉네임 (ARREST 이벤트 다이얼로그용)
  final String? lastArrestNickname;

  /// 가장 최근 체포한 경찰 닉네임 (ARREST 이벤트 공지용)
  final String? lastArrestPoliceNickname;

  /// 가장 최근 체포가 구역 밖 강제 체포였는지 (#668 — 서버가 `police: null`로 보낸다)
  final bool lastArrestForced;

  /// STOMP 확정 체포 이벤트 카운터 (시스템 채팅 dedup용, optimistic 미포함)
  final int arrestEventCount;

  /// STOMP 확정 탈옥 이벤트 카운터 (시스템 채팅 dedup용, optimistic 미포함)
  final int escapeEventCount;

  /// 가장 최근 탈옥한 도둑 닉네임 (ESCAPE 이벤트 다이얼로그용, 복수 탈옥 시 첫 번째)
  final String? lastEscapeNickname;

  /// 게임 종료 여부
  final bool isGameOver;

  /// 승리 팀 ("POLICE" | "ROBBER")
  final String? winnerTeam;

  /// 게임 종료 이유 ("TIME_OVER" | "ALL_ARRESTED" | "ROBBER_FORFEITED" | "POLICE_FORFEITED")
  final String? gameOverReason;

  /// 게임 결과 ID
  final int? gameResultId;

  /// 게임 시작 시각 (START 이벤트 수신 시 설정, AppBar 타이머용)
  final DateTime? gameStartTime;

  /// 경찰 이동 시작 시각 (POLICE_MOVE_START 이벤트 timestamp 기준)
  final DateTime? policeMoveStartTime;

  /// 마지막 도둑 위치 공개 시각 (LOCATION_REVEAL 이벤트 수신 시 설정)
  final DateTime? lastLocationRevealTime;

  /// 배너 메시지 (null이면 숨김, 5초 후 자동 해제)
  final String? bannerMessage;

  /// arrest/escape API 호출 중 여부
  final bool isApiLoading;

  /// 탈옥 API 호출 중 여부 (자동·수동 중복 요청 및 버튼 연타 방지)
  final bool isEscapeInFlight;

  /// 본인의 체포·탈옥 주기가 바뀔 때마다 증가한다.
  final int localArrestRevision;

  /// LOCATION_REVEAL 수신 시 갱신되는 도둑 위치 목록 (participantId → 위치)
  final Map<int, LatLngModel> robberLocations;

  /// 공개된 위치 주인의 팀 (participantId → 'POLICE' | 'ROBBER').
  /// 서버가 팀을 안 보내는 방(경찰과 도둑·술래잡기)은 모두 'ROBBER'.
  final Map<int, String> revealedTeams;

  /// 좀비 모드 쫓는 쪽(좀비) 시야 반경(m). null이면 구역 전체 또는 좀비 모드가 아님
  final int? chaserVisionRadiusMeters;

  /// 좀비 모드 쫓기는 쪽(생존자) 시야 반경(m). null이면 구역 전체 또는 좀비 모드가 아님
  final int? runnerVisionRadiusMeters;

  /// 경찰이 검거한 운영진(도둑) ID 집합 (이벤트 모드 전용, 로컬 영속).
  /// 전역 arrestedParticipantIds와 분리 — 재동기화/도둑 ALIVE에 영향 없음.
  final Set<int> myArrestedRobberIds;

  /// 이벤트 모드 — 내가 검거에 성공할 때마다 +1 (STOMP `ARREST` 수신 기준, 스펙 §3).
  /// game_page가 이 시퀀스 변화를 감지해 증거 공개 다이얼로그를 띄운다.
  final int myArrestSeq;

  /// 이벤트 모드 — 직전에 내가 검거한 운영진 닉네임 (증거 다이얼로그 표시용).
  final String? lastMyArrestNickname;

  /// 현상수배의 지금 판. 다른 모드와 판 정보를 받기 전에는 null
  final WantedRoundModel? wantedRound;

  /// 현상수배의 마지막 순위. `GAME_OVER`에 순위가 실려 왔을 때만 있다
  final WantedResultModel? wantedResult;

  /// 경찰이 현재 체포 가능한 상태인지 판단
  ///
  /// STOMP `POLICE_MOVE_START` 수신 여부, 게임 시작 시각 + 경찰 대기 시간 비교,
  /// 대기 시간 0분인 경우를 종합적으로 판단한다.
  bool canPoliceArrest({required GameParticipantInfo? participantInfo}) {
    if (isPoliceMoving) return true;
    final chaserWait = participantInfo?.chaserWait;
    if (chaserWait == Duration.zero) return true;

    final gameStartTimeStr = participantInfo?.gameStartTime;
    final effectiveStartTime =
        gameStartTime ?? IsoTimestampParser.parse(gameStartTimeStr);

    return chaserWait != null &&
        effectiveStartTime != null &&
        !DateTime.now().isBefore(effectiveStartTime.add(chaserWait));
  }

  const GameEventState({
    this.connectionState = StompConnectionState.disconnected,
    this.errorMessage,
    this.arrestedParticipantIds = const {},
    this.escapedParticipantIds = const {},
    this.leftParticipantIds = const {},
    this.isPoliceMoving = false,
    this.remainingThieves,
    this.robberParticipantIds,
    this.policeParticipantIds,
    this.lastArrestNickname,
    this.lastArrestPoliceNickname,
    this.lastArrestForced = false,
    this.arrestEventCount = 0,
    this.escapeEventCount = 0,
    this.lastEscapeNickname,
    this.isGameOver = false,
    this.winnerTeam,
    this.gameOverReason,
    this.gameResultId,
    this.gameStartTime,
    this.policeMoveStartTime,
    this.lastLocationRevealTime,
    this.bannerMessage,
    this.isApiLoading = false,
    this.isEscapeInFlight = false,
    this.localArrestRevision = 0,
    this.robberLocations = const {},
    this.revealedTeams = const {},
    this.chaserVisionRadiusMeters,
    this.runnerVisionRadiusMeters,
    this.myArrestedRobberIds = const {},
    this.myArrestSeq = 0,
    this.lastMyArrestNickname,
    this.wantedRound,
    this.wantedResult,
  });

  GameEventState copyWith({
    StompConnectionState? connectionState,
    Object? errorMessage = _sentinel,
    Set<int>? arrestedParticipantIds,
    Set<int>? escapedParticipantIds,
    Set<int>? leftParticipantIds,
    bool? isPoliceMoving,
    Object? remainingThieves = _sentinel,
    Set<int>? robberParticipantIds,
    Set<int>? policeParticipantIds,
    Object? lastArrestNickname = _sentinel,
    Object? lastArrestPoliceNickname = _sentinel,
    bool? lastArrestForced,
    int? arrestEventCount,
    int? escapeEventCount,
    Object? lastEscapeNickname = _sentinel,
    bool? isGameOver,
    Object? winnerTeam = _sentinel,
    Object? gameOverReason = _sentinel,
    Object? gameResultId = _sentinel,
    Object? gameStartTime = _sentinel,
    Object? policeMoveStartTime = _sentinel,
    Object? lastLocationRevealTime = _sentinel,
    Object? bannerMessage = _sentinel,
    bool? isApiLoading,
    bool? isEscapeInFlight,
    int? localArrestRevision,
    Map<int, LatLngModel>? robberLocations,
    Map<int, String>? revealedTeams,
    Object? chaserVisionRadiusMeters = _sentinel,
    Object? runnerVisionRadiusMeters = _sentinel,
    Set<int>? myArrestedRobberIds,
    int? myArrestSeq,
    Object? lastMyArrestNickname = _sentinel,
    WantedRoundModel? wantedRound,
    WantedResultModel? wantedResult,
  }) {
    return GameEventState(
      connectionState: connectionState ?? this.connectionState,
      errorMessage: errorMessage == _sentinel
          ? this.errorMessage
          : errorMessage as String?,
      arrestedParticipantIds:
          arrestedParticipantIds ?? this.arrestedParticipantIds,
      escapedParticipantIds:
          escapedParticipantIds ?? this.escapedParticipantIds,
      leftParticipantIds: leftParticipantIds ?? this.leftParticipantIds,
      isPoliceMoving: isPoliceMoving ?? this.isPoliceMoving,
      remainingThieves: remainingThieves == _sentinel
          ? this.remainingThieves
          : remainingThieves as int?,
      robberParticipantIds: robberParticipantIds ?? this.robberParticipantIds,
      policeParticipantIds: policeParticipantIds ?? this.policeParticipantIds,
      lastArrestNickname: lastArrestNickname == _sentinel
          ? this.lastArrestNickname
          : lastArrestNickname as String?,
      lastArrestPoliceNickname: lastArrestPoliceNickname == _sentinel
          ? this.lastArrestPoliceNickname
          : lastArrestPoliceNickname as String?,
      lastArrestForced: lastArrestForced ?? this.lastArrestForced,
      arrestEventCount: arrestEventCount ?? this.arrestEventCount,
      escapeEventCount: escapeEventCount ?? this.escapeEventCount,
      lastEscapeNickname: lastEscapeNickname == _sentinel
          ? this.lastEscapeNickname
          : lastEscapeNickname as String?,
      isGameOver: isGameOver ?? this.isGameOver,
      winnerTeam: winnerTeam == _sentinel
          ? this.winnerTeam
          : winnerTeam as String?,
      gameOverReason: gameOverReason == _sentinel
          ? this.gameOverReason
          : gameOverReason as String?,
      gameResultId: gameResultId == _sentinel
          ? this.gameResultId
          : gameResultId as int?,
      gameStartTime: gameStartTime == _sentinel
          ? this.gameStartTime
          : gameStartTime as DateTime?,
      policeMoveStartTime: policeMoveStartTime == _sentinel
          ? this.policeMoveStartTime
          : policeMoveStartTime as DateTime?,
      lastLocationRevealTime: lastLocationRevealTime == _sentinel
          ? this.lastLocationRevealTime
          : lastLocationRevealTime as DateTime?,
      bannerMessage: bannerMessage == _sentinel
          ? this.bannerMessage
          : bannerMessage as String?,
      isApiLoading: isApiLoading ?? this.isApiLoading,
      isEscapeInFlight: isEscapeInFlight ?? this.isEscapeInFlight,
      localArrestRevision: localArrestRevision ?? this.localArrestRevision,
      robberLocations: robberLocations ?? this.robberLocations,
      revealedTeams: revealedTeams ?? this.revealedTeams,
      chaserVisionRadiusMeters: chaserVisionRadiusMeters == _sentinel
          ? this.chaserVisionRadiusMeters
          : chaserVisionRadiusMeters as int?,
      runnerVisionRadiusMeters: runnerVisionRadiusMeters == _sentinel
          ? this.runnerVisionRadiusMeters
          : runnerVisionRadiusMeters as int?,
      myArrestedRobberIds: myArrestedRobberIds ?? this.myArrestedRobberIds,
      myArrestSeq: myArrestSeq ?? this.myArrestSeq,
      lastMyArrestNickname: lastMyArrestNickname == _sentinel
          ? this.lastMyArrestNickname
          : lastMyArrestNickname as String?,
      wantedRound: wantedRound ?? this.wantedRound,
      wantedResult: wantedResult ?? this.wantedResult,
    );
  }
}

/// 게임 이벤트 상태 관리 Notifier
///
/// STOMP 연결/구독/이벤트 처리 및 체포·탈옥 API 호출을 관리합니다.
/// GamePage 진입 시 [connectAndSubscribe]를 호출합니다.
@riverpod
class GameEventNotifier extends _$GameEventNotifier {
  StreamSubscription<GameEventModel>? _eventSub;
  StreamSubscription<StompConnectionState>? _connectionSub;
  StreamSubscription<StompErrorInfo>? _errorSub;
  StreamSubscription<String>? _fcmEventSub;

  int _authRetryCount = 0;
  static const _maxAuthRetries = 1;

  int _reconnectCount = 0;
  static const _maxReconnectRetries = 5;

  /// 현재 API 호출 중인 체포 대상 ID (race condition 방어)
  int? _pendingArrestId;

  int _escapeRequestGeneration = 0;
  int? _activeEscapeRequest;

  void _invalidateEscapeRequest() {
    _escapeRequestGeneration++;
    _activeEscapeRequest = null;
  }

  /// 판이 넘어간 횟수. 요청을 보낸 판과 응답을 받은 판이 같은지 가린다
  int _roundGeneration = 0;

  Timer? _reconnectTimer;

  /// 진행 중인 재연결 — 토큰을 기다리는 사이 겹친 호출이 connect를 두 번 부르지 않게 한다
  Future<void>? _reconnectInFlight;
  Timer? _locationRevealBannerTimer;
  bool _intentionalDisconnect = false;
  bool _isHandlingError = false;
  bool _isDisposed = false;
  bool _isManualReconnecting = false; // 수동 재연결 중복 호출 방지
  int? _gameId;
  String? _team;

  /// 로컬 플레이어 participantId — 체포/탈옥 이벤트가 나(로컬)의 것인지 판정하고
  /// 내가 잡은/잡힌 위치를 기록하는 데 쓴다.
  int? _myParticipantId;

  /// game_page가 연결 시 1회 주입(잡은/잡힌 위치 기록·로컬 이벤트 판정용).
  void setLocalParticipantId(int participantId) {
    _myParticipantId = participantId;
  }

  /// 내 팀을 [team](`POLICE`/`ROBBER`)으로 바꾸고 핑 채널만 새 편으로 옮긴다.
  ///
  /// 시스템 채널은 다시 구독하지 않는다(그 사이 이벤트 유실 방지). 감염 모드에서는
  /// 달아나는 쪽 → 쫓는 쪽만 받는다 — 감염 전에 떠난 늦은 명단이 나를 생존자로
  /// 적어 와도 좀비가 생존자로 돌아가지 않는다.
  void adoptTeam(String team) {
    final participant = ref.read(gameParticipantProvider.notifier);
    final current = ref.read(gameParticipantProvider)?.team;
    if (GameTeam.isPolice(current) == GameTeam.isPolice(team)) return;
    if (_gameMode.infectsOnCatch && !GameTeam.isPolice(team)) return;

    participant.setTeam(team);
    _team = GameTeam.toLowerKey(team); // 이후 재연결도 새 팀으로 구독한다
    resubscribeRoundChannels();
  }

  /// 지금 팀과 판 번호로 핑·보안관 위치 채널을 다시 듣는다. 팀이 그대로여도 판이 바뀌면 주소가 바뀐다.
  void resubscribeRoundChannels() {
    ref
        .read(gameEventStompDatasourceProvider)
        .resubscribePing(_pingTeam, round: state.wantedRound?.roundNumber);
    final gameId = _gameId;
    if (gameId != null) _subscribeChasers(gameId);
  }

  /// 보안관 위치 채널은 현상수배의 보안관만 듣는다. 수배범은 공개 주기에 온 위치만 본다.
  void _subscribeChasers(int gameId) => ref
      .read(gameEventStompDatasourceProvider)
      .subscribeChasers(
        gameId,
        round: GameTeam.isPolice(_team) ? state.wantedRound?.roundNumber : null,
      );

  /// 핑을 들을 팀. 현상수배는 주소에 판 번호가 들어가므로 몇 판인지 알기 전에는 null이다.
  String? get _pingTeam =>
      _gameMode == GameMode.wanted && state.wantedRound == null ? null : _team;

  /// 연결할 때 들을 채널을 예약한다 — 기다리는 사이 바뀌었을 수 있어 늘 지금 값을 쓴다.
  void _subscribeCurrentChannels(int gameId) {
    ref
        .read(gameEventStompDatasourceProvider)
        .subscribeEvents(
          gameId,
          team: _pingTeam,
          round: state.wantedRound?.roundNumber,
        );
    _subscribeChasers(gameId);
  }

  @override
  GameEventState build() {
    ref.watch(gameEventStompDatasourceProvider);

    // FCM 게임 시스템 이벤트(BE PR #84) 수신 시 STOMP 좀비 연결 자동 복구.
    // 백오프 5회 소진 후 사용자가 재연결 모달을 방치한 케이스를
    // FCM 도착 신호(=네트워크 살아있음)로 자동 복구한다.
    _fcmEventSub = FirebaseMessagingService.gameSystemEventStream.listen(
      _handleFcmGameEvent,
    );

    ref.onDispose(() {
      _isDisposed = true;
      _invalidateEscapeRequest();
      _eventSub?.cancel();
      _connectionSub?.cancel();
      _errorSub?.cancel();
      _fcmEventSub?.cancel();
      _reconnectTimer?.cancel();
      _locationRevealBannerTimer?.cancel();
    });
    return const GameEventState();
  }

  /// FCM 게임 시스템 이벤트 도착 → STOMP 좀비 연결 자동 복구
  ///
  /// FCM이 도착했다는 것은 디바이스 푸시 채널이 살아있다 = 네트워크가 살아있다는
  /// 신호다. 같은 시점에 STOMP가 dead 상태(`error`/`disconnected`)라면
  /// `manualReconnect()`로 자동 복구한다. `connecting`/`connected` 상태이면
  /// 정상 동작 중이므로 흔들지 않는다.
  ///
  /// `manualReconnect()` 내부의 토큰 조회/재연결에서 예외가 던져질 수 있으므로
  /// await + try-catch로 unhandled async error를 차단한다. 자동 복구 경로라
  /// state는 흔들지 않고 로그만 남긴다(STOMP는 이미 error/disconnected 상태).
  Future<void> _handleFcmGameEvent(String eventType) async {
    if (_isDisposed || _intentionalDisconnect || _gameId == null) return;

    final connState = state.connectionState;
    if (connState != StompConnectionState.error &&
        connState != StompConnectionState.disconnected) {
      return;
    }

    debugPrint(
      '[GameEventNotifier] 📨 FCM($eventType) 수신 + STOMP $connState '
      '→ 자동 재연결 시도',
    );
    try {
      await manualReconnect();
    } catch (e, stack) {
      debugPrint('[GameEventNotifier] ❌ FCM 트리거 자동 재연결 실패: $e');
      debugPrint('$stack');
    }
  }

  /// STOMP 연결 후 게임 이벤트 구독
  ///
  /// [gameId] 게임 ID
  /// [team] 팀 소문자 키 ('police' 또는 'robber')
  Future<void> connectAndSubscribe(int gameId, {required String team}) async {
    final datasource = ref.read(gameEventStompDatasourceProvider);

    if (datasource.currentState == StompConnectionState.connecting ||
        datasource.currentState == StompConnectionState.connected) {
      return;
    }

    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _gameId = gameId;
    _team = team;
    _intentionalDisconnect = false;
    _isHandlingError = false;
    _reconnectCount = 0;
    _authRetryCount = 0;

    final tokenProvider = ref.read(tokenProviderProvider);
    final accessToken = await tokenProvider.getAccessToken();
    // riverpod 3은 폐기된 뒤 state·ref를 만지면 던진다
    // 기다리는 사이 연결을 끊었으면(_gameId 없음) 다시 열지 않는다
    if (_isDisposed || _gameId == null) return;
    if (accessToken == null) {
      debugPrint('[GameEventNotifier] ❌ 토큰 획득 실패');
      final l10n = lookupAppLocalizations(ref.read(appLocaleProvider).locale);
      state = state.copyWith(
        connectionState: StompConnectionState.error,
        errorMessage: l10n.errorByCode('ACCESS_TOKEN_EXPIRED'),
      );
      return;
    }

    _setupStreams();
    _subscribeCurrentChannels(gameId);

    final wsUrl = ApiEndpoints.gameConnectionUrl;
    debugPrint('[GameEventNotifier] 🔗 STOMP 연결 시도: $wsUrl (gameId: $gameId)');
    datasource.connect(wsUrl, accessToken);
  }

  /// 수동 재연결 — 재시도 카운터를 초기화하고 즉시 연결 시도
  ///
  /// 사용자가 재연결 버튼을 탭했을 때 호출합니다.
  /// 기존 자동 재연결 백오프와 달리 딜레이 없이 즉시 시도합니다.
  Future<void> manualReconnect() async {
    // UI의 isConnecting 비활성화 외에 메서드 레벨에서도 중복 호출 차단
    if (_isManualReconnecting || _gameId == null) return;
    _isManualReconnecting = true;
    try {
      _reconnectCount = 0; // 재시도 카운터 초기화 → 이후 자동 재연결 5회 재활성화
      _intentionalDisconnect = false;
      _isHandlingError = false;
      _reconnectTimer?.cancel();
      _reconnectTimer = null;
      await _attemptReconnect();
    } finally {
      _isManualReconnecting = false;
    }
  }

  /// 네트워크 종류가 바뀌었을 때 — 소켓이 붙어 있거나 붙는 중이라고 알고 있어도 새로 붙는다.
  ///
  /// 이전 망에 묶인 소켓은 heartbeat가 끊김을 알아챌 때까지 살아 있는 것처럼 보인다.
  /// 일부러 끊은 상태면 아무것도 하지 않는다. 자동 재연결 횟수는 처음부터 다시 센다.
  Future<void> forceReconnect() async {
    if (_isDisposed || _intentionalDisconnect || _gameId == null) return;
    _reconnectCount = 0;
    _isHandlingError = false;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    await _attemptReconnect(force: true);
  }

  /// 의도적 연결 해제
  ///
  /// STOMP 구독과 내부 타이머만 정리하고 시각 상태
  /// ([arrestedParticipantIds]·[escapedParticipantIds]·[robberLocations] 등)는
  /// 보존한다. 게임 종료 시퀀스에서 참가자 목록 오버레이가 마지막 체포 스냅샷을
  /// 그대로 유지하도록 하기 위함.
  ///
  /// 전체 상태 초기화는 provider autoDispose 에 맡긴다 (페이지 dispose 시 자동 정리).
  void disconnect() {
    _deactivateBackgroundInfrastructure();
    _intentionalDisconnect = true;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _locationRevealBannerTimer?.cancel();
    _locationRevealBannerTimer = null;
    _eventSub?.cancel();
    _connectionSub?.cancel();
    _errorSub?.cancel();
    _eventSub = null;
    _connectionSub = null;
    _errorSub = null;
    _authRetryCount = 0;
    _reconnectCount = 0;
    _isHandlingError = false;
    _invalidateEscapeRequest();
    _gameId = null;
    _team = null;

    ref.read(gameEventStompDatasourceProvider).disconnect();
    state = state.copyWith(
      connectionState: StompConnectionState.disconnected,
      errorMessage: null,
      isApiLoading: false,
      isEscapeInFlight: false,
      localArrestRevision: state.localArrestRevision + 1,
    );
  }

  /// 도둑 체포 API 호출 (경찰 전용)
  ///
  /// STOMP ARREST 이벤트 도착 전 낙관적으로 [arrestedParticipantIds]에 즉시 추가.
  /// API 실패 시 rollback.
  Future<void> arrestRobber(int gameId, int robberParticipantId) async {
    // 재진입 방어: 이전 체포 요청 처리 중이면 무시
    if (_pendingArrestId != null) {
      debugPrint(
        '[GameEventNotifier] ⚠️ 체포 요청 무시 — '
        '이미 $_pendingArrestId 처리 중',
      );
      return;
    }

    // race condition 방어: API 호출 중인 체포 대상 추적
    _pendingArrestId = robberParticipantId;

    // 좀비 모드는 잡혀도 수감되지 않으므로(감염) 수감 집합에 미리 넣지 않는다.
    final jails = !_gameMode.infectsOnCatch;

    // 낙관적 업데이트: STOMP 이벤트 도착 전 즉시 UI 반영
    state = state.copyWith(
      arrestedParticipantIds: jails
          ? {...state.arrestedParticipantIds, robberParticipantId}
          : null,
      isApiLoading: true,
    );
    final generation = _roundGeneration;
    try {
      await ref
          .read(gameSystemApiProvider)
          .arrest(
            gameId,
            ArrestRequestModel(robberParticipantId: robberParticipantId),
          );
      // 응답 전에 게임 화면을 떠났으면 반영할 상태가 없다 (riverpod 3은 폐기 뒤 state 접근을 던진다)
      // 판이 넘어갔으면 로딩·pending은 새 판 요청의 것이다
      if (_isDisposed || generation != _roundGeneration) return;
      // API 성공 → 로딩 해제 (STOMP 이벤트에서 최종 상태 확정)
      _pendingArrestId = null;
      state = state.copyWith(isApiLoading: false);
    } catch (e) {
      debugPrint('[GameEventNotifier] ❌ 체포 요청 실패: $e');
      if (_isDisposed || generation != _roundGeneration) return;
      if (_pendingArrestId == null) {
        // STOMP ARREST 이벤트가 이미 도착하여 체포 확정 → rollback 하지 않음
        debugPrint('[GameEventNotifier] ℹ️ STOMP에서 이미 체포 확정됨 → rollback 생략');
        state = state.copyWith(isApiLoading: false);
      } else {
        // STOMP 확인 없음 → 낙관적 업데이트 rollback
        _pendingArrestId = null;
        state = state.copyWith(
          arrestedParticipantIds: jails
              ? state.arrestedParticipantIds.difference({robberParticipantId})
              : null,
          isApiLoading: false,
          errorMessage: '체포 요청 실패',
        );
      }
    }
  }

  /// 이벤트 모드 — 인게임 진입 시 로컬 검거 집합 복원.
  ///
  /// 복원과 동시 체포가 겹쳐도 신규 검거가 유실되지 않도록 **union 병합**한다
  /// (덮어쓰기 금지). 호출자(game_page)는 체포 가능 시점 이전에 이 메서드를 await한다.
  Future<void> loadMyArrests(int gameId) async {
    final ids = await ref.read(eventArrestStorageProvider).load(gameId);
    if (_isDisposed) return;
    state = state.copyWith(
      myArrestedRobberIds: {...state.myArrestedRobberIds, ...ids},
    );
  }

  /// 이벤트 모드 — 운영진 체포 요청(서버 트리거 전용).
  ///
  /// 스펙 §3: 검거 카운트·영속화·증거 다이얼로그는 STOMP `ARREST` 수신([_handleArrest])이
  /// **단일 권위 신호**로 처리한다. 이 메서드는 서버에 체포를 알리는 HTTP 트리거만 담당하며
  /// 로컬 검거 집합을 직접 건드리지 않는다 — HTTP 응답이 유실돼도 서버가 ARREST를
  /// 브로드캐스트하기만 하면 카운트가 정확히 반영된다(네트워크 불안정 내성).
  ///
  /// 반환: 요청 전송 성공 여부(false면 호출측이 재시도 안내).
  Future<bool> requestEventArrest(int gameId, int robberParticipantId) async {
    if (_pendingArrestId != null) return false; // 동시 중복 요청 방어
    _pendingArrestId = robberParticipantId;
    state = state.copyWith(isApiLoading: true);
    try {
      await ref
          .read(gameSystemApiProvider)
          .arrest(
            gameId,
            ArrestRequestModel(robberParticipantId: robberParticipantId),
          );
      return true;
    } catch (e) {
      debugPrint('[GameEventNotifier] ❌ 이벤트 체포 요청 실패: $e');
      return false;
    } finally {
      _pendingArrestId = null;
      if (!_isDisposed) state = state.copyWith(isApiLoading: false);
    }
  }

  /// 이벤트 모드 — 내 검거 집합을 best-effort 영속화한다.
  ///
  /// 영속화 실패는 메모리 집계를 무효화하지 않는다(스펙 §3: 같은 폰 재접속 복원용).
  Future<void> _persistMyArrests(int gameId, Set<int> ids) async {
    try {
      await ref.read(eventArrestStorageProvider).save(gameId, ids);
    } catch (e) {
      debugPrint('[GameEventNotifier] ⚠️ 검거 영속화 실패(집계는 유효): $e');
    }
  }

  /// 자동·수동 탈옥 요청의 단일 진입점.
  ///
  /// HTTP 응답보다 늦게 온 이전 요청이 재체포 상태를 덮지 않도록 요청 세대를
  /// 확인한다. 서버가 성공을 응답하거나 STOMP ESCAPE가 오기 전에는 수감 상태를
  /// 유지한다.
  Future<EscapeRequestResult> escape(
    int gameId,
    int myParticipantId, {
    int? expectedArrestRevision,
  }) async {
    if (_isDisposed ||
        _activeEscapeRequest != null ||
        (expectedArrestRevision != null &&
            expectedArrestRevision != state.localArrestRevision) ||
        !state.arrestedParticipantIds.contains(myParticipantId) ||
        state.escapedParticipantIds.contains(myParticipantId)) {
      return EscapeRequestResult.ignored;
    }

    final request = ++_escapeRequestGeneration;
    _activeEscapeRequest = request;
    state = state.copyWith(isApiLoading: true, isEscapeInFlight: true);
    try {
      await ref.read(gameSystemApiProvider).escape(gameId);
      if (_isDisposed || request != _escapeRequestGeneration) {
        return EscapeRequestResult.stale;
      }
      state = state.copyWith(
        arrestedParticipantIds: state.arrestedParticipantIds.difference({
          myParticipantId,
        }),
        escapedParticipantIds: {
          ...state.escapedParticipantIds,
          myParticipantId,
        },
      );
      return EscapeRequestResult.success;
    } catch (e) {
      debugPrint('[GameEventNotifier] ❌ 탈옥 요청 실패: $e');
      if (_isDisposed || request != _escapeRequestGeneration) {
        return EscapeRequestResult.stale;
      }
      state = state.copyWith(errorMessage: '탈옥 요청 실패');
      return EscapeRequestResult.failure;
    } finally {
      if (!_isDisposed && _activeEscapeRequest == request) {
        _activeEscapeRequest = null;
        state = state.copyWith(isApiLoading: false, isEscapeInFlight: false);
      }
    }
  }

  /// 구역 밖에 오래 있던 내(도둑) 강제 체포 (#668).
  ///
  /// 수감 상태는 서버가 보내는 ARREST(`police: null`)로 반영하고 여기서는 바꾸지 않는다.
  /// 다시 불러도 안 되는 거절(이미 수감·게임 종료·이벤트 게임·도둑 아님)은 [ForceArrestResult.terminal].
  Future<ForceArrestResult> forceArrest(int gameId) async {
    try {
      await ref.read(gameSystemApiProvider).forceArrest(gameId);
      return ForceArrestResult.success;
    } on DioException catch (e) {
      final code = DioExceptionHandler.handle(e).code;
      debugPrint('[GameEventNotifier] ⚠️ 강제 체포 실패: $code');
      return switch (code) {
        'ALREADY_ARRESTED' ||
        'GAME_NOT_IN_PROGRESS' ||
        'FORCE_ARREST_NOT_ALLOWED_IN_EVENT_GAME' ||
        'ONLY_ROBBER_CAN_BE_ARRESTED' => ForceArrestResult.terminal,
        _ => ForceArrestResult.retry,
      };
    } catch (e) {
      debugPrint('[GameEventNotifier] ⚠️ 강제 체포 실패: $e');
      return ForceArrestResult.retry;
    }
  }

  /// [DEBUG 전용] 자동 재연결 횟수 소진 상태 강제 시뮬레이션
  ///
  /// 실기기에서 화면을 끈 채로 재연결 5회 실패하는 상황을 재현합니다.
  /// 수동 재연결 버튼 및 장시간 모달 유지 흐름을 테스트할 때 사용합니다.
  ///
  /// broadcast stream은 add() 호출 시 동기 전달되므로, disconnect()가 유발하는
  /// disconnected 이벤트가 stream listener를 통해 state를 덮어쓰기 전에
  /// _intentionalDisconnect로 _scheduleReconnect를 막고, 이후 마이크로태스크에서
  /// error 상태로 최종 설정합니다.
  Future<void> debugForceReconnectExhausted() async {
    assert(kDebugMode, 'debugForceReconnectExhausted는 debug 빌드 전용입니다');
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _reconnectCount = _maxReconnectRetries + 1; // 자동 재연결 차단
    _deactivateBackgroundInfrastructure();
    _intentionalDisconnect = true; // 스트림 콜백의 _scheduleReconnect 호출 억제
    ref.read(gameEventStompDatasourceProvider).disconnect();
    // disconnect() → stream listener → state = disconnected (동기) 이후
    // 마이크로태스크에서 error로 덮어씌워 최종 상태를 error로 확정
    await Future.microtask(() {
      if (_isDisposed) return;
      final l10n = lookupAppLocalizations(ref.read(appLocaleProvider).locale);
      state = state.copyWith(
        connectionState: StompConnectionState.error,
        errorMessage: l10n.errorServerUnreachable,
      );
      _intentionalDisconnect = false; // 수동 재연결(manualReconnect)은 허용
    });
  }

  /// WebSocket 재연결 후 서버 참가자 상태로 게임 상태를 동기화
  ///
  /// STOMP는 끊김 구간의 이벤트를 재전송하지 않으므로, 재연결 시
  /// GET /api/games/{gameId}/participants 응답으로 누락된 체포·탈옥 상태를 보정합니다.
  ///
  /// [arrestedIds] - 서버 응답 기준 현재 수감 중인 도둑 participantId 집합
  /// [remainingThieves] - 서버 응답 기준 현재 생존(ALIVE) 도둑 수
  /// [robberIds] - 서버 응답의 도둑 participantId 명단 (잠금 화면 도주 중 수 계산용)
  /// [policeIds] - 서버 응답의 쫓는 쪽 participantId 명단 (혼자인 경찰의 무전 판정용)
  /// [replacePolice] - 쫓는 쪽 명단을 합치지 않고 바꾼다 (현상수배는 판마다 편이 바뀐다)
  void syncFromParticipants({
    required Set<int> arrestedIds,
    required int remainingThieves,
    Set<int>? robberIds,
    Set<int>? policeIds,
    bool replacePolice = false,
  }) {
    if (_isDisposed) return;

    debugPrint(
      '[GameEventNotifier] 🔄 재연결 후 상태 동기화 — '
      '수감: $arrestedIds, 남은 도둑: $remainingThieves',
    );

    final myParticipantId = _myParticipantId;
    final localStateChanged =
        myParticipantId != null &&
        state.arrestedParticipantIds.contains(myParticipantId) !=
            arrestedIds.contains(myParticipantId);
    if (localStateChanged) _invalidateEscapeRequest();

    // 서버가 진실의 원천. 끊김 구간에 탈옥→재체포가 발생해도
    // 서버의 JAILED 목록을 그대로 반영하고, escaped 집합은 현재 수감자와 겹치지 않게 정리한다.
    state = state.copyWith(
      arrestedParticipantIds: arrestedIds,
      escapedParticipantIds: state.escapedParticipantIds.difference(
        arrestedIds,
      ),
      remainingThieves: remainingThieves,
      robberParticipantIds: robberIds,
      // 쫓는 쪽은 늘기만 한다(감염은 되돌아가지 않는다). 조회 중 도착한 감염이 감염 전 응답에 지워지지 않게 합친다.
      policeParticipantIds: policeIds == null || replacePolice
          ? policeIds
          : {...policeIds, ...?state.policeParticipantIds},
      isApiLoading: localStateChanged ? false : state.isApiLoading,
      isEscapeInFlight: localStateChanged ? false : state.isEscapeInFlight,
      localArrestRevision: localStateChanged
          ? state.localArrestRevision + 1
          : state.localArrestRevision,
    );
  }

  /// 현상수배의 판 정보를 반영한다. 지금보다 큰 판 번호만 받는다.
  ///
  /// 처음 받는 것은 전환이 아니라 지금 판을 알게 된 것이라 기록을 그대로 둔다.
  /// 번호가 커지면 새 [GameEventState]를 만들어 판을 넘어 유지하는 값만 옮긴다 —
  /// 여기 적지 않은 필드는 판마다 비워진다.
  void applyWantedRound(WantedRoundModel round) {
    // 게임이 끝난 뒤 늦게 온 판 정보가 결과를 지우지 않게 한다
    if (_isDisposed || state.isGameOver) return;
    final current = state.wantedRound;
    if (current != null && round.roundNumber <= current.roundNumber) return;

    final startTime =
        IsoTimestampParser.parse(round.startedAt) ?? DateTime.now();
    if (current == null) {
      state = state.copyWith(wantedRound: round, gameStartTime: startTime);
      return;
    }

    _roundGeneration++;
    _pendingArrestId = null;
    _invalidateEscapeRequest();
    _locationRevealBannerTimer?.cancel();
    state = GameEventState(
      connectionState: state.connectionState,
      errorMessage: state.errorMessage,
      leftParticipantIds: state.leftParticipantIds,
      myArrestedRobberIds: state.myArrestedRobberIds,
      myArrestSeq: state.myArrestSeq,
      localArrestRevision: state.localArrestRevision + 1,
      wantedRound: round,
      gameStartTime: startTime,
    );
  }

  void _handleWantedRoundStart(Map<String, dynamic> data) {
    final WantedRoundModel round;
    try {
      round = WantedRoundModel.fromJson(data);
    } catch (e) {
      debugPrint('[GameEventNotifier] ❌ 판 시작 이벤트 파싱 실패: $e');
      return;
    }
    applyWantedRound(round);
  }

  /// 외부에서 배너 메시지를 설정 (게임 시작 시퀀스 등 STOMP 외 이벤트용)
  void setBannerMessage(String message) {
    state = state.copyWith(bannerMessage: message);
    _startBannerTimer();
  }

  /// 현재 앱 locale 기준으로 게임 이벤트 메시지를 i18n 변환한다.
  ///
  /// Notifier는 BuildContext가 없으므로 `appLocaleProvider`에서 locale을 읽어
  /// `lookupAppLocalizations`로 sync 변환한다. 배너는 자동 해제되므로
  /// 변환 후 locale이 바뀌어도 stale 메시지는 곧 사라진다.
  String _localizeGameEvent(String key, [List<Object?>? args]) {
    final locale = ref.read(appLocaleProvider).locale;
    final l10n = lookupAppLocalizations(locale);
    return resolveGameEventMessage(l10n, key, args, _gameMode);
  }

  GameMode get _gameMode =>
      ref.read(gameParticipantProvider)?.gameMode ?? GameMode.copsAndRobbers;

  /// 닉네임 누락 시 사용하는 "경찰" 라벨 i18n
  String _localizePoliceLabel() {
    final locale = ref.read(appLocaleProvider).locale;
    return roleLabel(lookupAppLocalizations(locale), _gameMode, isPolice: true);
  }

  /// 닉네임 누락 시 사용하는 "도둑" 라벨 i18n
  String _localizeRobberLabel() {
    final locale = ref.read(appLocaleProvider).locale;
    return roleLabel(
      lookupAppLocalizations(locale),
      _gameMode,
      isPolice: false,
    );
  }

  /// 배너를 5초 후 자동 해제하는 타이머 시작
  void _startBannerTimer() {
    _locationRevealBannerTimer?.cancel();
    // 배너 위젯의 displayDuration(8초) + fadeOutDuration(800ms) 이후 제거
    _locationRevealBannerTimer = Timer(const Duration(milliseconds: 8800), () {
      if (!_isDisposed) state = state.copyWith(bannerMessage: null);
    });
  }

  /// 일반 게임은 시작·출동을 역할 배너·출동 카운팅(game_page)이 알리므로 위쪽 공지
  /// 배너를 띄우지 않는다. 이벤트 게임은 예전처럼 공지 배너로 알린다.
  bool get _announcesStartInTopBanner =>
      ref.read(gameParticipantProvider)?.isEventGame ?? false;

  // ============================================================
  // 이벤트 처리
  // ============================================================

  void _handleEvent(GameEventModel event) {
    // 지난 판의 알림이 늦게 오면 버린다. 판 번호가 없는 알림은 시스템 채널 순서를 믿는다
    final round = (event.data['roundNumber'] as num?)?.toInt();
    final currentRound = state.wantedRound?.roundNumber;
    if (round != null && currentRound != null && round < currentRound) {
      debugPrint('[GameEventNotifier] ⏭️ 지난 판($round) 이벤트 무시: ${event.type}');
      return;
    }

    switch (event.type) {
      case GameEventType.wantedRoundStart:
        _handleWantedRoundStart(event.data);
      case GameEventType.arrest:
        _handleArrest(event.data);
      case GameEventType.escape:
        // 현상수배에는 감옥이 없다. 와도 버린다 — 받으면 「도둑이 탈옥」 안내가 뜨고 검거가 풀린다
        if (_gameMode != GameMode.wanted) _handleEscape(event.data);
      case GameEventType.playerLeft:
        _handlePlayerLeft(event.data);
      case GameEventType.gameOver:
        _handleGameOver(event.data);
      case GameEventType.start:
        _handleStart(event.data);
      case GameEventType.policeMoveStart:
        final moveStartTime =
            IsoTimestampParser.parse(event.timestamp) ?? DateTime.now();
        final announce = _announcesStartInTopBanner;
        state = state.copyWith(
          isPoliceMoving: true,
          policeMoveStartTime: moveStartTime,
          bannerMessage: announce
              ? _localizeGameEvent(GameEventMessageKey.policeMove)
              : state.bannerMessage,
        );
        if (announce) _startBannerTimer();
      case GameEventType.locationReveal:
      case GameEventType.robberLocationReveal:
        _handleLocationReveal(event.data, event.timestamp);
      default:
        debugPrint('[GameEventNotifier] ⚠️ 알 수 없는 이벤트: ${event.type}');
    }
  }

  void _handleStart(Map<String, dynamic> data) {
    final startTimeStr = data['startTime'] as String?;
    final startTime = IsoTimestampParser.parse(startTimeStr);
    final announce = _announcesStartInTopBanner;
    state = state.copyWith(
      gameStartTime: startTime ?? DateTime.now(),
      bannerMessage: announce
          ? _localizeGameEvent(GameEventMessageKey.startGo)
          : state.bannerMessage,
    );
    if (announce) _startBannerTimer();
    debugPrint(
      '[GameEventNotifier] ✅ START 이벤트 → 게임 시작 시각: ${state.gameStartTime}',
    );
    // 백그라운드 위치 추적/STOMP 유지 인프라 활성화
    _activateBackgroundInfrastructure();
  }

  /// 백그라운드 인프라 활성화 (Service start + keep-alive timer ON)
  ///
  /// 멱등: 이미 활성화되어 있으면 no-op (재진입 가드와 함께 호출 가능).
  void _activateBackgroundInfrastructure() {
    final gameId = _gameId;
    if (gameId == null) {
      debugPrint('[GameEventNotifier] ⚠️ gameId 없음 - background 활성화 스킵');
      return;
    }
    final service = ref.read(backgroundServiceProvider);
    service.start(gameId: gameId);
    AppLifecycleService.instance().enableKeepAlive();
    debugPrint('[GameEventNotifier] ✅ 백그라운드 인프라 ON');
  }

  /// 백그라운드 인프라 비활성화 (Service stop + keep-alive timer OFF)
  void _deactivateBackgroundInfrastructure() {
    final service = ref.read(backgroundServiceProvider);
    service.stop();
    AppLifecycleService.instance().disableKeepAlive();
    debugPrint('[GameEventNotifier] ✅ 백그라운드 인프라 OFF');
  }

  void _handleLocationReveal(Map<String, dynamic> data, String timestamp) {
    final locationsList = (data['locations'] as List<dynamic>?) ?? [];
    Map<int, LatLngModel>? newLocations;
    Map<int, String>? newTeams;
    if (locationsList.isNotEmpty) {
      final entries = <int, LatLngModel>{};
      final teams = <int, String>{};
      for (final loc in locationsList) {
        final pid = (loc['participantId'] as num?)?.toInt();
        final lat = (loc['latitude'] as num?)?.toDouble();
        final lng = (loc['longitude'] as num?)?.toDouble();
        if (pid != null && lat != null && lng != null) {
          entries[pid] = LatLngModel(latitude: lat, longitude: lng);
          teams[pid] = loc['team'] as String? ?? GameTeam.robber;
        }
      }
      if (entries.isNotEmpty) {
        newLocations = entries;
        newTeams = teams;
      }
    }

    final revealTime = IsoTimestampParser.parse(timestamp) ?? DateTime.now();
    state = state.copyWith(
      lastLocationRevealTime: revealTime,
      bannerMessage: _localizeGameEvent(GameEventMessageKey.locationReveal),
      robberLocations: newLocations ?? state.robberLocations,
      revealedTeams: newTeams ?? state.revealedTeams,
      // 반경은 null(구역 전체)도 값이다 — 이전 값을 남기지 않고 그대로 덮어쓴다
      chaserVisionRadiusMeters: (data['chaserVisionRadiusInMeters'] as num?)
          ?.toInt(),
      runnerVisionRadiusMeters: (data['runnerVisionRadiusInMeters'] as num?)
          ?.toInt(),
    );
    _startBannerTimer();
    VibrationService.instance().locationRevealed();
    debugPrint(
      '[GameEventNotifier] ✅ LOCATION_REVEAL 이벤트 수신 '
      '(도둑 ${newLocations?.length ?? 0}명)',
    );
  }

  void _handleArrest(Map<String, dynamic> data) {
    final robber = data['robber'] as Map<String, dynamic>?;
    final robberPid = (robber?['participantId'] as num?)?.toInt();
    final robberNickname = robber?['nickname'] as String?;
    final remaining = (data['remainingThieves'] as num?)?.toInt();
    if (robberPid == null) return;

    // 경찰 정보 파싱
    final police = data['police'] as Map<String, dynamic>?;
    final policeNickname = police?['nickname'] as String?;
    final policePid = (police?['participantId'] as num?)?.toInt();

    // 이벤트 모드: 도둑 ALIVE 유지 — 전역 수감 집합/remainingThieves 미변경.
    // 스펙 §3: ARREST 수신을 단일 권위 신호로 사용. data.police.participantId == 내 id일 때만
    // 로컬 검거 집합 +1 & 영속화 & 증거 다이얼로그 신호(myArrestSeq)를 올린다(HTTP 응답과 분리).
    final isEvent = ref.read(gameParticipantProvider)?.isEventGame ?? false;
    if (isEvent) {
      final banner = _localizeGameEvent(GameEventMessageKey.arrestNotice, [
        policeNickname ?? _localizePoliceLabel(),
        robberNickname ?? _localizeRobberLabel(),
      ]).replaceAll(RegExp(r'@icon_(police|robber)\s*'), '');

      final myPid = ref.read(gameParticipantProvider)?.participantId;
      final policePid = (police?['participantId'] as num?)?.toInt();

      if (myPid != null &&
          policePid == myPid &&
          !state.myArrestedRobberIds.contains(robberPid)) {
        // 내가 검거 → 로컬 집계·영속화 + 증거 다이얼로그 신호.
        final next = {...state.myArrestedRobberIds, robberPid};
        state = state.copyWith(
          myArrestedRobberIds: next,
          myArrestSeq: state.myArrestSeq + 1,
          lastMyArrestNickname: robberNickname,
          bannerMessage: banner,
        );
        final gameId = _gameId;
        if (gameId != null) unawaited(_persistMyArrests(gameId, next));
      } else {
        // 타 경찰 검거 or 이미 집계된 ID(STOMP 중복) → 배너만.
        state = state.copyWith(bannerMessage: banner);
      }
      _startBannerTimer();
      VibrationService.instance().arrested();
      return;
    }

    // race condition 방어: STOMP가 API 응답보다 먼저 도착한 경우 pending 해제
    if (robberPid == _pendingArrestId) {
      _pendingArrestId = null;
    }

    // 구역 밖에 오래 있던 도둑이 스스로 잡힌 경우 서버가 police를 null로 보낸다 (#668)
    final forced = police == null;

    // 좀비 모드: 잡힌 생존자는 수감되지 않고 좀비가 된다. payload에 팀이 없으므로 방 모드로 판정한다.
    // 수감 집합은 건드리지 않는다 — 수감 오버레이·구역 이탈 감지 중단·위치 전송 차단이 이 집합을 본다.
    final infects = _gameMode.infectsOnCatch;
    final revealed = state.revealedTeams;

    // 수감 주기(탈옥 요청 세대·revision)는 실제로 수감될 때만 바뀐다.
    final isLocalArrestEvent = !infects && robberPid == _myParticipantId;
    if (isLocalArrestEvent) _invalidateEscapeRequest();

    state = state.copyWith(
      arrestedParticipantIds: infects
          ? null
          : {...state.arrestedParticipantIds, robberPid},
      escapedParticipantIds: infects
          ? null
          : state.escapedParticipantIds.difference({robberPid}),
      robberParticipantIds: infects
          ? state.robberParticipantIds?.difference({robberPid})
          : null,
      policeParticipantIds: infects && state.policeParticipantIds != null
          ? {...state.policeParticipantIds!, robberPid}
          : null,
      // 마지막 공개에서 생존자로 보인 사람은 지도에서 좀비 쪽으로 옮긴다
      revealedTeams: infects && revealed.containsKey(robberPid)
          ? {...revealed, robberPid: GameTeam.police}
          : null,
      remainingThieves: remaining,
      lastArrestNickname: robberNickname,
      lastArrestPoliceNickname: policeNickname,
      lastArrestForced: forced,
      // 닉네임이 있을 때만 카운터 증가 (시스템 채팅 dedup용). 강제 체포는 경찰이 없다.
      arrestEventCount:
          (robberNickname != null && (forced || policeNickname != null))
          ? state.arrestEventCount + 1
          : state.arrestEventCount,
      isApiLoading: false,
      isEscapeInFlight: isLocalArrestEvent ? false : state.isEscapeInFlight,
      localArrestRevision: isLocalArrestEvent
          ? state.localArrestRevision + 1
          : state.localArrestRevision,
      // 배너는 plain Text이므로 아이콘 마커를 strip
      bannerMessage: forced
          ? _localizeGameEvent(GameEventMessageKey.forcedArrestNotice, [
              robberNickname ?? _localizeRobberLabel(),
            ])
          : _localizeGameEvent(GameEventMessageKey.arrestNotice, [
              policeNickname ?? _localizePoliceLabel(),
              robberNickname ?? _localizeRobberLabel(),
            ]).replaceAll(RegExp(r'@icon_(police|robber)\s*'), ''),
    );
    _startBannerTimer();
    VibrationService.instance().arrested();
    // 내가 잡은 경우에만 잡은 위치 기록(STOMP 확정 기준).
    if (policePid != null && policePid == _myParticipantId) {
      ref.read(playerGameRecordProvider.notifier).recordArrest();
    }
    // 내가 잡힌 경우(도둑) 잡힌 위치 기록.
    if (robberPid == _myParticipantId) {
      ref.read(playerGameRecordProvider.notifier).recordCaught();
      if (infects) adoptTeam(GameTeam.police);
    }
    // 감염 수가 바뀌면 양쪽 시야가 바뀐다. ARREST에는 반경이 없어 다음 위치 공개까지 기다리지 않고 바로 조회한다
    if (infects) unawaited(_refreshVisionRadii());
    debugPrint(
      '[GameEventNotifier] ✅ ARREST 이벤트 → robberPid: $robberPid, 남은: $remaining',
    );
  }

  /// 서버 `GET /state`는 부를 때의 감염 수로 시야 반경을 계산한다 — 반경만 가져와 덮어쓴다.
  /// 위치·팀은 건드리지 않는다(마지막 공개 시점 그대로여야 한다).
  Future<void> _refreshVisionRadii() async {
    final gameId = _gameId;
    if (gameId == null) return;
    final preRevealTime = state.lastLocationRevealTime;
    try {
      final gameState = await ref
          .read(gameSystemApiProvider)
          .getGameState(gameId);
      // 기다리는 사이 새 위치 공개가 왔으면 그쪽 반경이 더 최신이다
      if (_isDisposed || state.lastLocationRevealTime != preRevealTime) return;
      state = state.copyWith(
        chaserVisionRadiusMeters: gameState.chaserVisionRadiusInMeters,
        runnerVisionRadiusMeters: gameState.runnerVisionRadiusInMeters,
      );
    } catch (e) {
      // 실패하면 다음 위치 공개가 반경을 다시 준다 — 지금 값을 유지한다
      debugPrint('[GameEventNotifier] ⚠️ 감염 후 시야 반경 조회 실패: $e');
    }
  }

  void _handleEscape(Map<String, dynamic> data) {
    final escapedThief = data['escapedThief'] as Map<String, dynamic>?;
    if (escapedThief == null) return;
    final escapedId = (escapedThief['participantId'] as num?)?.toInt();
    if (escapedId == null) return;
    final firstNickname = escapedThief['nickname'] as String?;

    final isLocalEscapeEvent = escapedId == _myParticipantId;
    if (isLocalEscapeEvent) _invalidateEscapeRequest();

    state = state.copyWith(
      arrestedParticipantIds: state.arrestedParticipantIds.difference({
        escapedId,
      }),
      escapedParticipantIds: {...state.escapedParticipantIds, escapedId},
      lastEscapeNickname: firstNickname,
      escapeEventCount: state.escapeEventCount + 1,
      isApiLoading: false,
      isEscapeInFlight: isLocalEscapeEvent ? false : state.isEscapeInFlight,
      localArrestRevision: isLocalEscapeEvent
          ? state.localArrestRevision + 1
          : state.localArrestRevision,
      bannerMessage: _localizeGameEvent(GameEventMessageKey.escapeNotice),
    );
    _startBannerTimer();
    VibrationService.instance().escaped();
    debugPrint('[GameEventNotifier] ✅ ESCAPE 이벤트 → escaped: $escapedId');
  }

  /// PLAYER_LEFT 이벤트 — 인게임 중도 퇴장한 참가자 처리.
  ///
  /// data는 flat 구조: {participantId, nickname, team}.
  /// 배너로 퇴장 사실(닉네임+팀)을 알리고, leftParticipantIds에 누적해
  /// 열린 참가자 목록이 재조회되도록 트리거한다.
  void _handlePlayerLeft(Map<String, dynamic> data) {
    final pid = (data['participantId'] as num?)?.toInt();
    if (pid == null) return;
    final nickname = data['nickname'] as String?;
    final team = data['team'] as String?;

    // 서버 enum 'POLICE' | 'ROBBER' → 역할 라벨 i18n (미지정 값은 도둑 라벨로 폴백)
    if (!GameTeam.isPolice(team) && !GameTeam.isRobber(team)) {
      debugPrint('[GameEventNotifier] ⚠️ PLAYER_LEFT 알 수 없는 팀: $team');
    }
    final teamLabel = GameTeam.isPolice(team)
        ? _localizePoliceLabel()
        : _localizeRobberLabel();

    state = state.copyWith(
      leftParticipantIds: {...state.leftParticipantIds, pid},
      bannerMessage: _localizeGameEvent(GameEventMessageKey.playerLeftNotice, [
        nickname ?? teamLabel,
        teamLabel,
      ]),
    );
    _startBannerTimer();
    debugPrint('[GameEventNotifier] ✅ PLAYER_LEFT → pid: $pid, team: $team');
  }

  void _handleGameOver(Map<String, dynamic> data) {
    state = state.copyWith(
      isGameOver: true,
      winnerTeam: data['winnerTeam'] as String?,
      gameOverReason: data['reason'] as String?,
      gameResultId: (data['gameResultId'] as num?)?.toInt(),
      wantedResult: _parseWantedResult(data),
    );
    VibrationService.instance().gameEnd();
    debugPrint(
      '[GameEventNotifier] ✅ GAME_OVER 이벤트 → winner: ${state.winnerTeam}',
    );
    // 게임 종료 시점에 백그라운드 인프라 정리
    _deactivateBackgroundInfrastructure();
  }

  /// 순위가 없거나 모양이 다르면 null — 게임 종료 처리는 순위 때문에 멈추면 안 된다
  WantedResultModel? _parseWantedResult(Map<String, dynamic> data) {
    // 다른 모드의 GAME_OVER는 순위 자리가 비어 온다
    if (data['wanted'] == null) return null;
    try {
      final result = WantedResultModel.fromJson(
        data['wanted'] as Map<String, dynamic>,
      );
      return result.ranking.isEmpty ? null : result;
    } catch (e) {
      debugPrint('[GameEventNotifier] ❌ 순위 파싱 실패: $e');
      return null;
    }
  }

  // ============================================================
  // 스트림 설정 및 재연결 정책
  // ============================================================

  void _invalidateEscapeOnConnectionLoss(StompConnectionState connectionState) {
    _invalidateEscapeRequest();
    state = state.copyWith(
      connectionState: connectionState,
      localArrestRevision: state.localArrestRevision + 1,
      isApiLoading: state.isEscapeInFlight ? false : state.isApiLoading,
      isEscapeInFlight: false,
    );
  }

  void _setupStreams() {
    final datasource = ref.read(gameEventStompDatasourceProvider);

    _eventSub?.cancel();
    _connectionSub?.cancel();
    _errorSub?.cancel();

    _connectionSub = datasource.onConnectionState.listen((connState) {
      if (connState == StompConnectionState.disconnected ||
          connState == StompConnectionState.error) {
        _invalidateEscapeOnConnectionLoss(connState);
      } else {
        state = state.copyWith(connectionState: connState);
      }

      if (connState == StompConnectionState.connected) {
        _authRetryCount = 0;
        _reconnectCount = 0;
        _isHandlingError = false;
        _reconnectTimer?.cancel();
        _reconnectTimer = null;
        state = state.copyWith(errorMessage: null);
        // STOMP 유실 구간에서 놓친 LOCATION_REVEAL 복구.
        // 실제 호출 여부 판단(경찰 대기 중 skip 등)은 메서드 내부 가드에서 수행.
        if (_gameId != null) _fetchLastRobberLocations(_gameId!);
      } else if (connState == StompConnectionState.disconnected ||
          connState == StompConnectionState.error) {
        // 접속 자체가 실패하면 disconnected 없이 error만 온다
        if (!_intentionalDisconnect && !_isHandlingError) {
          _scheduleReconnect();
        }
      }
    });

    _eventSub = datasource.onEvent.listen(_handleEvent);

    _errorSub = datasource.onError.listen((errorInfo) {
      _isHandlingError = true;
      // ERROR 프레임은 error 상태 뒤에 온다. 그때 예약한 재연결은 토큰 갱신과 겹치므로
      // 거두고, 시도하지 않았으니 횟수에서도 뺀다.
      if (_reconnectTimer?.isActive ?? false) {
        _reconnectTimer!.cancel();
        _reconnectCount--;
      }
      _handleStompError(errorInfo);
    });
  }

  /// 마지막으로 공개된 도둑 위치를 조회하여 발자국 복구
  ///
  /// STOMP 연결 유실(네트워크 끊김, 앱 백그라운드/종료 후 재진입) 구간에서
  /// 놓친 LOCATION_REVEAL 이벤트를 서버 조회로 보정한다.
  ///
  /// 가드: 경찰 이동 시작 시각(= `gameStartTime + chaserWait`) 이전에는
  /// reveal이 발생할 수 없으므로 호출 자체를 skip한다. 그 이전에 호출하면
  /// 서버가 이전 게임 잔존/스테일 데이터를 반환해도 초기 UI에 노출될 위험이 있다.
  /// `participantInfo`는 `game_page.dart`에서 STOMP 연결 전에 로드되도록 보장한다.
  ///
  /// 빈 배열이면 상태 변경 없이 무시. await 중 dispose되거나 새 LOCATION_REVEAL이
  /// 도착한 경우 덮어쓰지 않음.
  Future<void> _fetchLastRobberLocations(int gameId) async {
    // 경찰 이동 시작 전에는 reveal 발생 불가 → API 호출 자체를 skip.
    final participantInfo = ref.read(gameParticipantProvider);
    final gameStartTimeStr = participantInfo?.gameStartTime;
    final chaserWait = participantInfo?.chaserWait;
    if (gameStartTimeStr == null || chaserWait == null) {
      debugPrint('[GameEventNotifier] ⏭️ 발자국 복구 skip (게임 설정 미로드)');
      return;
    }
    final startTime = IsoTimestampParser.parse(gameStartTimeStr);
    if (startTime == null) {
      debugPrint('[GameEventNotifier] ⏭️ 발자국 복구 skip (startTime 파싱 실패)');
      return;
    }
    final policeMoveTime = startTime.add(chaserWait);
    // 좀비 모드는 대기 중에도 시야 반경이 필요해 조회한다
    final revealsBoth = _gameMode.revealsBothTeams;
    if (!revealsBoth && DateTime.now().isBefore(policeMoveTime)) {
      debugPrint('[GameEventNotifier] ⏭️ 발자국 복구 skip (경찰 대기 중)');
      return;
    }

    // fetch 시작 시점의 reveal 타임스탬프 캡처 (race condition 방지)
    final preRevealTime = state.lastLocationRevealTime;
    final generation = _roundGeneration;
    try {
      // v2.7.0: GET /api/games/{gameId}/state 의 robberLocations 필드를 사용한다.
      // participants 필드는 본 메서드에서 사용하지 않음 (오버레이/재연결 동기화는 별도 흐름 유지).
      final gameState = await ref
          .read(gameSystemApiProvider)
          .getGameState(gameId);
      final locations = gameState.robberLocations;

      // dispose 후 state 접근 방지
      if (_isDisposed) return;

      // 응답에 판이 실려 있으면 그 번호로 가린다. 화면이 먼저 같은 판을 적용했으면 유효하고,
      // 더 새 판이면(시작 알림을 놓침) 여기서 적용해야 위치가 그 판에 담긴다.
      // 판이 없는 응답은 조회를 보낸 뒤 판이 넘어갔으면 버린다.
      final wanted = gameState.wanted;
      if (wanted != null) {
        applyWantedRound(wanted);
        if (wanted.roundNumber != state.wantedRound?.roundNumber) return;
      } else if (generation != _roundGeneration) {
        return;
      }

      // await 중 새 LOCATION_REVEAL 이벤트가 도착했으면 fetch 결과를 무시
      // (null은 판 전환이 비운 것이라 새 공개가 아니다)
      final revealTime = state.lastLocationRevealTime;
      if (revealTime != null && revealTime != preRevealTime) {
        debugPrint(
          '[GameEventNotifier] ⏭️ 도둑 위치 복구 생략 (새 LOCATION_REVEAL 수신됨)',
        );
        return;
      }

      if (locations.isEmpty && !revealsBoth) return;

      // 위치가 비어 있어도 시야 반경은 넣는다 (첫 공개 전·위치 공유 안 하는 방)
      if (revealsBoth) {
        state = state.copyWith(
          chaserVisionRadiusMeters: gameState.chaserVisionRadiusInMeters,
          runnerVisionRadiusMeters: gameState.runnerVisionRadiusInMeters,
        );
        if (locations.isEmpty) return;
      }

      final entries = {
        for (final loc in locations)
          loc.participantId: LatLngModel(
            latitude: loc.latitude,
            longitude: loc.longitude,
          ),
      };
      state = state.copyWith(
        robberLocations: entries,
        revealedTeams: {
          for (final loc in locations) loc.participantId: loc.team,
        },
      );
      debugPrint('[GameEventNotifier] 📍 재연결 후 도둑 위치 복구: ${entries.length}명');
    } catch (e) {
      // 위치 복구 실패는 치명적이지 않으므로 조용히 처리
      debugPrint('[GameEventNotifier] ⚠️ 마지막 위치 조회 실패: $e');
    }
  }

  void _scheduleReconnect() {
    if (_intentionalDisconnect || _gameId == null) return;
    // 끊김 한 번에 error와 disconnected가 이어 온다 — 예약이 있으면 횟수를 더 쓰지 않는다
    if (_reconnectTimer?.isActive ?? false) return;

    _reconnectCount++;
    if (_reconnectCount > _maxReconnectRetries) {
      debugPrint('[GameEventNotifier] ❌ 최대 재연결 횟수 초과 ($_maxReconnectRetries)');
      final l10n = lookupAppLocalizations(ref.read(appLocaleProvider).locale);
      state = state.copyWith(
        connectionState: StompConnectionState.error,
        errorMessage: l10n.errorServerUnreachable,
      );
      return;
    }

    final delaySeconds = _calculateBackoffDelay(_reconnectCount);
    debugPrint(
      '[GameEventNotifier] 🔄 재연결 예약: $delaySeconds초 후 '
      '($_reconnectCount/$_maxReconnectRetries)',
    );

    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(Duration(seconds: delaySeconds), _attemptReconnect);
  }

  /// 재연결 백오프 지연 (초)
  ///
  /// 라이프사이클 인지 정책:
  /// - 백그라운드: 0s → 1s → 2s → 5s → 5s (총 13초 내 재연결 시도)
  ///   iOS background wake 시간이 짧을 수 있어 첫 시도를 즉시 진행
  /// - 포그라운드: 1s → 2s → 4s → 8s → 10s (기존)
  int _calculateBackoffDelay(int attempt) {
    final isBackground = AppLifecycleService.instance().isInBackground;

    if (isBackground) {
      // attempt 1=0s, 2=1s, 3=2s, 4=5s, 5+=5s
      const backgroundDelays = [0, 1, 2, 5, 5];
      final index = (attempt - 1).clamp(0, backgroundDelays.length - 1);
      return backgroundDelays[index];
    }

    // 포그라운드: 기존 지수 백오프 (1, 2, 4, 8, 10 clamp)
    final delay = 1 << (attempt - 1);
    return delay.clamp(1, 10);
  }

  Future<void> _attemptReconnect({bool force = false}) =>
      _reconnectInFlight ??= _openConnection(force: force)
          .whenComplete(() => _reconnectInFlight = null);

  /// [force]면 `connected`·`connecting`이어도 새로 붙는다 — `connect()`가 이전 클라이언트를 닫는다.
  Future<void> _openConnection({required bool force}) async {
    if (_intentionalDisconnect || _gameId == null || _team == null) return;

    final datasource = ref.read(gameEventStompDatasourceProvider);
    // force면 connecting도 버린다 — 옛 망에서 시작한 핸드셰이크는 끝나지 않을 수 있다
    if (!force &&
        (datasource.currentState == StompConnectionState.connecting ||
            datasource.currentState == StompConnectionState.connected)) {
      return;
    }

    debugPrint(
      '[GameEventNotifier] 🔄 재연결 시도 ($_reconnectCount/$_maxReconnectRetries)',
    );

    final tokenProvider = ref.read(tokenProviderProvider);
    final accessToken = await tokenProvider.getAccessToken();

    if (_isDisposed ||
        _intentionalDisconnect ||
        _gameId == null ||
        _team == null) {
      return;
    }

    if (accessToken == null) {
      _scheduleReconnect();
      return;
    }

    // connected면 구독을 다시 예약하지 않는다 — subscribeEvents가 버릴 소켓에 바로 SUBSCRIBE를
    // 보낸다. 게임·팀은 이미 들고 있어 새 연결의 onConnected가 구독한다.
    if (datasource.currentState != StompConnectionState.connected) {
      _subscribeCurrentChannels(_gameId!);
    }
    datasource.connect(ApiEndpoints.gameConnectionUrl, accessToken);
  }

  Future<void> _handleStompError(StompErrorInfo errorInfo) async {
    // ERROR 프레임만 오고 연결 상태 이벤트가 늦어져도 이전 요청/확인은 폐기한다.
    _invalidateEscapeOnConnectionLoss(StompConnectionState.error);
    if (errorInfo.isAuthExpired) {
      _authRetryCount++;

      if (_authRetryCount > _maxAuthRetries) {
        debugPrint('[GameEventNotifier] ❌ 인증 만료 - 최대 재시도 횟수 초과');
        final l10n = lookupAppLocalizations(ref.read(appLocaleProvider).locale);
        state = state.copyWith(
          connectionState: StompConnectionState.error,
          errorMessage: l10n.errorByCode('ACCESS_TOKEN_EXPIRED'),
        );
        return;
      }

      final tokenProvider = ref.read(tokenProviderProvider);
      final datasource = ref.read(gameEventStompDatasourceProvider);
      final newToken = await tokenProvider.refreshAccessTokenIfNeeded();

      if (_intentionalDisconnect || _gameId == null) return;

      if (newToken == null) {
        final l10n = lookupAppLocalizations(ref.read(appLocaleProvider).locale);
        state = state.copyWith(
          connectionState: StompConnectionState.error,
          errorMessage: l10n.errorByCode('ACCESS_TOKEN_EXPIRED'),
        );
        return;
      }

      debugPrint('[GameEventNotifier] ✅ 토큰 갱신 성공 - 재연결 시도');
      _subscribeCurrentChannels(_gameId!);
      datasource.connect(ApiEndpoints.gameConnectionUrl, newToken);
      _isHandlingError = false;
    } else {
      // 비-401 STOMP 에러: errorCode 기반 i18n 메시지 표시
      final l10n = lookupAppLocalizations(ref.read(appLocaleProvider).locale);
      state = state.copyWith(
        connectionState: StompConnectionState.error,
        errorMessage: errorInfo.errorCode != null
            ? l10n.errorByCode(errorInfo.errorCode!, mode: _gameMode)
            : l10n.errorTemporaryRetry,
      );
      _isHandlingError = false; // 비-인증 에러: WebSocket 종료 후 재연결 허용
    }
  }
}
