import 'dart:math' as math;

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/game_mode.dart';
import '../../../../core/constants/game_team.dart';
import '../../domain/entities/wanted_settings.dart';

part 'game_participant_provider.g.dart';

/// 현재 게임 참가 정보
///
/// 대기실에서 설정된 gameId, team 정보를 게임 화면까지 전달합니다.
/// participantId는 방 참여 API 연동 후 설정됩니다.
class GameParticipantInfo {
  final int gameId;

  /// 팀 ("POLICE" 또는 "ROBBER")
  final String team;

  /// 방 참여 API 응답에서 설정 (방 참여 전 null)
  final int? participantId;

  /// 본인 닉네임 (STOMP 이벤트 매칭용)
  final String nickname;

  /// 최대 참가 인원
  final int? maxParticipants;

  /// 위치 공개 주기 (분)
  final int? locationRevealIntervalMinutes;

  /// 경찰 대기 시간 (분) — 게임 시작 후 경찰이 이동할 수 없는 시간
  final int? policeWaitMinutes;

  /// 라운드 제한 시간 (분) — 앱바 카운트다운 타이머용
  final int? roundTimeMinutes;

  /// 게임 시작 시각 (GAME_START 이벤트의 startTime, ISO 8601)
  final String? gameStartTime;

  /// 방장 여부
  final bool isHost;

  /// 방장 participantId (참가자 오버레이 정렬용)
  final int? hostParticipantId;

  /// 이벤트 게임 여부 (인게임 분기 단일 소스 — 도둑 ALIVE UI / 체포 / 결과)
  final bool isEventGame;

  /// 게임 모드 — 대기방·인게임·튜토리얼이 읽는 단일 소스
  final GameMode gameMode;

  /// 이 게임에서 구역 축소가 돌고 있는지 (#668). 게임 화면이 축소 시계를 만들 때 남기고,
  /// 잠금 화면 현황이 네트워크 없이 읽는다(DEC-0089).
  final bool shrinkEnabled;

  /// 방장이 무전을 켰는지 — 인게임 무전 버튼이 읽는 값 (#723). 서버 조회값만 넣는다.
  final bool radioEnabled;

  /// 현상수배 설정 — 게임 화면이 설정 조회로 넣는다
  final WantedSettings? wanted;

  /// 이번 게임의 몇 번째 판인지(현상수배). 판 정보를 받기 전에는 null
  final int? wantedRound;

  const GameParticipantInfo({
    required this.gameId,
    required this.team,
    required this.nickname,
    this.participantId,
    this.maxParticipants,
    this.locationRevealIntervalMinutes,
    this.policeWaitMinutes,
    this.roundTimeMinutes,
    this.gameStartTime,
    this.isHost = false,
    this.hostParticipantId,
    this.isEventGame = false,
    this.gameMode = GameMode.copsAndRobbers,
    this.shrinkEnabled = false,
    this.radioEnabled = false,
    this.wanted,
    this.wantedRound,
  });

  /// 현상수배 방의 초 단위 설정. 다른 모드거나 조회에 실패했으면 null — 분 필드를 쓴다
  WantedSettings? get _wantedRules =>
      gameMode == GameMode.wanted ? wanted : null;

  /// 시작(판 시작)부터 쫓는 쪽이 출동하기까지. 모르면 null
  Duration? get chaserWait {
    final rules = _wantedRules;
    if (rules == null) return _minutes(policeWaitMinutes);
    // 1판은 역할을 확인할 시간이 필요해 최소 60초
    final seconds = (wantedRound ?? 1) == 1
        ? math.max(rules.headStartSeconds, 60)
        : rules.headStartSeconds;
    return Duration(seconds: seconds);
  }

  /// 게임(판) 전체 길이. 현상수배의 수배 시간은 도망 시간 뒤부터다
  Duration? get roundLength {
    final rules = _wantedRules;
    if (rules == null) return _minutes(roundTimeMinutes);
    return chaserWait! + Duration(seconds: rules.roundSeconds);
  }

  /// 쫓기는 쪽 위치 공개 간격
  Duration? get revealInterval {
    final rules = _wantedRules;
    if (rules == null) return _minutes(locationRevealIntervalMinutes);
    return Duration(seconds: rules.revealIntervalSeconds);
  }

  static Duration? _minutes(int? value) =>
      value == null ? null : Duration(minutes: value);

  GameParticipantInfo copyWith({
    int? gameId,
    String? team,
    String? nickname,
    int? participantId,
    int? maxParticipants,
    int? locationRevealIntervalMinutes,
    int? policeWaitMinutes,
    int? roundTimeMinutes,
    String? gameStartTime,
    bool? isHost,
    int? hostParticipantId,
    bool? isEventGame,
    GameMode? gameMode,
    bool? shrinkEnabled,
    bool? radioEnabled,
    WantedSettings? wanted,
    int? wantedRound,
  }) {
    return GameParticipantInfo(
      gameId: gameId ?? this.gameId,
      team: team ?? this.team,
      nickname: nickname ?? this.nickname,
      participantId: participantId ?? this.participantId,
      maxParticipants: maxParticipants ?? this.maxParticipants,
      locationRevealIntervalMinutes:
          locationRevealIntervalMinutes ?? this.locationRevealIntervalMinutes,
      policeWaitMinutes: policeWaitMinutes ?? this.policeWaitMinutes,
      roundTimeMinutes: roundTimeMinutes ?? this.roundTimeMinutes,
      gameStartTime: gameStartTime ?? this.gameStartTime,
      isHost: isHost ?? this.isHost,
      hostParticipantId: hostParticipantId ?? this.hostParticipantId,
      isEventGame: isEventGame ?? this.isEventGame,
      gameMode: gameMode ?? this.gameMode,
      shrinkEnabled: shrinkEnabled ?? this.shrinkEnabled,
      radioEnabled: radioEnabled ?? this.radioEnabled,
      wanted: wanted ?? this.wanted,
      wantedRound: wantedRound ?? this.wantedRound,
    );
  }
}

