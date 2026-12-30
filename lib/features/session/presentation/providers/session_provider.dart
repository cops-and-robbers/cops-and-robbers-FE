import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/game_mode.dart';
import '../../../../core/constants/ticket_type.dart';
import '../../../../core/network/dio_client.dart';
import '../../data/datasources/session_remote_datasource.dart';
import '../../data/models/game_create_request_model.dart';
import '../../data/models/game_settings_response.dart';
import '../../data/models/in_game_participants_response.dart';
import '../../../game/data/models/game_area_model.dart';
import '../../../game/domain/entities/area_shape.dart';
import '../../data/models/join_game_request.dart';
import '../../data/models/join_game_response.dart';
import '../../data/models/leave_game_response.dart';
import '../../data/models/lobby_info_response.dart';
import '../../data/models/team_change_request.dart';
import '../../data/repositories/session_repository_impl.dart';
import '../../domain/entities/create_session_result.dart';
import '../../domain/repositories/session_repository.dart';
import '../../domain/usecases/get_my_active_game_usecase.dart';
import '../../domain/usecases/join_game_by_invite_usecase.dart';

part 'session_provider.g.dart';

// ============================================================================
// Data Layer Providers
// ============================================================================

/// SessionRemoteDataSource Provider (Retrofit)
@riverpod
SessionRemoteDataSource sessionRemoteDataSource(Ref ref) {
  final dio = ref.watch(dioProvider);
  return SessionRemoteDataSource(dio);
}

// ============================================================================
// Domain Layer Providers
// ============================================================================

/// SessionRepository Provider
@riverpod
SessionRepository sessionRepository(Ref ref) {
  return SessionRepositoryImpl(ref.watch(sessionRemoteDataSourceProvider));
}

/// GetMyActiveGameUsecase Provider
@riverpod
GetMyActiveGameUsecase getMyActiveGameUsecase(Ref ref) {
  return GetMyActiveGameUsecase(
    repository: ref.watch(sessionRepositoryProvider),
  );
}

/// JoinGameByInviteUseCase Provider
@riverpod
JoinGameByInviteUseCase joinGameByInviteUseCase(Ref ref) {
  return JoinGameByInviteUseCase(
    repository: ref.watch(sessionRepositoryProvider),
  );
}

// ============================================================================
// Presentation Layer Providers
// ============================================================================

/// 세션 생성 상태 관리 Notifier
///
/// 게임 방 생성 API 호출 및 결과 상태를 관리합니다.
/// `AsyncValue<CreateSessionResult?>` 상태를 통해 로딩/성공/에러를 표현합니다.
@riverpod
class SessionCreationNotifier extends _$SessionCreationNotifier {
  @override
  FutureOr<CreateSessionResult?> build() => null;

  /// 게임 방 생성 API 호출
  ///
  /// 성공 시 state에 [CreateSessionResult]가 저장됩니다.
  /// 실패 시 state에 에러가 저장되며, Presentation에서 처리합니다.
  Future<void> createGame({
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
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return await ref
          .read(sessionRepositoryProvider)
          .createGame(
            gameMode: gameMode,
            area: area,
            roundDurationMinutes: roundDurationMinutes,
            locationRevealIntervalMinutes: locationRevealIntervalMinutes,
            policeWaitMinutes: policeWaitMinutes,
            maxParticipants: maxParticipants,
            shrinkFinalRadiusInMeters: shrinkFinalRadiusInMeters,
            radioEnabled: radioEnabled,
            startChaserCount: startChaserCount,
          );
    });
  }
}

/// 게임 방 퇴장 기능
///
/// 대기실/게임 화면에서 나갈 때 서버에 퇴장을 알립니다.
/// 실패 시 DioException을 rethrow합니다.
@riverpod
Future<LeaveGameResponse> leaveGame(Ref ref, int gameId) async {
  final dataSource = ref.read(sessionRemoteDataSourceProvider);
  final response = await dataSource.leaveGame(gameId);
  debugPrint(
    '[Session] ✅ 게임 퇴장 성공: gameId=$gameId, 남은 인원=${response.remainingCount}',
  );
  return response;
}

/// 멤버 강제 퇴장 (방장 전용)
///
/// 대기실에서 특정 참가자를 강제 퇴장시킵니다.
/// 실패 시 DioException을 rethrow합니다.
@riverpod
Future<void> kickMember(
  Ref ref, {
  required int gameId,
  required int participantId,
}) async {
  final dataSource = ref.read(sessionRemoteDataSourceProvider);
  await dataSource.kickMember(gameId, participantId);
}

/// 게임 시작 기능
///
/// 방장이 게임을 시작합니다. [ticketType]은 방장이 고른 티켓입니다 (#818).
/// 실패 시 DioException을 rethrow합니다.
@riverpod
Future<void> startGame(Ref ref, int gameId, {TicketType? ticketType}) async {
  final dataSource = ref.read(sessionRemoteDataSourceProvider);
  await dataSource.startGame(gameId, {'ticketType': ?ticketType?.apiValue});
  debugPrint('[Session] ✅ 게임 시작 성공: gameId=$gameId');
}

