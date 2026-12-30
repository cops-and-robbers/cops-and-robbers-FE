import 'dart:async';
import 'dart:math';

import 'package:cops_and_robbers/core/utils/read_future.dart';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/game_mode.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/i18n/role_names.dart';
import '../../../../core/widgets/loading/app_loading.dart';
import '../../../../core/widgets/loading/shimmer_participant_skeleton.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/i18n/error_message_mapper.dart';
import '../../../../core/network/dio_exception_handler.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/dev_flags.dart';
import '../../../../core/constants/game_status.dart';
import '../../../../core/constants/game_team.dart';
import '../../../../core/constants/spacing_and_radius.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../../core/constants/ticket_policy.dart';
import '../../../../core/constants/ticket_type.dart';
import '../../../../core/utils/share_util.dart';
import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../core/widgets/buttons/flat_icon_button.dart';
import '../../../../core/widgets/dialogs/app_dialog.dart';
import '../../../../core/widgets/dialogs/reconnect_modal.dart';
import '../../../../core/widgets/dividers/solid_divider.dart';
import '../../../../core/services/storage/tutorial_prefs.dart';
import '../../../../core/services/analytics/analytics_service.dart';
import '../../../../core/services/loading_message_service.dart';
import '../../../../core/services/server_clock.dart';
import '../../../../core/services/vibration_service.dart';
import '../../../../core/widgets/snackbars/app_snackbar.dart';
import '../../../../core/theme/role_theme_provider.dart';
import '../../../../core/services/permission/location_permission_messages.dart';
import '../../../../core/services/permission/location_permission_service.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../router/route_paths.dart';
import '../../../purchase/presentation/providers/purchase_provider.dart';
import '../../../purchase/presentation/widgets/start_ticket_picker.dart';
import '../../../purchase/presentation/widgets/ticket_bar.dart';
import '../../../lobby/data/datasources/lobby_stomp_datasource.dart'
    show StompConnectionState;
import '../../../lobby/data/models/lobby_event_dto.dart';
import '../../../lobby/presentation/providers/lobby_provider.dart';
import '../../../game/presentation/providers/game_event_provider.dart'
    show gameSystemApiProvider;
import '../../../game/data/models/game_state_model.dart';
import '../../data/models/game_settings_response.dart';
import '../../data/models/lobby_info_response.dart';
import '../providers/game_participant_provider.dart';
import '../providers/session_provider.dart';
import '../providers/waiting_room_participants_provider.dart';
import '../widgets/game_rules_content.dart';
import '../widgets/start_game_team_preview.dart';
import '../widgets/team_section.dart';
import '../widgets/zombie_lobby_sections.dart';

/// 대기실 화면
///
/// 게임 시작 전 참가자들이 팀을 고르고, 방장이 게임을 시작합니다.
class WaitingRoomPage extends ConsumerStatefulWidget {
  const WaitingRoomPage({
    required this.sessionId,
    this.inviteCode,
    this.showInviteDialog = false,
    super.key,
  });

  /// 게임 세션 ID
  final String sessionId;

  /// 초대 코드 (앱바 표시용, 예: "HJRVBD")
  final String? inviteCode;

  /// 방 생성 직후 초대코드 모달 표시 여부
  final bool showInviteDialog;

  @override
  ConsumerState<WaitingRoomPage> createState() => _WaitingRoomPageState();
}