/// 게임 참가 정보 관리 Notifier
///
/// 대기실에서 팀 선택 시 [setTeam] 호출,
/// 게임 시작 시 [setGameInfo] 호출하여 정보를 설정합니다.
@Riverpod(keepAlive: true)
class GameParticipantNotifier extends _$GameParticipantNotifier {
  @override
  GameParticipantInfo? build() => null;

  /// 게임 정보 설정 (방 생성/참여 시)
  void setGameInfo({
    required int gameId,
    required String nickname,
    String team = GameTeam.police,
    int? participantId,
    int? maxParticipants,
    int? locationRevealIntervalMinutes,
    bool isHost = false,
    bool isEventGame = false,
    GameMode gameMode = GameMode.copsAndRobbers,
  }) {
    state = GameParticipantInfo(
      gameId: gameId,
      nickname: nickname,
      team: team,
      participantId: participantId,
      maxParticipants: maxParticipants,
      locationRevealIntervalMinutes: locationRevealIntervalMinutes,
      isHost: isHost,
      isEventGame: isEventGame,
      gameMode: gameMode,
    );
  }

  /// 게임 시작 시각 저장 (GAME_START 이벤트 수신 시)
  ///
  /// 판이 정해진 뒤([setRound])에는 무시한다 — 설정 조회가 들고 오는 값은 첫 판 시작 시각이다.
  void setGameStartTime(String startTime) {
    if (state != null && state!.wantedRound == null) {
      state = state!.copyWith(gameStartTime: startTime);
    }
  }

  /// 새 판 (현상수배) — 판 번호와 그 판의 시작 시각
  void setRound({required int wantedRound, required String startTime}) {
    if (state == null) return;
    state = state!.copyWith(wantedRound: wantedRound, gameStartTime: startTime);
  }

  /// 팀 변경 (대기실에서)
  void setTeam(String team) {
    if (state != null) {
      state = state!.copyWith(team: team);
    }
  }

  /// 방장 여부 설정 (HOST_CHANGED 이벤트 시)
  void setIsHost(bool isHost) {
    if (state != null) {
      state = state!.copyWith(isHost: isHost);
    }
  }

  /// participantId 설정 (방 참여 API 응답 후)
  void setParticipantId(int participantId) {
    if (state != null) {
      state = state!.copyWith(participantId: participantId);
    }
  }

  /// 로비 조회 API 응답으로 정보 초기화
  ///
  /// [participantId], [team]은 서버가 반환한 값으로 덮어씁니다.
  /// [team]이 null이면 기존 팀을 유지합니다.
  void initFromLobby({
    required int participantId,
    String? team,
    int? maxParticipants,
    int? locationRevealIntervalMinutes,
    int? policeWaitMinutes,
    int? roundTimeMinutes,
    int? hostParticipantId,
    bool? isEventGame,
    GameMode? gameMode,
    bool? radioEnabled,
    WantedSettings? wanted,
  }) {
    if (state == null) return;
    state = state!.copyWith(
      participantId: participantId,
      team: team,
      maxParticipants: maxParticipants,
      locationRevealIntervalMinutes: locationRevealIntervalMinutes,
      policeWaitMinutes: policeWaitMinutes,
      roundTimeMinutes: roundTimeMinutes,
      hostParticipantId: hostParticipantId,
      isEventGame: isEventGame,
      gameMode: gameMode,
      radioEnabled: radioEnabled,
      wanted: wanted,
    );
  }

  /// 구역 축소가 도는지 (#668) — 게임 화면이 축소 시계를 만들 때 부른다
  void setShrinkEnabled(bool enabled) {
    if (state == null || state!.shrinkEnabled == enabled) return;
    state = state!.copyWith(shrinkEnabled: enabled);
  }

  /// 방장 participantId 설정 (HOST_CHANGED 이벤트 시)
  void setHostParticipantId(int hostParticipantId) {
    if (state != null) {
      state = state!.copyWith(hostParticipantId: hostParticipantId);
    }
  }

  /// 게임 설정 업데이트 (SETTINGS_UPDATED 이벤트 시)
  void updateSettings({
    int? maxParticipants,
    int? locationRevealIntervalMinutes,
    int? policeWaitMinutes,
    int? roundTimeMinutes,
    GameMode? gameMode,
    bool? radioEnabled,
  }) {
    if (state == null) return;
    state = state!.copyWith(
      maxParticipants: maxParticipants,
      locationRevealIntervalMinutes: locationRevealIntervalMinutes,
      policeWaitMinutes: policeWaitMinutes,
      roundTimeMinutes: roundTimeMinutes,
      gameMode: gameMode,
      radioEnabled: radioEnabled,
    );
  }

  /// 대기실 모드 변경 반영 (MODE_UPDATED 이벤트 시)
  void setGameMode(GameMode gameMode) {
    if (state == null) return;
    state = state!.copyWith(gameMode: gameMode);
  }

  /// 정보 초기화 (게임 종료/퇴장 시)
  void clear() {
    state = null;
  }
}
