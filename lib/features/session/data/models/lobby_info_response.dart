import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/constants/ticket_policy.dart';
import '../../../lobby/data/models/lobby_event_dto.dart';

part 'lobby_info_response.freezed.dart';
part 'lobby_info_response.g.dart';

/// 로비 조회 API 응답 DTO
///
/// `GET /api/games/{gameId}/lobby` 응답
///
/// ```json
/// {
///   "myParticipantId": 1,
///   "hostParticipantId": 1,
///   "participants": [{ "participantId": 1, "nickname": "...", "team": "POLICE" }]
/// }
/// ```
///
/// 게임 기본 설정(maxParticipants, locationRevealIntervalMinutes 등)은
/// `GET /api/games/{gameId}` ([GameSettingsResponse])로 별도 조회합니다.
@freezed
abstract class LobbyInfoResponse with _$LobbyInfoResponse {
  const factory LobbyInfoResponse({
    /// 내 participantId
    required int myParticipantId,

    /// 방장 participantId
    required int hostParticipantId,

    /// 전체 참가자 목록
    required List<LobbyParticipantInfo> participants,

    /// 초대 코드 (재접속 시 AppBar 표시용)
    String? inviteCode,

    /// 시작할 때 필요한 티켓. 티켓을 모르는 서버면 none
    @JsonKey(fromJson: TicketPolicy.fromJson)
    @Default(TicketPolicy.none)
    TicketPolicy ticketPolicy,
  }) = _LobbyInfoResponse;

  factory LobbyInfoResponse.fromJson(Map<String, dynamic> json) =>
      _$LobbyInfoResponseFromJson(json);
}
