import 'package:flutter_dotenv/flutter_dotenv.dart';

/// API 엔드포인트 중앙 관리
/// Centralized API Endpoint Management
///
/// 환경 변수(.env)를 통해 설정 관리
/// Configuration managed via environment variables (.env)
///
/// **사용 가능한 환경 변수**:
/// - `API_BASE_URL`: 백엔드 API Base URL
/// - `WS_URL`: WebSocket 연결 URL
class ApiEndpoints {
  // Private 생성자 - 인스턴스화 방지
  // Private constructor to prevent instantiation
  ApiEndpoints._();

  // ============================================
  // Base URL (환경 변수에서 로드)
  // Base URL (loaded from environment variables)
  // ============================================

  /// API Base URL (.env에서 로드)
  /// API Base URL (loaded from .env)
  ///
  /// **기본값**: `http://localhost:8080`
  /// **Default**: `http://localhost:8080`
  static String get baseUrl =>
      dotenv.env['API_BASE_URL'] ?? 'http://localhost:8080';

  /// WebSocket URL (.env에서 로드)
  /// WebSocket URL (loaded from .env)
  ///
  /// **기본값**: `ws://localhost:8080/ws`
  /// **Default**: `ws://localhost:8080/ws`
  static String get wsUrl => dotenv.env['WS_URL'] ?? 'ws://localhost:8080/ws';

  /// 게임 소켓 연결 URL (STOMP over WebSocket)
  ///
  /// 채팅, 게임 이벤트 등 실시간 통신에 사용됩니다.
  /// .env의 WS_URL을 직접 사용합니다.
  ///
  static String get gameConnectionUrl => wsUrl;

  // ============================================
  // Auth API - 소셜 로그인 및 토큰 관리
  // ============================================

  /// 소셜 로그인
  static const String login = '/api/auth/login';

  /// 로그아웃
  static const String logout = '/api/auth/logout';

  /// 토큰 재발급
  static const String reissue = '/api/auth/reissue';

  // ============================================
  // Game API - 게임 방 생성 및 관리
  // ============================================

  /// 게임 방 생성
  static const String createGame = '/api/games';

  // ============================================
  // Game Participant API - 게임 참여자 관리
  // ============================================

  /// 게임 방 참여 (초대 코드를 body로 전달)
  static const String joinGame = '/api/games/join';

  /// 게임 방 퇴장
  static String leaveGame(int gameId) => '/api/games/$gameId/leave';

  // ============================================
  // Lobby API - 게임 로비 상태 변경
  // ============================================

  /// 멤버 강제 퇴장 (방장 전용)
  static String kickMember(int gameId, int participantId) =>
      '/api/games/$gameId/lobby/$participantId';

  /// 로비 팀 변경
  static String changeTeam(int gameId) => '/api/games/$gameId/lobby/team';

  /// 게임 시작 (방장만 가능)
  static String startGame(int gameId) => '/api/games/$gameId/lobby/start';

  /// 로비 조회
  static String fetchLobbyInfo(int gameId) => '/api/games/$gameId/lobby';

  /// 게임 설정 조회
  static String fetchGameSettings(int gameId) => '/api/games/$gameId';

  /// 게임 설정 수정
  static String updateGameSettings(int gameId) => '/api/games/$gameId/settings';

  /// 게임 영역 수정
  static String updateGameArea(int gameId) => '/api/games/$gameId/area';

  /// 게임 모드 변경 (대기실, 방장)
  static String updateGameMode(int gameId) => '/api/games/$gameId/mode';

  /// 인게임 참가자 목록 조회
  static String fetchGameParticipants(int gameId) =>
      '/api/games/$gameId/participants';

  // ============================================
  // System API - 게임 시스템 상호작용
  // ============================================

  /// 도둑 체포 (경찰만)
  static String arrestRobber(int gameId) => '/api/games/$gameId/system/arrest';

  /// 구역 밖에 오래 머문 도둑이 스스로 체포된다 (#668)
  static String forceArrest(int gameId) =>
      '/api/games/$gameId/system/force-arrest';