/// 팀 변경 기능
///
/// 대기실에서 팀을 변경합니다.
/// 실패 시 DioException을 rethrow합니다.
@riverpod
Future<void> changeTeam(
  Ref ref,
  int gameId, {
  required String targetTeam,
}) async {
  final dataSource = ref.read(sessionRemoteDataSourceProvider);
  await dataSource.changeTeam(
    gameId,
    TeamChangeRequest(targetTeam: targetTeam),
  );
  debugPrint('[Session] ✅ 팀 변경 성공: gameId=$gameId, targetTeam=$targetTeam');
}

/// 대기실 게임 모드 변경 (방장 전용)
///
/// 응답은 쓰지 않는다. 성공하면 설정·구역 캐시를 무효화해 새 모드 기준으로 다시 읽는다.
@riverpod
Future<void> updateGameMode(
  Ref ref,
  int gameId, {
  required GameMode mode,
  required GameAreaEntity area,
}) async {
  await ref
      .read(sessionRepositoryProvider)
      .updateGameMode(gameId, mode: mode, area: area);
  ref.invalidate(fetchGameSettingsProvider(gameId));
  ref.invalidate(fetchGameAreaProvider(gameId));
  debugPrint('[Session] ✅ 게임 모드 변경 성공: gameId=$gameId, mode=${mode.toJson()}');
}

/// 게임 방 참여 기능
///
/// 초대 코드를 사용하여 게임 방에 참여합니다.
/// 성공 시 JoinGameResponse를 반환하고, 실패 시 DioException을 rethrow합니다.
@riverpod
Future<JoinGameResponse?> joinGame(
  Ref ref, {
  required String inviteCode,
}) async {
  final dataSource = ref.read(sessionRemoteDataSourceProvider);
  final response = await dataSource.joinGame(
    JoinGameRequest(inviteCode: inviteCode),
  );
  debugPrint(
    '[Session] ✅ 게임 참여 성공: gameId=${response.gameId}, participantId=${response.participantId}',
  );
  return response;
}

/// 로비 조회
///
/// 대기실 초기 상태(참가자 목록, myParticipantId, 게임 설정)를 반환합니다.
@riverpod
Future<LobbyInfoResponse> fetchLobbyInfo(Ref ref, int gameId) =>
    ref.watch(sessionRemoteDataSourceProvider).fetchLobbyInfo(gameId);

/// 게임 설정 조회
///
/// 게임 방의 기본 설정(라운드 시간, 위치 공개 주기 등)을 반환합니다.
@riverpod
Future<GameSettingsResponse> fetchGameSettings(Ref ref, int gameId) =>
    ref.watch(sessionRemoteDataSourceProvider).fetchGameSettings(gameId);

/// 인게임 참가자 목록 조회
///
/// 게임 진행 중 경찰/도둑 참가자 목록과 상태를 반환합니다.
@riverpod
Future<InGameParticipantsResponse> fetchGameParticipants(Ref ref, int gameId) =>
    ref.watch(sessionRemoteDataSourceProvider).fetchGameParticipants(gameId);

/// 게임 영역 조회
///
/// 플레이그라운드·감옥 구역을 도메인 엔티티로 변환해 반환합니다.
@riverpod
Future<GameAreaEntity> fetchGameArea(Ref ref, int gameId) async {
  final model = await ref
      .watch(sessionRemoteDataSourceProvider)
      .fetchGameArea(gameId);
  return model.toEntity();
}

/// 게임 설정 수정
///
/// 성공 시 갱신된 [GameSettingsResponse]를 반환합니다.
@riverpod
Future<GameSettingsResponse> updateGameSettings(
  Ref ref,
  int gameId, {
  required GameSettingsRequestModel request,
}) async {
  final dataSource = ref.read(sessionRemoteDataSourceProvider);
  final response = await dataSource.updateGameSettings(gameId, request);
  // 설정 캐시 무효화 → 다음 watch 시 재조회
  ref.invalidate(fetchGameSettingsProvider(gameId));
  debugPrint('[Session] ✅ 게임 설정 수정 성공: gameId=$gameId');
  return response;
}

/// 게임 영역 수정
///
/// 성공 시 갱신된 [GameAreaEntity]를 반환합니다.
@riverpod
Future<GameAreaEntity> updateGameArea(
  Ref ref,
  int gameId, {
  required GameAreaEntity area,
}) async {
  final dataSource = ref.read(sessionRemoteDataSourceProvider);
  final response = await dataSource.updateGameArea(
    gameId,
    area.toRequestModel(),
  );
  // 영역 캐시 무효화 → 다음 watch 시 재조회
  ref.invalidate(fetchGameAreaProvider(gameId));
  debugPrint('[Session] ✅ 게임 영역 수정 성공: gameId=$gameId');
  return response.toEntity();
}
