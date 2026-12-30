import 'package:freezed_annotation/freezed_annotation.dart';

part 'lobby_event_dto.freezed.dart';
part 'lobby_event_dto.g.dart';

/// 로비 이벤트 DTO
///
/// STOMP `/subscribe/game/{gameId}/lobby` 구독으로 수신되는 이벤트
///
/// ```json
/// {
///   "eventId": "uuid-random-string",
///   "gameId": 1,
///   "type": "GAME_START",
///   "timestamp": "2024-01-08T14:10:00",
///   "data": { ... }
/// }
/// ```
@freezed
abstract class LobbyEventDto with _$LobbyEventDto {
  const factory LobbyEventDto({
    required String eventId,
    required int gameId,
    required String type,
    required String timestamp,
    @Default({}) Map<String, dynamic> data,
  }) = _LobbyEventDto;

  factory LobbyEventDto.fromJson(Map<String, dynamic> json) =>
      _$LobbyEventDtoFromJson(json);
}

/// 로비 이벤트 타입
abstract class LobbyEventType {
  /// 유저 입장
  static const String enter = 'ENTER';

  /// 유저 퇴장
  static const String exit = 'EXIT';

  /// 팀 변경
  static const String teamUpdate = 'TEAM_UPDATE';

  /// 방장 변경
  static const String hostChanged = 'HOST_CHANGED';

  /// 게임 시작
  static const String gameStart = 'GAME_START';

  /// 게임 설정 변경
  static const String settingsUpdated = 'SETTINGS_UPDATED';

  /// 게임 영역 변경
  static const String areaUpdated = 'AREA_UPDATED';

  /// 게임 모드 변경 (data: gameMode, areaData)
  static const String modeUpdated = 'MODE_UPDATED';

  /// 강제 퇴장
  static const String kicked = 'KICKED';

  /// 티켓 준비 상태 변경 (data: participantId, ticketReady, trialReady)
  static const String ticketUpdated = 'TICKET_UPDATED';
}

/// GAME_START 이벤트 data
///
/// ```json
/// {
///   "message": "시작 멘트",
///   "startTime": "2026-01-29T01:40:05"
/// }
/// ```
@freezed
abstract class GameStartData with _$GameStartData {
  const factory GameStartData({
    required String message,
    required String startTime,
  }) = _GameStartData;

  factory GameStartData.fromJson(Map<String, dynamic> json) =>
      _$GameStartDataFromJson(json);
}

/// 로비 참가자 정보
///
/// ```json
/// {
///   "participantId": 202,
///   "nickname": "뉴비도둑",
///   "team": "ROBBER"
/// }
/// ```
///
/// 준비 상태가 없어져(#661, BE #230) 서버가 아직 내려 주는 `isReady` 는 읽지 않는다.
/// 서버가 다음 단계에서 이 필드를 지워도 파싱이 깨지지 않게 하려는 것이다.
@freezed
abstract class LobbyParticipantInfo with _$LobbyParticipantInfo {
  const factory LobbyParticipantInfo({
    required int participantId,
    required String nickname,
    required String team,

    /// 다음 판에 쓸 티켓이 있는지. 서버가 안 보내면 null이고 준비된 것으로 본다
    bool? ticketReady,

    /// 맛보기 티켓이 있는지. 서버가 안 보내면 null이고 없는 것으로 본다 (#818)
    bool? trialReady,
  }) = _LobbyParticipantInfo;

  factory LobbyParticipantInfo.fromJson(Map<String, dynamic> json) =>
      _$LobbyParticipantInfoFromJson(json);
}
