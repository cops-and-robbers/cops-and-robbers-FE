import 'package:freezed_annotation/freezed_annotation.dart';

part 'join_game_request.freezed.dart';
part 'join_game_request.g.dart';

/// 게임 참여 요청 DTO
///
/// `POST /api/games/join` 요청 바디
///
/// **요청 예시**:
/// ```json
/// {
///   "inviteCode": "ABC123",
///   "supportsWanted": true
/// }
/// ```
@freezed
abstract class JoinGameRequest with _$JoinGameRequest {
  const factory JoinGameRequest({
    /// 초대 코드
    required String inviteCode,

    /// 이 앱이 현상수배를 지원한다는 표시 — 서버가 구버전 앱을 거르는 데 쓴다
    @Default(true) bool supportsWanted,
  }) = _JoinGameRequest;

  factory JoinGameRequest.fromJson(Map<String, dynamic> json) =>
      _$JoinGameRequestFromJson(json);
}
