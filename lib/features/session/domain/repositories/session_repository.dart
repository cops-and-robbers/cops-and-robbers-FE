import '../../../../core/constants/game_mode.dart';
import '../../../game/domain/entities/area_shape.dart';
import '../entities/create_session_result.dart';
import '../entities/game_join_result.dart';
import '../entities/user_game_status_entity.dart';
import '../entities/wanted_settings.dart';

/// Session Repository 인터페이스
///
/// 게임 방 생성 및 관리 관련 도메인 계약을 정의합니다.
abstract class SessionRepository {
  /// 게임 방 생성
  ///
  /// 서버에 게임 방 생성을 요청하고, 결과를 반환합니다.
  /// 성공 시 gameId, inviteCode, status가 포함된 [CreateSessionResult]를 반환합니다.
  ///
  /// Throws:
  /// - [ValidationException]: 유효성 검증 실패 (400)
  /// - [AuthException]: 인증 실패 (401)
  /// - [ServerException]: 이미 활성 게임 참여 중 (409) 또는 서버 오류
  Future<CreateSessionResult> createGame({
    required GameMode gameMode,
    required GameAreaEntity area,
    required int roundDurationMinutes,
    required int locationRevealIntervalMinutes,
    required int policeWaitMinutes,
    required int maxParticipants,

    /// 구역 축소 최종 반경(m). null이면 꺼짐 (#668)
    int? shrinkFinalRadiusInMeters,

    /// 방장이 무전을 켰는지. 기본 꺼짐 (#723)
    bool radioEnabled = false,

    /// 시작 좀비 수. 좀비 모드에서만 요청에 싣는다.
    int? startChaserCount,

    /// 현상수배 설정. 현상수배 모드에서만 요청에 싣는다.
    WantedSettings? wanted,
  });

  /// 대기실 게임 모드 변경 (방장 전용)
  ///
  /// 새 모드에 맞는 구역 전체를 함께 보낸다. [GameMode.unknown]은 요청 전에 거절한다.
  ///
  /// Throws:
  /// - [ArgumentError]: [mode]가 unknown
  /// - [ValidationException]: 감옥 규칙 위반 등 (400)
  /// - [ServerException]: 방장 아님(403) 또는 서버 오류
  Future<void> updateGameMode(
    int gameId, {
    required GameMode mode,
    required GameAreaEntity area,
  });

  /// 초대 코드로 게임 방 참여
  ///
  /// 성공 시 [GameJoinResult]를 반환합니다.
  ///
  /// Throws:
  /// - [ValidationException]: 초대 코드 누락 또는 유효하지 않음 (400)
  /// - [AuthException]: 인증 실패 (401)
  /// - [ServerException]: 이미 다른 활성 게임 참여 중 (409) 또는 서버 오류
  Future<GameJoinResult> joinGameByInvite({required String inviteCode});

  /// 참여 중인 게임 정보 조회
  ///
  /// Throws:
  /// - [AuthException]: 인증 실패 (401)
  /// - [ServerException]: 서버 오류
  Future<UserGameStatusEntity> getMyActiveGame();
}