class _WaitingRoomPageState extends ConsumerState<WaitingRoomPage>
    with WidgetsBindingObserver {
  /// 초대 코드 (API 응답 후 업데이트 가능)
  String? _inviteCode;

  /// 팀 섹션 펼침 상태
  bool _isPoliceExpanded = true;
  bool _isRobberExpanded = true;

  /// 참가자 초기화 중복 실행 방지
  bool _isFetchingParticipants = false;

  /// resumed 시 게임 상태 확인 중복 실행 방지
  bool _isCheckingGameStatus = false;

  /// 초대코드 다이얼로그 대기 여부 (API 응답 후 1회 표시)
  bool _pendingInviteDialog = false;

  /// 더미 모드 여부
  bool get _isDummyMode => int.tryParse(widget.sessionId) == null;

  /// 위치 권한 미허용 상태
  bool _isLocationPermissionDenied = false;

  /// 더미 모드에서 "나"의 participantId
  static const _dummyMyId = 3;

  /// 로비 이벤트 구독 (dispose 시 명시적 해제)
  ProviderSubscription<LobbyState>? _lobbyEventSub;

  /// dispose 여부 (microtask 큐에 남은 이벤트가 dispose 후 처리되는 것을 방지)
  bool _isDisposed = false;

  /// 재연결 모달 표시 중 여부 (중복 표시 방지)
  bool _isReconnectModalShown = false;

  /// 강퇴/게임 삭제로 not-participating 처리 중 여부.
  /// true일 때는 _showReconnectModal이 막혀 재표시되지 않는다.
  /// ReconnectModal.then()의 재귀 호출이 우리 안내 다이얼로그를 우회하지 못하도록.
  bool _isHandlingNotParticipating = false;

  bool _isExitingToForceUpdate = false;

  final TutorialAutoOpen _tutorialAutoOpen = TutorialAutoOpen();

  /// 로비 STOMP 최초 연결 성공 여부
  bool _hasLobbyConnectedOnce = false;

  /// 재연결 모달에 전달하는 현재 연결 상태 Notifier
  ValueNotifier<StompConnectionState>? _reconnectStateNotifier;

  @override
  void initState() {
    super.initState();
    _inviteCode = widget.inviteCode;
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _ensureLocationAndInit();
    });
  }

  /// 위치 권한 확인 후 대기방 초기화
  ///
  /// 위치 권한이 없으면 권한 요청 다이얼로그를 표시하고,
  /// 허용될 때까지 로비 연결을 보류합니다.
  Future<void> _ensureLocationAndInit() async {
    final canAccess = await LocationPermissionService.canAccessLocation();
    if (!mounted) return;

    if (canAccess) {
      _initWaitingRoom();
      return;
    }

    setState(() => _isLocationPermissionDenied = true);
    await _showLocationPermissionDialog();
  }

  /// 위치 권한 요청 다이얼로그
  Future<void> _showLocationPermissionDialog() async {
    final serviceEnabled = await LocationPermissionService.isServiceEnabled();
    if (!mounted) return;

    final text = LocationPermissionMessages.getText(
      context: context,
      isServiceDisabled: !serviceEnabled,
      locationContext: LocationPermissionContext.waitingRoom,
    );

    final isDark = ref.read(roleThemeProvider);

    final l10n = AppLocalizations.of(context);
    AppDialog.show(
      context: context,
      title: text.title,
      message: text.message,
      confirmText: l10n.buttonGoToSettings,
      cancelText: l10n.buttonLeave,
      barrierDismissible: false,
      isDarkMode: isDark,
      onConfirm: () async {
        if (!serviceEnabled) {
          await LocationPermissionService.openLocationSettings();
        } else {
          await LocationPermissionService.openAppSettings();
        }
        if (mounted) await _ensureLocationAndInit();
      },
      onCancel: () {
        if (mounted) _leaveRoom();
      },
    );
  }

  /// 앱 포그라운드 복귀 시 위치 권한 재확인
  ///
  /// 대기방에서 설정으로 이동해 위치 권한을 끄고 돌아온 경우,
  /// 권한 요청 다이얼로그를 표시합니다.
  /// 권한 허용 후에는 앱 재시작이 필요합니다.
  Future<void> _checkLocationPermissionOnResume() async {
    if (_isLocationPermissionDenied) return;

    final canAccess = await LocationPermissionService.canAccessLocation();
    if (!mounted || canAccess) return;

    setState(() => _isLocationPermissionDenied = true);
    await _showLocationPermissionDialog();
  }

  /// 대기방 초기화 (위치 권한 확보 후 실행)
  void _initWaitingRoom() {
    if (_isLocationPermissionDenied) {
      setState(() => _isLocationPermissionDenied = false);
    }

    // 초대코드 다이얼로그는 API 응답 후 팀 정보가 확정된 시점에 표시
    _pendingInviteDialog = widget.showInviteDialog && _inviteCode != null;

    _listenLobbyEvents();
    _connectLobby();
  }

  @override
  void dispose() {
    _isDisposed = true;
    _reconnectStateNotifier?.dispose();
    _reconnectStateNotifier = null;
    _lobbyEventSub?.close();
    _lobbyEventSub = null;
    WidgetsBinding.instance.removeObserver(this);
    // ref.read()는 ConsumerStatefulElement.unmount() 이후 호출 불가.
    // lobbyProvider / waitingRoomParticipantsProvider 모두 @riverpod
    // (autoDispose)이므로 WaitingRoomPage가 사라지면 자동으로 정리됨.
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _checkLocationPermissionOnResume();
      _checkStatusOnResume();
    } else if (state == AppLifecycleState.detached) {
      // 앱 종료 시 best-effort로 퇴장 시도
      final gameId = int.tryParse(widget.sessionId);
      if (gameId != null) {
        ref.readFuture(leaveGameProvider(gameId).future);
      }
    }
  }

  /// resumed 복귀 시 게임 상태 확인 후 화면 분기 또는 소켓 재연결
  ///
  /// - 게임 시작됨 → 게임 화면으로 이동
  /// - 강퇴/게임 종료 → 홈으로 이동
  /// - 여전히 대기 중 → 소켓이 끊겼으면 재연결
  Future<void> _checkStatusOnResume() async {
    if (_isCheckingGameStatus || _isDummyMode) return;
    _isCheckingGameStatus = true;
    try {
      final status = await ref.read(getMyActiveGameUsecaseProvider).execute();
      if (_isDisposed || !mounted) return;

      final info = status.participationInfo;

      if (!status.isParticipating || info == null) {
        // 강퇴 또는 게임 종료 → 홈
        _goHomeClearingSession();
      } else if (info.gameStatus == GameStatus.inProgress) {
        // 게임 시작됨 → 게임 설정 재조회로 gameStartTime 확보 후 게임 화면으로 이동
        final gameId = int.tryParse(widget.sessionId);
        if (gameId != null) {
          try {
            final participant = ref.read(gameParticipantProvider.notifier);
            // 내려 둔 사이 설정 변경 신호도 놓쳤을 수 있다(맛보기 5분 게임 #818).
            // 조회가 실패하면 게임 화면이 다시 받는다
            participant.markSettingsStale();
            ref.invalidate(fetchGameSettingsProvider(gameId));
            final settings = await ref.readFuture(
              fetchGameSettingsProvider(gameId).future,
            );
            if (!_isDisposed && mounted) {
              participant.updateSettings(
                maxParticipants: settings.maxParticipants,
                locationRevealIntervalMinutes:
                    settings.locationRevealIntervalMinutes,
                policeWaitMinutes: settings.policeWaitMinutes,
                roundTimeMinutes: settings.roundDurationMinutes,
                radioEnabled: settings.radioEnabled,
              );
              if (settings.gameStartTime != null) {
                participant.setGameStartTime(settings.gameStartTime!);
              }
            }
          } catch (_) {
            // 실패해도 게임 화면으로 이동은 계속 진행
          }
        }
        if (_isDisposed || !mounted) return;
        final team = info.team;
        final participantId = info.participantId;
        // 앱을 내려 둔 사이 시작돼 소켓 신호를 못 받은 경우도 게임 시작으로 센다 (#627)
        _logGameStart(gameId: info.gameId, team: team);
        // 좀비 방은 시작 때 서버가 팀을 다시 정한다 — 로비 팀이 남은 채 떠나면 테마가 어긋난다
        ref.read(gameParticipantProvider.notifier).setTeam(team);
        context.go(
          '${RoutePaths.gameWithId(info.gameId.toString())}?team=$team&pid=$participantId',
        );
      } else {
        // WAITING → 로비 소켓 재연결 (필요한 경우에만)
        _reconnectLobbyIfNeeded();
      }
    } catch (_) {
      // API 실패 시 현재 화면 유지 (무시)
    } finally {
      _isCheckingGameStatus = false;
    }
  }

  /// resumed 복귀 시 로비 소켓 재연결 (필요한 경우에만)
  void _reconnectLobbyIfNeeded() {
    final gameId = int.tryParse(widget.sessionId);
    if (gameId == null) return;

    final connState = ref.read(lobbyProvider).connectionState;
    if (connState != StompConnectionState.connected &&
        connState != StompConnectionState.connecting) {
      ref
          .read(lobbyProvider.notifier)
          .connectAndSubscribe(gameId: gameId, onGameStart: _onGameStartEvent);
    }
  }

  /// Lobby STOMP 연결
  Future<void> _connectLobby() async {
    final gameId = int.tryParse(widget.sessionId);
    if (gameId == null) {
      // 숫자가 아닌 sessionId (임시 UI 확인용) → 더미 데이터 + 방장으로 세팅
      ref.read(waitingRoomParticipantsProvider.notifier).loadDummyData();
      // 더미 닉네임은 매핑된 l10n 키를 사용해 다국어 출력을 일관되게 유지한다.
      final l10n = AppLocalizations.of(context);
      ref
          .read(gameParticipantProvider.notifier)
          .setGameInfo(
            gameId: 0,
            nickname: l10n.dummyNicknameBear,
            participantId: _dummyMyId,
            isHost: true,
          );
      // 더미 모드에서도 초대코드 다이얼로그 표시
      if (_pendingInviteDialog && mounted) {
        _pendingInviteDialog = false;
        await _showInviteCodeDialog();
      }
      return;
    }

    // 대기실에 새로 들어갈 때만 지운다 — 복귀 재연결(_reconnectLobbyIfNeeded)은
    // 그동안 잰 값을 이어 쓴다
    ServerClock.instance.reset();

    // STOMP 연결 시작 (초기 참가자 목록은 connected 이벤트 시 로드)
    await ref
        .read(lobbyProvider.notifier)
        .connectAndSubscribe(gameId: gameId, onGameStart: _onGameStartEvent);
  }

  /// REST API로 초기 참가자 목록 및 게임 설정 로드
  ///
  /// STOMP connected 이벤트 발생 시 호출하여 서버의 최신 상태를 가져옵니다.
  /// 로비 조회와 게임 설정 조회를 병렬로 실행하며, 각각 독립적으로 에러를 처리합니다.
  /// fetchGameSettings가 실패해도 참가자 목록은 정상 표시됩니다.
  /// 재연결 루프에서 동시에 여러 번 호출되는 것을 방지하기 위해
  /// [_isFetchingParticipants] 가드를 사용합니다.
  Future<void> _fetchAndInitParticipants() async {
    if (_isFetchingParticipants || _isDisposed) return;

    final gameId = int.tryParse(widget.sessionId);
    if (gameId == null) return;

    _isFetchingParticipants = true;
    final ticketVersion = ref
        .read(waitingRoomParticipantsProvider.notifier)
        .ticketVersion;
    try {
      // 두 API를 병렬로 시작
      final lobbyFuture = ref.readFuture(fetchLobbyInfoProvider(gameId).future);
      final settingsFuture = ref.readFuture(
        fetchGameSettingsProvider(gameId).future,
      );

      // 각 API 독립 에러 처리 (한쪽 실패가 다른 쪽을 막지 않음)
      LobbyInfoResponse? lobbyInfo;
      GameSettingsResponse? settings;

      try {
        lobbyInfo = await lobbyFuture;
      } on DioException catch (e) {
        // 404 "참가자 아님" — 강퇴/게임 삭제/세션 만료 등으로 더 이상 참가자가 아닌 경우.
        // 무한 로딩과 STOMP 재연결 루프를 막고 사용자를 홈으로 안내한다.
        if (e.response?.statusCode == 404 && mounted && !_isDisposed) {
          await _handleNotParticipating(DioExceptionHandler.handle(e));
          return;
        }
        debugPrint('[WaitingRoomPage] 로비 조회 실패: $e');
      } catch (e) {
        debugPrint('[WaitingRoomPage] 로비 조회 실패: $e');
      }
      try {
        settings = await settingsFuture;
      } catch (e) {
        debugPrint('[WaitingRoomPage] 게임 설정 조회 실패: $e');
      }

      // await 후 위젯이 dispose됐을 수 있으므로 mounted로 이중 확인
      if (_isDisposed || !mounted || lobbyInfo == null) return;

      // 이 앱이 모르는 모드의 방은 규칙을 그릴 수 없다 — 업데이트 안내로 보낸다
      if (settings != null && !settings.gameMode.isSupported) {
        _exitToForceUpdate();
        return;
      }

      // 재접속 시 inviteCode를 API에서 가져와 AppBar에 표시
      final fetchedCode = lobbyInfo.inviteCode;
      if (_inviteCode == null && fetchedCode != null) {
        setState(() => _inviteCode = fetchedCode);
      }

      // 로비 참가자 목록에서 내 정보 추출
      final myPid = lobbyInfo.myParticipantId;
      final isHost = myPid == lobbyInfo.hostParticipantId;
      final myTeam = lobbyInfo.participants
          .where((p) => p.participantId == myPid)
          .map((p) => p.team)
          .firstOrNull;

      ref
          .read(waitingRoomParticipantsProvider.notifier)
          .initFromApi(
            participants: lobbyInfo.participants,
            hostParticipantId: lobbyInfo.hostParticipantId,
          );

      if (_isDisposed || !mounted) return;

      // 다시하기로 재진입 시 clear()로 state가 null이면 initFromLobby()가 early return함.
      // 먼저 setGameInfo()로 state를 초기화하여 이후 initFromLobby()가 정상 동작하도록 보장.
      if (ref.read(gameParticipantProvider) == null) {
        final myNickname =
            lobbyInfo.participants
                .where((p) => p.participantId == myPid)
                .map((p) => p.nickname)
                .firstOrNull ??
            '';
        ref
            .read(gameParticipantProvider.notifier)
            .setGameInfo(
              gameId: gameId,
              nickname: myNickname,
              isHost: isHost,
              gameMode: settings?.gameMode ?? GameMode.copsAndRobbers,
            );
      }

      ref
          .read(gameParticipantProvider.notifier)
          .initFromLobby(
            participantId: myPid,
            team: myTeam,
            maxParticipants: settings?.maxParticipants,
            locationRevealIntervalMinutes:
                settings?.locationRevealIntervalMinutes,
            policeWaitMinutes: settings?.policeWaitMinutes,
            roundTimeMinutes: settings?.roundDurationMinutes,
            hostParticipantId: lobbyInfo.hostParticipantId,
            // 이벤트방 여부를 participant에 주입 — 시작 버튼 게이팅 완화에 필요.
            // GET /games/{id} settings의 isEventGame(DB 필드) 기준. 미포함 시 false.
            isEventGame:
                (settings?.isEventGame ?? false) || kEventGameDevOverride,
            gameMode: settings?.gameMode,
            // 설정 조회가 실패하면 null — 알고 있던 값을 유지한다 (#723)
            radioEnabled: settings?.radioEnabled,
            ticketPolicy: lobbyInfo.ticketPolicy,
          );

      // 조회하는 사이 누가 티켓을 받았으면 이 응답은 옛 상태다
      final participants = ref.read(waitingRoomParticipantsProvider.notifier);
      if (participants.ticketVersion != ticketVersion) {
        unawaited(participants.refreshTickets(gameId));
      }

      // isHost는 initFromLobby()에서 갱신되지 않으므로 항상 서버 기준으로 명시적 설정
      ref.read(gameParticipantProvider.notifier).setIsHost(isHost);

      // 방 생성 직후 초대코드 다이얼로그 표시 (팀 확정 후)
      // 다이얼로그 닫힌 후 튜토리얼 트리거 (겹침 방지)
      if (_pendingInviteDialog && mounted) {
        _pendingInviteDialog = false;
        await _showInviteCodeDialog();
      }
      await _openTutorialOnce();
    } finally {
      _isFetchingParticipants = false;
    }
  }

  /// 강퇴/게임 삭제/세션 만료 등으로 더 이상 게임 참가자가 아닐 때:
  ///   1) LobbyNotifier의 STOMP 재연결 루프를 명시적으로 끊고
  ///   2) i18n 메시지(errorCode 기반)를 안내하고
  ///   3) 확인 시 홈으로 이동시킨다.
  ///
  /// 클라이언트는 KICKED 이벤트를 직접 받지 않아 강퇴 단정은 위험하므로,
  /// "강퇴" 단어 대신 "방에 참여할 수 없어요"로 톤을 부드럽게 한다.
  Future<void> _handleNotParticipating(AppException? appException) async {
    if (_isDisposed || !mounted) return;

    // 진행 플래그 셋팅 — _showReconnectModal.then() 재귀 호출과 외부 listener가
    // 이 흐름 도중 ReconnectModal을 다시 표시하지 못하도록 차단한다.
    _isHandlingNotParticipating = true;

    // Lobby listener 사전 정리 — disconnectLobby가 state를 초기 disconnected 로
    // 되돌리면서 _lobbyEventSub 콜백이 한 번 더 fire되어 _showReconnectModal /
    // _fetchAndInitParticipants 가 dead path로 진입하는 것을 차단한다.
    // (홈 라우팅 후 dead ref/notifier 사용으로 인한 폭발 방지)
    _lobbyEventSub?.close();
    _lobbyEventSub = null;

    // STOMP 재연결 백오프 차단 (intentionalDisconnect 신호).
    // 이 호출 없으면 서버가 lobby 구독을 권한 없음으로 거절하는 동안
    // LobbyNotifier가 일반 disconnect로 인식해 무한 재시도한다.
    ref.read(lobbyProvider.notifier).disconnectLobby();

    // STOMP ERROR가 HTTP 404보다 먼저 도착해 ReconnectModal이 이미 떠있을 수 있다.
    // 같이 두면 사용자가 우리 안내 다이얼로그에서 홈으로 가도 ReconnectModal이 남아
    // dead ref 호출로 폭발한다. 우리 안내 표시 전에 명시적으로 닫는다.
    if (_isReconnectModalShown && mounted) {
      // ReconnectModal은 showGeneralDialog 기본값(useRootNavigator: true)으로 root에 push되므로
      // 동일하게 root navigator로 pop해야 ReconnectModal이 닫힌다.
      Navigator.of(context, rootNavigator: true).pop();
      _isReconnectModalShown = false;
      _reconnectStateNotifier?.dispose();
      _reconnectStateNotifier = null;
    }

    final l10n = AppLocalizations.of(context);
    // 백엔드 한국어 detail 대신 i18n 메시지 사용 (errorCode 기반)
    final dialogMessage = appException != null
        ? l10n.errorByException(appException)
        : l10n.errorNotInGame;
    await AppDialog.show(
      context: context,
      title: l10n.errorCannotJoinRoom,
      message: dialogMessage,
      confirmText: l10n.buttonConfirm,
      barrierDismissible: false,
      // 도둑팀 사용자의 다크 화면 위에 라이트 다이얼로그가 뜨는 부조화 방지
      isDarkMode: ref.read(roleThemeProvider),
      onConfirm: () {
        if (mounted) _goHomeClearingSession();
      },
    );
  }

  /// 대기방을 떠나 홈으로 — 세션 상태를 반드시 비우고 나간다.
  ///
  /// 참가 정보가 남으면 역할 테마(도둑=다크)가 앱 전역에 남아, 이후 게임 생성·홈·
  /// 마이페이지의 풀스크린 로딩이 검게 뜬다(#520). 나가는 경로가 넷이라 각자 비우게
  /// 두면 하나가 빠진다 — 실제로 [_handleNotParticipating]이 빠져 있었다.
  void _goHomeClearingSession() {
    ref.read(gameParticipantProvider.notifier).clear();
    ref.read(waitingRoomParticipantsProvider.notifier).clear();
    context.go(RoutePaths.home);
  }

  /// 사용자 액션 catch 공통 처리: 404 "참가자 아님" 이면 [_handleNotParticipating]
  /// 흐름으로, 그 외에는 errorCode 기반 i18n 메시지(errorByException)로 스낵바 표시.
  ///
  /// 호출자는 결과를 분기할 필요 없이 await만 하면 된다. 404 흐름은 내부에서
  /// 다이얼로그 → 홈 라우팅까지 완료한다.
  Future<void> _handleApiErrorOrNotParticipating(DioException e) async {
    if (_isDisposed) return;
    // DioException → AppException 변환 (i18n 메시지 해석에 사용)
    final ex = DioExceptionHandler.handle(e);
    if (e.response?.statusCode == 404 && mounted) {
      await _handleNotParticipating(ex);
      return;
    }
    if (mounted && !_isDisposed) {
      // 백엔드 한국어 detail 대신 i18n 메시지 사용 (errorCode 기반)
      final l10n = AppLocalizations.of(context);
      AppSnackbar.show(
        context,
        message: l10n.errorByException(ex, mode: _roomMode),
        backgroundColor: AppColors.red,
      );
    }
  }

  /// 재연결 모달 표시
  ///
  /// 이미 표시 중이거나 끊김/에러 상태가 아니면 스킵.
  /// 모달 닫힘 후 여전히 끊겨 있으면 자신을 재귀 호출하여 재표시.
  /// [DEBUG 전용] 개발자 도구 메뉴 — 로비 연결 끊김 시뮬레이션
  void _showDebugMenu() {
    AppDialog.show(
      context: context,
      title: '개발자 도구',
      showButtons: false,
      customContent: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.wifi_off),
            title: Text('끊김 시뮬레이션 (자동 재연결)', style: AppTextStyles.paragraph_14),
            subtitle: Text('재연결 모달 잠깐 뜨다 닫힘', style: AppTextStyles.tag_12),
            onTap: () {
              Navigator.pop(context);
              debugPrint('[WaitingRoom][DEBUG] 🔌 끊김 시뮬레이션 (자동 재연결)');
              ref.read(lobbyStompDatasourceProvider).disconnect();
            },
          ),
          ListTile(
            leading: const Icon(Icons.signal_wifi_off),
            title: Text('재연결 실패 시뮬레이션', style: AppTextStyles.paragraph_14),
            subtitle: Text(
              '5회 소진 → 모달 유지 + 수동 재연결',
              style: AppTextStyles.tag_12,
            ),
            onTap: () {
              Navigator.pop(context);
              debugPrint('[WaitingRoom][DEBUG] ❌ 재연결 실패 시뮬레이션 (error 상태)');
              ref.read(lobbyProvider.notifier).debugForceReconnectExhausted();
            },
          ),
        ],
      ),
    );
  }

  void _showReconnectModal(StompConnectionState connState) {
    if (_isDisposed ||
        _isReconnectModalShown ||
        _isHandlingNotParticipating ||
        !mounted ||
        (connState != StompConnectionState.disconnected &&
            connState != StompConnectionState.error)) {
      return;
    }

    final isDark = ref.read(roleThemeProvider);
    _reconnectStateNotifier = ValueNotifier(connState);
    _isReconnectModalShown = true;
    ReconnectModal.show(
      context: context,
      isDarkMode: isDark,
      stateNotifier: _reconnectStateNotifier!,
      onReconnect: () {
        // GamePage가 외부 사유로 이미 dispose된 경우 ref/context 사용 금지 (안전망)
        if (!mounted) return;
        ref.read(lobbyProvider.notifier).manualReconnect();
      },
    ).then((_) {
      if (_isDisposed) return;
      _isReconnectModalShown = false;
      _reconnectStateNotifier?.dispose();
      _reconnectStateNotifier = null;

      // 닫힘 애니메이션 중 새로운 끊김이 발생했을 때 재표시
      // (닫힘 ~250ms 동안 disconnected 이벤트가 소비되어 리스너가 놓치는 케이스 대응)
      if (!mounted) return;
      _showReconnectModal(ref.read(lobbyProvider).connectionState);
    });
  }

  /// 강퇴 확인 다이얼로그 → API 호출
  Future<void> _showKickDialog(LobbyParticipantInfo member) async {
    final isDark = ref.read(roleThemeProvider);
    final l10n = AppLocalizations.of(context);
    final confirmed = await AppDialog.confirm(
      context: context,
      title: l10n.dialogKickConfirmTitle(member.nickname),
      message: l10n.dialogKickConfirmMessage,
      cancelText: l10n.buttonCancel,
      confirmText: l10n.buttonKick,
      isDestructive: true,
      confirmTextColor: AppColors.white,
      isDarkMode: isDark,
    );
    if (confirmed != true || !mounted) return;

    final gameId = ref.read(gameParticipantProvider)?.gameId;
    if (gameId == null) return;

    try {
      await ref.readFuture(
        kickMemberProvider(
          gameId: gameId,
          participantId: member.participantId,
        ).future,
      );
    } on DioException catch (e) {
      if (!mounted) return;
      // 백엔드 영문 message 대신 errorCode 기반 i18n 메시지 사용
      final message = l10n.errorByException(
        DioExceptionHandler.handle(e),
        mode: _roomMode,
      );
      AppSnackbar.show(
        context,
        message: message,
        backgroundColor: AppColors.red,
      );
    } catch (_) {
      if (!mounted) return;
      AppSnackbar.show(
        context,
        message: l10n.errorKickFailed,
        backgroundColor: AppColors.red,
      );
    }
  }

  void _listenLobbyEvents() {
    _lobbyEventSub = ref.listenManual(lobbyProvider, (prev, next) {
      // dispose 후 microtask 큐에 남은 이벤트 방어
      if (_isDisposed) return;

      // STOMP 연결 완료 시 REST API로 초기 참가자 목록 로드
      // connectAndSubscribe()는 연결 시작만 하므로, 실제 connected 시점에 호출해야 함
      if (next.connectionState == StompConnectionState.connected &&
          prev?.connectionState != StompConnectionState.connected) {
        _fetchAndInitParticipants();
      }

      // 최초 연결 성공 추적 (초기 연결 실패 시엔 모달 미표시)
      if (next.connectionState == StompConnectionState.connected) {
        _hasLobbyConnectedOnce = true;
      }

      // 연결 끊김/에러 → 재연결 모달 표시
      // 재연결 성공 → stateNotifier 업데이트 → ReconnectModal이 스스로 닫힘
      if (_hasLobbyConnectedOnce) {
        if (_isReconnectModalShown) {
          _reconnectStateNotifier?.value = next.connectionState;
        } else {
          _showReconnectModal(next.connectionState);
        }
      }

      final event = next.lastEvent;
      if (event != null && event != prev?.lastEvent) {
        // 방장 participantId 보완 (로비 조회 API 응답 전 STOMP 이벤트가 먼저 도착할 때 방어)
        // initFromLobby() 호출 후에는 participantId != null이므로 자동 스킵됨.
        final pInfo = ref.read(gameParticipantProvider);
        if (pInfo?.isHost == true && pInfo?.participantId == null) {
          if (event.type == LobbyEventType.teamUpdate) {
            final participant = _extractEventParticipant(event.data);
            final eventPid = participant['participantId'] as int?;
            if (eventPid != null) {
              final alreadyKnown = ref
                  .read(waitingRoomParticipantsProvider)
                  .participants
                  .any((p) => p.participantId == eventPid);
              if (!alreadyKnown) {
                ref
                    .read(gameParticipantProvider.notifier)
                    .setParticipantId(eventPid);
                ref
                    .read(waitingRoomParticipantsProvider.notifier)
                    .setHost(eventPid);
              }
            }
          }
        }

        // 이벤트 처리 (참가자 목록 업데이트)
        ref
            .read(waitingRoomParticipantsProvider.notifier)
            .handleLobbyEvent(event);

        final myPid = ref.read(gameParticipantProvider)?.participantId;

        // 팀 변경 이벤트 시 gameParticipantNotifier 동기화
        if (event.type == LobbyEventType.teamUpdate) {
          final participant = _extractEventParticipant(event.data);
          final changedPid = participant['participantId'] as int?;
          if (myPid != null && myPid == changedPid) {
            final newTeam = participant['team'] as String?;
            if (newTeam != null) {
              ref.read(gameParticipantProvider.notifier).setTeam(newTeam);
            }
          }
        }

        // 방장 변경 이벤트 시 isHost 동기화
        if (event.type == LobbyEventType.hostChanged) {
          final participant = _extractEventParticipant(event.data);
          final newHostId = participant['participantId'] as int?;
          if (newHostId != null && myPid != null) {
            final iAmNewHost = myPid == newHostId;
            ref.read(gameParticipantProvider.notifier).setIsHost(iAmNewHost);
            ref
                .read(gameParticipantProvider.notifier)
                .setHostParticipantId(newHostId);
            // hostParticipantId도 동기화
            ref
                .read(waitingRoomParticipantsProvider.notifier)
                .setHost(newHostId);
          }
        }

        // 구역이나 모드가 바뀌면 나라가 달라져 필요한 티켓도 바뀔 수 있다
        if (event.type == LobbyEventType.areaUpdated ||
            event.type == LobbyEventType.modeUpdated) {
          unawaited(
            ref
                .read(waitingRoomParticipantsProvider.notifier)
                .refreshTickets(event.gameId),
          );
        }

        // 광고를 보고 한참 뒤에 티켓이 들어오면 내 장수도 다시 받는다
        if (event.type == LobbyEventType.ticketUpdated &&
            myPid != null &&
            _extractEventParticipant(event.data)['participantId'] == myPid) {
          ref.invalidate(ticketBalanceProvider);
        }

        // 강퇴 이벤트 — 본인이면 다이얼로그 + 홈 이동, 타인이면 스낵바
        if (event.type == LobbyEventType.kicked) {
          _handleKickedEvent(event.data, myPid);
        }
      }
    });
  }

  /// KICKED 이벤트 처리 — 본인 강퇴 시 다이얼로그, 타인 강퇴 시 스낵바
  Future<void> _handleKickedEvent(Map<String, dynamic> data, int? myPid) async {
    final kickedPid = data['kickedParticipantId'] as int?;
    final kickedNickname = data['nickname'] as String? ?? '';

    // null == null 오인식 방어
    if (kickedPid == null || myPid == null) return;

    if (kickedPid == myPid) {
      // 강퇴당한 본인 → 다이얼로그 + 홈 이동
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      await AppDialog.show(
        context: context,
        title: l10n.dialogKickedFromRoomTitle,
        message: l10n.dialogKickedFromRoomMessage,
        isDarkMode: ref.read(roleThemeProvider),
      );
      if (!mounted) return;
      _goHomeClearingSession();
    } else {
      // 다른 유저 강퇴 → 스낵바
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      AppSnackbar.show(
        context,
        message: l10n.messageMemberKicked(kickedNickname),
      );
    }
  }

  /// 이벤트 data에서 participant 정보 추출
  ///
  /// 서버 이벤트별 키: newParticipant(ENTER), newHost(HOST_CHANGED), participant(기타)
  Map<String, dynamic> _extractEventParticipant(Map<String, dynamic> data) {
    for (final key in ['newParticipant', 'newHost', 'participant']) {
      if (data.containsKey(key) && data[key] is Map) {
        return data[key] as Map<String, dynamic>;
      }
    }
    return data;
  }

  /// GAME_START 이벤트 재시도 최대 횟수 (300ms × 10 = 3초)
  static const int _maxGameStartRetries = 10;
  int _gameStartRetryCount = 0;

  /// 시작 신호를 받았다. 좀비 방은 팀을 받는 동안 대기방이 남아 있어 그사이 광고를 막는다
  bool _isGameStarting = false;

  void _logGameStart({required int gameId, required String team}) {
    unawaited(
      ref
          .read(analyticsServiceProvider)
          .logGameStart(
            gameId: gameId,
            team: team,
            participantCount: ref
                .read(waitingRoomParticipantsProvider)
                .participants
                .length,
          ),
    );
  }

  /// GAME_START 이벤트 수신 시 호출
  void _onGameStartEvent(LobbyEventDto event) {
    final participantInfo = ref.read(gameParticipantProvider);
    if (participantInfo == null || participantInfo.participantId == null) {
      _gameStartRetryCount++;
      if (_gameStartRetryCount > _maxGameStartRetries) {
        debugPrint('[WaitingRoom] ❌ participantInfo 준비 실패 - 최대 재시도 초과');
        return;
      }
      debugPrint(
        '[WaitingRoom] ⚠️ participantInfo 미준비 - 라우팅 지연 ($_gameStartRetryCount/$_maxGameStartRetries)',
      );
      Future.delayed(const Duration(milliseconds: 300), () {
        if (!_isDisposed && mounted) _onGameStartEvent(event);
      });
      return;
    }
    _gameStartRetryCount = 0;
    _isGameStarting = true;
    final team = participantInfo.team;
    final participantId = participantInfo.participantId!;

    // startTime을 직접 추출 (GameStartData.fromJson은 message 필드 누락 시 예외 발생 가능)
    final startTimeStr = event.data['startTime'] as String?;
    if (participantInfo.gameMode.assignsTeamsAtStart) {
      // 좀비 방은 로비 팀이 의미가 없어 실제 팀을 읽은 뒤 거기서 한 번만 기록한다
      _enterZombieGame(startTimeStr, participantId);
      return;
    }

    // 게임 시작 퍼널 이벤트
    final gameId = int.tryParse(widget.sessionId);
    if (gameId != null) _logGameStart(gameId: gameId, team: team);
    if (startTimeStr != null) {
      ref.read(gameParticipantProvider.notifier).setGameStartTime(startTimeStr);
    }

    final route =
        '${RoutePaths.gameWithId(widget.sessionId)}?team=$team&pid=$participantId';

    if (mounted) {
      context.go(route);
    }
  }

  /// 시작할 때 뽑는 좀비 수. 로비 `SETTINGS_UPDATED`가 설정 provider를 무효화해 따라온다.
  /// 좀비 방이 아니거나 아직 못 읽었으면 1.
  int _watchStartChaserCount(WidgetRef ref) {
    final gameId = int.tryParse(widget.sessionId);
    if (gameId == null || !_roomMode.assignsTeamsAtStart) return 1;
    return ref
            .watch(fetchGameSettingsProvider(gameId))
            .value
            ?.startChaserCount ??
        1;
  }

  /// 좀비 모드 게임 시작: 서버가 시작 때 정한 내 팀을 읽은 뒤 들어간다.
  ///
  /// 순서가 중요하다. 로비의 팀 값은 의미가 없는데 `gameStartTime`을 먼저 넣으면 역할 테마가
  /// "게임 중 + 로비 팀"으로 계산돼, 조회를 기다리는 동안 대기방이 어두워질 수 있다.
  /// 조회 실패나 명단에 내가 없는 경우는 앱 복귀 때와 같은 확인 경로로 넘긴다.
  Future<void> _enterZombieGame(String? startTime, int participantId) async {
    final gameId = int.tryParse(widget.sessionId);
    if (gameId == null) return;
    String? team;
    try {
      final state = await ref.read(gameSystemApiProvider).getGameState(gameId);
      team = state.teamOf(participantId);
    } catch (e) {
      debugPrint('[WaitingRoom] 좀비 모드 내 팀 조회 실패: $e');
    }
    if (_isDisposed || !mounted) return;
    if (team == null) {
      await _checkStatusOnResume();
      _isGameStarting = false;
      return;
    }
    final notifier = ref.read(gameParticipantProvider.notifier);
    notifier.setTeam(team);
    if (startTime != null) notifier.setGameStartTime(startTime);
    _logGameStart(gameId: gameId, team: team);
    context.go(
      '${RoutePaths.gameWithId(widget.sessionId)}?team=$team&pid=$participantId',
    );
  }

  /// 팀 변경
  Future<void> _changeTeam(String targetTeam) async {
    // 이미 같은 팀이면 무시
    final currentTeam = ref.read(gameParticipantProvider)?.team;
    if (currentTeam == targetTeam) return;

    // 더미 모드
    if (_isDummyMode) {
      ref
          .read(waitingRoomParticipantsProvider.notifier)
          .changeDummyTeam(_dummyMyId, targetTeam);
      return;
    }

    final gameId = int.tryParse(widget.sessionId);
    if (gameId == null) return;

    final loading = AppLoading.show(context, LoadingCategory.changeTeam);

    try {
      await ref.readFuture(
        changeTeamProvider(gameId, targetTeam: targetTeam).future,
      );
      await loading.close();
      // close()의 최소 표시 대기 동안 대기실이 dispose될 수 있어(KICKED/GAME_START 등
      // 웹소켓 이벤트가 화면을 날림) ref 사용 전 mounted 확인
      if (!mounted) return;
      // 서버 TEAM_CHANGED 이벤트를 기다리지 않고 먼저 반영한다(도착 시 같은 값으로 덮음).
      // 역할 테마는 이 참가 정보에서 파생되므로 여기만 갱신하면 따라온다.
      ref.read(gameParticipantProvider.notifier).setTeam(targetTeam);
    } on DioException catch (e) {
      await loading.close();
      if (!mounted) return;
      await _handleApiErrorOrNotParticipating(e);
    } finally {
      // 안전망: 위에서 처리하지 못한 예외 타입으로 인해 close()가 호출되지
      // 않는 경로를 막는다. close()는 멱등이므로 정상 경로에는 영향 없음.
      await loading.close();
    }
  }

  /// 방장이 시작 버튼을 누르면 한 번 더 묻는다.
  ///
  /// 준비 단계가 없어져(#661) 방장 손가락 하나로 모두가 게임 화면으로 넘어가므로, 실수로
  /// 시작하지 않게 확인창을 둔다. 두 팀 캐릭터와 인원을 보여 줘 마지막으로 훑어볼 거리를 주고,
  /// 확인하면 기다림 없이 바로 시작한다.
  ///
  /// 쓸 티켓이 둘 이상이면 여기서 고른다(#818). 고르지 않으면 [TicketType] 순서의 첫 티켓이다.
  Future<void> _confirmStartGame() async {
    final isDark = ref.read(roleThemeProvider);
    final l10n = AppLocalizations.of(context);
    var confirmed = false;
    TicketType? picked;
    TicketType? ticket;
    // 고르는 중에 하나만 남아도 목록을 접지 않는다. 남은 티켓을 말없이 쓰게 된다
    var showsChoices = false;
    await AppDialog.show<void>(
      context: context,
      isDarkMode: isDark,
      title: l10n.dialogStartGameTitle,
      // 확인창이 떠 있는 동안 누가 들어오거나 나가도 인원이 맞게 보이도록 상태를 계속 구독한다.
      // 시작 가부는 서버가 다시 판단하므로, 그 사이 팀이 비면 기존 팀 구성 오류 안내가 뜬다.
      customContent: StatefulBuilder(
        builder: (context, setDialogState) => Consumer(
          builder: (context, ref, _) {
            final participantsState = ref.watch(
              waitingRoomParticipantsProvider,
            );
            final mode =
                ref.read(gameParticipantProvider)?.gameMode ??
                GameMode.copsAndRobbers;
            // 팀은 시작할 때 뽑는다. 로비 팀 값 대신 시작 좀비 수로 나눈다.
            final total = participantsState.participants.length;
            final zombies = mode.assignsTeamsAtStart
                ? _watchStartChaserCount(ref).clamp(0, total)
                : null;
            final usable = _watchUsableTickets(ref);
            // 내 맛보기가 있는데 못 쓰면 누구 때문인지 목록에서 알려 준다
            final missingTrials = _hasMyTrial(participantsState)
                ? participantsState.missingTrialCount
                : 0;
            showsChoices =
                showsChoices ||
                usable.length > 1 ||
                (usable.isNotEmpty && missingTrials > 0);
            ticket = usable.contains(picked) ? picked : usable.firstOrNull;
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                StartGameTeamPreview(
                  policeCount:
                      zombies ??
                      participantsState.byTeam(GameTeam.police).length,
                  robberCount: zombies != null
                      ? total - zombies
                      : participantsState.byTeam(GameTeam.robber).length,
                  isDarkMode: isDark,
                  gameMode: mode,
                ),
                StartTicketPicker(
                  usable: usable,
                  showsChoices: showsChoices,
                  selected: ticket,
                  missingAdTickets: _ticketPolicy == TicketPolicy.ad
                      ? participantsState.missingTicketCount
                      : 0,
                  missingTrials: missingTrials,
                  trialMinutes: _watchTrialMinutes(ref),
                  onSelected: (type) => setDialogState(() => picked = type),
                  isDarkMode: isDark,
                ),
              ],
            );
          },
        ),
      ),
      cancelText: l10n.buttonClose,
      confirmText: l10n.buttonStartGame,
      onConfirm: () => confirmed = true,
    );
    // 확인창이 떠 있는 사이 방장이 넘어갔으면 시작 요청을 보내지 않는다(서버도 NOT_HOST 로 막는다)
    if (!confirmed || !mounted) return;
    if (ref.read(gameParticipantProvider)?.isHost != true) return;
    await _startGame(ticket);
  }

  /// 게임 시작 (방장 전용)
  Future<void> _startGame(TicketType? ticket) async {
    if (_isDummyMode) {
      if (mounted) {
        context.go(
          '${RoutePaths.gameWithId('1')}?team=POLICE&pid=$_dummyMyId&dummy=true',
        );
      }
      return;
    }

    final gameId = int.tryParse(widget.sessionId);
    if (gameId == null) return;

    final loading = AppLoading.show(context, LoadingCategory.startGame);

    try {
      await _requestStart(gameId, ticket);
      await loading.close();
    } on DioException catch (e) {
      await loading.close();
      if (!mounted) return;
      if (_isTicketRequired(e)) {
        // 이 폰이 아는 장수가 옛 값일 수 있다 (다른 폰에서 이미 씀)
        ref.invalidate(ticketBalanceProvider);
        final l10n = AppLocalizations.of(context);
        await AppDialog.show<void>(
          context: context,
          title: l10n.ticketRequiredTitle,
          message:
              ticket != TicketType.premium && _ticketPolicy == TicketPolicy.ad
              ? l10n.ticketRequiredLobby
              : null,
          isDarkMode: ref.read(roleThemeProvider),
        );
        return;
      }
      await _handleApiErrorOrNotParticipating(e);
    } finally {
      // 안전망: 위에서 처리하지 못한 예외 타입으로 인해 close()가 호출되지
      // 않는 경로를 막는다. close()는 멱등이므로 정상 경로에는 영향 없음.
      await loading.close();
    }
  }

  /// 시작 요청. 프리미엄이 필요한 방에서 티켓이 없으면 이번 판만 통과를 청하고 다시 보낸다.
  ///
  /// 아직 티켓을 팔지 않아 방장이 살 방법이 없기 때문이다. 먼저 시작해 보는 이유는 이미 가진
  /// 프리미엄 티켓이 있으면 서버가 그것을 쓰게 하려는 것이다. 방장이 티켓을 골랐는데 거절되면
  /// 통과를 청하지 않는다. 고른 티켓이 이미 쓰인 것이라 다시 고르게 한다.
  Future<void> _requestStart(int gameId, TicketType? ticket) async {
    try {
      await ref.readFuture(
        startGameProvider(gameId, ticketType: ticket).future,
      );
    } on DioException catch (e) {
      if (!mounted || !_isTicketRequired(e)) rethrow;
      // 방에 들어온 뒤 티켓 차감이 켜졌을 수 있어 정책부터 다시 받는다
      await ref
          .read(waitingRoomParticipantsProvider.notifier)
          .refreshTickets(gameId);
      if (!mounted || ticket != null || _ticketPolicy != TicketPolicy.premium) {
        rethrow;
      }
      await ref.read(sessionRemoteDataSourceProvider).requestTicketWaiver(
        gameId,
        {'reason': 'STORE_NOT_READY'},
      );
      if (!mounted) return;
      // 실패한 요청의 결과가 남아 있으면 다시 보내지 않고 그 오류를 돌려준다
      ref.invalidate(startGameProvider(gameId));
      await ref.readFuture(startGameProvider(gameId).future);
    }
  }

  bool _isTicketRequired(DioException e) =>
      DioExceptionHandler.handle(e).code == 'TICKET_REQUIRED';

  TicketPolicy get _ticketPolicy =>
      ref.read(gameParticipantProvider)?.ticketPolicy ?? TicketPolicy.none;

  /// 방장이 지금 쓸 수 있는 티켓. 티켓이 필요 없는 방이면 비어 있다 (#818)
  List<TicketType> _watchUsableTickets(WidgetRef ref) {
    final policy =
        ref.watch(gameParticipantProvider)?.ticketPolicy ?? TicketPolicy.none;
    if (policy == TicketPolicy.none) return const [];
    final balance = ref.watch(ticketBalanceProvider).value;
    final room = ref.watch(waitingRoomParticipantsProvider);
    return [
      if (policy == TicketPolicy.ad && room.missingTicketCount == 0)
        TicketType.ad,
      if ((balance?.count ?? 0) > 0) TicketType.premium,
      // 한 명이라도 없으면 아무도 쓰지 않는다
      if (room.missingTrialCount == 0) TicketType.trial,
    ];
  }

  bool _hasMyTrial(WaitingRoomParticipantsState room) {
    final myId = ref.read(gameParticipantProvider)?.participantId;
    return room.participants.any(
      (p) => p.participantId == myId && p.trialReady == true,
    );
  }

  /// 맛보기로 시작하면 하게 될 게임 시간(분)
  int _watchTrialMinutes(WidgetRef ref) {
    final gameId = int.tryParse(widget.sessionId);
    final round = gameId == null
        ? null
        : ref
              .watch(fetchGameSettingsProvider(gameId))
              .value
              ?.roundDurationMinutes;
    return min(round ?? TicketType.trialMaxMinutes, TicketType.trialMaxMinutes);
  }

  /// 방 나가기 확인 다이얼로그
  Future<void> _confirmLeaveRoom() async {
    final isDark = ref.read(roleThemeProvider);
    final l10n = AppLocalizations.of(context);
    final confirmed = await AppDialog.confirm(
      context: context,
      isDarkMode: isDark,
      title: l10n.dialogLeaveRoomTitle,
      message: l10n.dialogLeaveRoomMessage,
      confirmText: l10n.buttonLeave,
      isDestructive: true,
      confirmTextColor: AppColors.white,
    );
    if (confirmed != true || !mounted) return;
    await _leaveRoom();
  }

  /// 방 나가기
  Future<void> _leaveRoom() async {
    // ① REST API 퇴장 먼저 시도
    final gameId = int.tryParse(widget.sessionId);
    if (gameId != null) {
      try {
        await ref.readFuture(leaveGameProvider(gameId).future);
      } on DioException catch (e) {
        if (!mounted) return;
        final l10n = AppLocalizations.of(context);
        // 백엔드 한국어 detail 대신 i18n 메시지 사용 (errorCode 기반)
        final ex = DioExceptionHandler.handle(e);
        AppSnackbar.show(
          context,
          message: l10n.errorByException(ex),
          backgroundColor: AppColors.red,
        );
        return;
      }
    }

    // ② API 성공 후 STOMP 끊기 + 상태 초기화 + 홈 이동
    if (!mounted) return;
    _lobbyEventSub?.close();
    _lobbyEventSub = null;
    ref.read(lobbyProvider.notifier).disconnectLobby();
    _goHomeClearingSession();
  }

  /// 이 앱이 모르는 모드의 방 — 로비 연결을 끊고 업데이트 안내로 보낸다.
  /// 입장 때 설정 조회와 대기 중 MODE_UPDATED 두 경로가 함께 부른다.
  void _exitToForceUpdate() {
    if (_isExitingToForceUpdate || _isDisposed || !mounted) return;
    _isExitingToForceUpdate = true;
    _lobbyEventSub?.close();
    _lobbyEventSub = null;
    ref.read(lobbyProvider.notifier).disconnectLobby();
    context.go(RoutePaths.forceUpdate);
  }

  /// 현재 방의 모드. 서버 에러 문구의 술래·경찰 표기에 쓴다.
  GameMode get _roomMode =>
      ref.read(gameParticipantProvider)?.gameMode ?? GameMode.copsAndRobbers;

  /// 방에 처음 들어왔을 때 튜토리얼을 한 번 띄운다. 초대코드 창이 닫힌 뒤에 부른다.
  Future<void> _openTutorialOnce() async {
    if (_isDisposed || !mounted) return;
    final isEventGame = ref.read(gameParticipantProvider)?.isEventGame ?? false;
    final mode =
        ref.read(gameParticipantProvider)?.gameMode ?? GameMode.copsAndRobbers;
    final shouldOpen = await _tutorialAutoOpen.shouldOpen(
      mode.tutorialMode,
      isEventGame: isEventGame,
      isTopRoute: () => mounted && (ModalRoute.of(context)?.isCurrent ?? false),
    );
    if (!shouldOpen || _isDisposed || !mounted) return;
    context.push(RoutePaths.gameTutorialWithId(widget.sessionId), extra: mode);
  }

  /// 앱바 ⓘ. 일반 게임은 튜토리얼을 다시 보여 주고, 이벤트 게임은 규칙 창을 유지한다.
  /// 방 정보를 읽기 전에는 이벤트 게임인지 모르므로 규칙 창을 연다.
  void _onInfoPressed() {
    final participant = ref.read(gameParticipantProvider);
    if (participant == null || participant.isEventGame) {
      _showGameRulesDialog();
      return;
    }
    _tutorialAutoOpen.markOpened();
    context.push(
      RoutePaths.gameTutorialWithId(widget.sessionId),
      extra: participant.gameMode,
    );
  }

  /// 게임 규칙 다이얼로그
  void _showGameRulesDialog() {
    final interval = ref
        .read(gameParticipantProvider)
        ?.locationRevealIntervalMinutes;
    final isDark = ref.read(roleThemeProvider);
    GameRulesContent.showAsDialog(
      context,
      isDarkMode: isDark,
      locationRevealIntervalMinutes: interval,
      gameMode:
          ref.read(gameParticipantProvider)?.gameMode ??
          GameMode.copsAndRobbers,
    );
  }

  /// 초대코드 모달 (방 생성 직후 표시)
  Future<void> _showInviteCodeDialog() async {
    final code = _inviteCode!;
    final isDark = ref.read(roleThemeProvider);
    final l10n = AppLocalizations.of(context);

    await AppDialog.show<void>(
      context: context,
      isDarkMode: isDark,
      title: l10n.dialogInviteCodeCreatedTitle,
      message: l10n.dialogInviteCodeShareMessage,
      customContent: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // QR 코드 이미지
          // 딥링크 URL 인코딩 (share_util 의 공유 버튼과 동일 형식).
          // 앱 내 QR 스캐너는 URL 뒤 초대코드를 파싱해 입장하고, 일반 카메라로
          // 촬영하면 딥링크로 앱이 실행돼 자동 참가한다.
          ClipRRect(
            borderRadius: AppRadius.xxlarge,
            child: QrImageView(
              data: buildInviteDeeplink(code),
              version: QrVersions.auto,
              size: 220.w,
              backgroundColor: isDark ? AppColors.white : AppColors.black100,
            ),
          ),
          SizedBox(height: AppSpacing.vertical12),
          // 초대코드 + 복사 아이콘
          GestureDetector(
            onTap: () async {
              VibrationService.instance().buttonTap();
              await Clipboard.setData(ClipboardData(text: code));
              if (!mounted) return;
              AppSnackbar.show(
                context,
                message: l10n.messageCodeCopied,
                iconPath: AppIcons.copy,
              );
            },
            behavior: HitTestBehavior.opaque,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  code,
                  style: isDark
                      ? AppTextStyles.robberLabel.copyWith(
                          color: AppColors.white,
                        )
                      : AppTextStyles.label_16.copyWith(color: AppColors.black),
                ),
                SizedBox(width: AppSpacing.horizontal4),
                SvgPicture.asset(
                  AppIcons.copy,
                  width: 20.w,
                  height: 20.w,
                  colorFilter: ColorFilter.mode(
                    isDark ? AppColors.black500 : AppColors.black300,
                    BlendMode.srcIn,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      cancelText: l10n.buttonClose,
      confirmText: l10n.buttonShare,
      onConfirm: () {
        shareInviteCode(
          code,
          byMode(
            _roomMode,
            classic: l10n.shareInviteMessage(code),
            tag: l10n.shareInviteMessageTag(code),
            zombie: l10n.shareInviteMessageZombie(code),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // 대기 중 방장이 이 앱이 모르는 모드로 바꾸면 규칙을 그릴 수 없다
    ref.listen(gameParticipantProvider.select((i) => i?.gameMode), (_, mode) {
      if (mode != null && !mode.isSupported) _exitToForceUpdate();
    });
    final participantsState = ref.watch(waitingRoomParticipantsProvider);
    final participantInfo = ref.watch(gameParticipantProvider);
    final isHost = participantInfo?.isHost ?? false;
    final isDark = ref.watch(roleThemeProvider);
    final isZombieRoom = participantInfo?.gameMode.assignsTeamsAtStart ?? false;
    final startChaserCount = _watchStartChaserCount(ref);

    final usesAdTickets = participantInfo?.ticketPolicy == TicketPolicy.ad;
    final canUseTrial = _watchUsableTickets(ref).contains(TicketType.trial);
    // 모두 맛보기로 시작할 수 있으면 티켓 없는 사람이 시작을 막지 않는다
    final showsMissing = usesAdTickets && !canUseTrial;

    final policeMembers = participantsState.byTeam(GameTeam.police);
    final robberMembers = participantsState.byTeam(GameTeam.robber);

    // 위치 권한 미허용 → 다이얼로그가 표시되는 동안 빈 화면
    if (_isLocationPermissionDenied) {
      return Scaffold(
        backgroundColor: isDark ? AppColors.black900 : AppColors.white,
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: isDark ? AppColors.black900 : AppColors.white,
      appBar: _buildAppBar(isDark),
      // [DEBUG] 개발자 도구 버튼 — release에서는 kDebugMode=false로 dead-code 제거
      floatingActionButton: kDebugMode
          ? FloatingActionButton(
              heroTag: 'waiting_room_debug',
              mini: true,
              backgroundColor: AppColors.black.withValues(alpha: 0.7),
              foregroundColor: AppColors.white,
              onPressed: _showDebugMenu,
              child: const Icon(Icons.bug_report),
            )
          : null,
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            // 팀 섹션 (스크롤 가능)
            Expanded(
              child: participantsState.participants.isEmpty
                  ? ShimmerParticipantSkeleton(isDarkMode: isDark)
                  : isZombieRoom
                  ? SingleChildScrollView(
                      child: ZombieLobbySections(
                        members: participantsState.participants,
                        startChaserCount: startChaserCount,
                        showTicketStatus: showsMissing,
                        hostParticipantId: participantsState.hostParticipantId,
                        myParticipantId: participantInfo?.participantId,
                        // 방장만 다른 참가자 탭 시 강퇴 다이얼로그 표시
                        onMemberTap: isHost
                            ? (member) {
                                if (member.participantId ==
                                    participantInfo?.participantId) {
                                  return;
                                }
                                _showKickDialog(member);
                              }
                            : null,
                      ),
                    )
                  : SingleChildScrollView(
                      child: Column(
                        children: [
                          // 경찰팀
                          TeamSection(
                            showTicketStatus: showsMissing,
                            team: GameTeam.police,
                            members: policeMembers,
                            isExpanded: _isPoliceExpanded,
                            onToggle: () => setState(
                              () => _isPoliceExpanded = !_isPoliceExpanded,
                            ),
                            hostParticipantId:
                                participantsState.hostParticipantId,
                            myParticipantId: participantInfo?.participantId,
                            currentUserTeam: participantInfo?.team,
                            gameMode:
                                participantInfo?.gameMode ??
                                GameMode.copsAndRobbers,
                            onAddSlotTap: () => _changeTeam(GameTeam.police),
                            // 방장만 다른 참가자 탭 시 강퇴 다이얼로그 표시
                            onMemberTap: isHost
                                ? (member) {
                                    final myPid =
                                        participantInfo?.participantId;
                                    if (member.participantId == myPid) return;
                                    _showKickDialog(member);
                                  }
                                : null,
                            isDarkMode: isDark,
                          ),
                          // 구분선
                          Padding(
                            padding: AppPadding.horizontal20,
                            child: SolidDivider(
                              color: isDark
                                  ? AppColors.black800
                                  : AppColors.black100,
                            ),
                          ),
                          // 도둑팀
                          TeamSection(
                            showTicketStatus: showsMissing,
                            team: GameTeam.robber,
                            members: robberMembers,
                            isExpanded: _isRobberExpanded,
                            onToggle: () => setState(
                              () => _isRobberExpanded = !_isRobberExpanded,
                            ),
                            hostParticipantId:
                                participantsState.hostParticipantId,
                            myParticipantId: participantInfo?.participantId,
                            currentUserTeam: participantInfo?.team,
                            gameMode:
                                participantInfo?.gameMode ??
                                GameMode.copsAndRobbers,
                            onAddSlotTap: () => _changeTeam(GameTeam.robber),
                            // 방장만 다른 참가자 탭 시 강퇴 다이얼로그 표시
                            onMemberTap: isHost
                                ? (member) {
                                    final myPid =
                                        participantInfo?.participantId;
                                    if (member.participantId == myPid) return;
                                    _showKickDialog(member);
                                  }
                                : null,
                            isDarkMode: isDark,
                          ),
                        ],
                      ),
                    ),
            ),

            // 하단 자리 (방장은 게임 시작 버튼, 참가자는 빈자리)
            SafeArea(
              top: false,
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.horizontal20,
                  AppSpacing.vertical12,
                  AppSpacing.horizontal20,
                  AppSpacing.vertical20,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (usesAdTickets) ...[
                      TicketBar(
                        gameId: int.parse(widget.sessionId),
                        ready: !participantsState.participants.any(
                          (p) =>
                              p.participantId ==
                                  participantInfo?.participantId &&
                              p.ticketReady == false,
                        ),
                        canShowAd: () => !_isGameStarting,
                        trialMinutes: canUseTrial
                            ? _watchTrialMinutes(ref)
                            : null,
                        isDarkMode: isDark,
                      ),
                      SizedBox(height: AppSpacing.vertical12),
                    ],
                    _buildBottomButton(isHost, isDark),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(bool isDark) {
    return AppBar(
      leadingWidth: 62.w,
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      leading: Padding(
        padding: EdgeInsets.only(left: 18.w),
        child: FlatIconButton(
          assetPath: AppIcons.gameOut,
          iconColor: isDark ? AppColors.black200 : AppColors.black500,
          onPressed: _confirmLeaveRoom,
        ),
      ),
      title: _inviteCode != null
          ? GestureDetector(
              onTap: _showInviteCodeDialog,
              child: IntrinsicWidth(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _inviteCode!,
                      style: isDark
                          ? AppTextStyles.robberHeading.copyWith(
                              color: AppColors.white,
                            )
                          : AppTextStyles.heading_20.copyWith(
                              color: AppColors.black,
                            ),
                    ),
                    SizedBox(height: 2.h),
                    Container(
                      width: double.infinity,
                      height: 2.h,
                      color: isDark ? AppColors.white : AppColors.black,
                    ),
                  ],
                ),
              ),
            )
          : null,
      actions: [
        FlatIconButton(
          assetPath: AppIcons.info,
          alignment: Alignment.centerRight,
          iconColor: isDark ? AppColors.black200 : AppColors.black500,
          onPressed: _onInfoPressed,
        ),
        FlatIconButton(
          assetPath: AppIcons.setting2,
          iconColor: isDark ? AppColors.black200 : AppColors.black500,
          onPressed: () =>
              context.push(RoutePaths.gameSettingsWithId(widget.sessionId)),
        ),
        SizedBox(width: 12.w),
      ],
    );
  }

  /// 좀비 방에서 시작 버튼이 꺼진 이유. 목록을 아직 못 받았거나 좀비 방이 아니면 null.
  String? _zombieStartBlockedReason(AppLocalizations l10n) {
    if (!_roomMode.assignsTeamsAtStart) return null;
    final total = ref
        .watch(waitingRoomParticipantsProvider)
        .participants
        .length;
    if (total == 0) return null;
    if (total < 2) return l10n.errorCodeInvalidTeamCompositionZombie;
    // 인원은 맞고 티켓 때문에 막힌 경우
    if (_watchStartChaserCount(ref) < total) return null;
    // 2명 이상인데 못 시작하면 시작 좀비 수가 인원 이상이다
    return l10n.warnStartZombieRange(total - 1);
  }

  Widget _buildBottomButton(bool isHost, bool isDark) {
    final l10n = AppLocalizations.of(context);
    if (isHost) {
      final isEvent = ref.watch(gameParticipantProvider)?.isEventGame ?? false;
      // 서버와 같은 시작 조건(경찰·도둑 각 1명 이상)이 아니면 꺼 둔다. 혼자일 때와
      // 모두 한 팀일 때가 여기에 걸린다. 실제 시작 가부는 서버가 다시 판단한다.
      final policy =
          ref.watch(gameParticipantProvider)?.ticketPolicy ?? TicketPolicy.none;
      final participants = ref.watch(waitingRoomParticipantsProvider);
      final missingTickets = policy == TicketPolicy.ad
          ? participants.missingTicketCount
          : 0;
      final canStart = participants.canStart(
        ticketPolicy: policy,
        hasOtherTicket: _watchUsableTickets(ref).isNotEmpty,
        isEventGame: isEvent,
        gameMode: _roomMode,
        startChaserCount: _watchStartChaserCount(ref),
      );

      final button = AppButton(
        text: l10n.buttonStartGame,
        onPressed: canStart ? _confirmStartGame : null,
        backgroundColor: isDark ? AppColors.green : AppColors.blue,
        foregroundColor: isDark ? AppColors.black : AppColors.white,
        disabledBackgroundColor: isDark
            ? AppColors.black800
            : AppColors.black200,
        disabledForegroundColor: isDark ? AppColors.green : AppColors.black400,
        textStyle: isDark ? AppTextStyles.robberLabel : null,
      );
      final reason = canStart
          ? null
          : _zombieStartBlockedReason(l10n) ??
                (missingTickets > 0
                    ? l10n.ticketStartBlocked(missingTickets)
                    : null);
      if (reason == null) return button;
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            reason,
            textAlign: TextAlign.center,
            style: AppTextStyles.paragraph_14.copyWith(
              color: AppColors.black600,
            ),
          ),
          SizedBox(height: AppSpacing.vertical12),
          button,
        ],
      );
    }

    // 참가자 화면은 준비 버튼 자리를 비운다(#661 피그마 9085:24787). 높이는 버튼과 같게 잡아
    // 방장이 바뀌어 버튼이 생기고 사라져도 목록이 들썩이지 않게 한다.
    return SizedBox(height: 56.h);
  }
}