  /// 도둑 탈옥 (수감된 도둑만)
  static String escapeFromPrison(int gameId) =>
      '/api/games/$gameId/system/escape';

  /// 맵 영역 조회 (플레이그라운드·감옥 중심 좌표 및 반경)
  static String gameArea(int gameId) => '/api/games/$gameId/area';

  /// 게임 상태 조회 (소켓 재연결 시 화면 복원용)
  ///
  /// robberLocations + participants 를 한 번에 반환합니다.
  static String gameState(int gameId) => '/api/games/$gameId/state';

  /// 게임 결과 조회
  ///
  /// `GET /api/game-results/{gameResultId}` — GAME_OVER 이벤트로 받은
  /// `gameResultId`로 조회한다. 응답에는 승리 팀, 진행 시간, 체포 횟수,
  /// 남은 도둑 수가 포함된다.
  static String gameResult(int gameResultId) =>
      '/api/game-results/$gameResultId';

  /// 내 개인 기록 조회
  ///
  /// `GET /api/game-results/{gameResultId}/me` — 닉네임·팀·종료 시점 상태·
  /// 내 체포 횟수·내가 잡힌 횟수·퇴장 시각. 토큰 사용자 기준이라 participantId를 받지 않는다.
  static String myGameRecord(int gameResultId) =>
      '/api/game-results/$gameResultId/me';

  // ============================================
  // User API - 사용자 정보
  // ============================================

  /// 내 정보 조회
  static const String myPage = '/api/user/me';

  /// 회원 탈퇴
  static const String deleteAccount = '/api/user/me';

  /// 닉네임 변경
  static const String updateNickname = '/api/user/me/nickname';

  /// 닉네임 중복 확인
  static const String checkNickname = '/api/user/check-nickname';

  /// 프로필 아이콘 변경
  static const String updateProfileIcon = '/api/user/me/profile-icon';

  /// 약관 동의 상태 조회 / 저장
  static const String agreements = '/api/user/agreements';

  /// 게임 푸시 알림 수신 동의 조회 / 업데이트
  static const String agreementsGamePush = '/api/user/agreements/game-push';

  /// 커뮤니티 푸시 알림 수신 동의 조회 / 업데이트 (BE #182)
  static const String agreementsCommunityPush =
      '/api/user/agreements/community-push';

  /// 참여 중인 게임 정보 조회
  static const String myActiveGame = '/api/user/me/game';

  // ============================================
  // Report API - 신고
  // ============================================

  /// 채팅 신고
  static const String reportChat = '/api/report/chat';

  /// 커뮤니티 모집글 신고
  static const String reportCommunityPost = '/api/report/community-post';

  /// 커뮤니티 채팅 메시지 신고. 대상은 서버가 발급한 메시지 id다 —
  /// 앱이 만든 `messageKey`를 보내면 404(`CHAT_MESSAGE_NOT_FOUND`)다.
  static const String reportCommunityChat = '/api/report/community-chat';

  // ============================================
  // Bug API - 버그 제보
  // ============================================

  /// 버그 제보
  static const String reportBug = '/api/bugs';

  // ============================================
  // Notice API - 공지사항
  // ============================================

  /// 공지사항 목록 조회
  static const String getNotices = '/api/notices';

  // ============================================
  // Community
  // ============================================

  /// 모집 게시글 목록 조회 / 생성
  static const String communityPosts = '/api/community-posts';

  // ============================================
  // Purchase API - 인앱 결제 (서버 미구현, 앱이 제안한 경로 #768)
  // ============================================

  /// 결제에 붙일 결제용 UUID 조회
  static const String purchaseAccountToken = '/api/purchases/account-token';

  /// 서버가 파는 상품 목록
  static const String purchaseProducts = '/api/purchases/products';

  /// 내 남은 티켓 장수
  static const String purchaseTickets = '/api/purchases/tickets';

  /// App Store 구매 확인
  static const String purchaseApple = '/api/purchases/apple';

  /// Google Play 구매 확인
  static const String purchaseGoogle = '/api/purchases/google';
}
