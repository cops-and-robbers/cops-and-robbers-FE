import 'dart:async';
import 'dart:io' show Platform;
import 'dart:math' as math;

import 'package:cops_and_robbers/core/utils/read_future.dart';

import 'package:app_settings/app_settings.dart';
import 'package:clock/clock.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/loading/app_loading.dart';
import '../../../../core/widgets/map/app_map.dart';
import '../../../../core/widgets/map/satellite_toggle_button.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/character_assets.dart';
import '../../../../core/constants/chat_constants.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/network/api_error_response.dart';
import '../../../../core/network/connectivity_service.dart';
import '../../../../core/utils/iso_timestamp_parser.dart';
import '../../../../core/utils/share_util.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/spacing_and_radius.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../../core/services/ads/ad_service.dart';
import '../../../../core/services/analytics/analytics_service.dart';
import '../../../../core/services/review/review_prompt_service.dart';
import '../../../../core/services/background/background_service.dart';
import '../../../../core/services/background/background_service_provider.dart';
import '../../../../core/services/server_clock.dart';
import '../../../../core/services/lifecycle/app_lifecycle_service.dart';
import '../../../../core/services/lifecycle/lifecycle_provider.dart';
import '../../../../core/services/location/device_location_service.dart';
import '../../../../core/services/permission/location_permission_messages.dart';
import '../../../../core/services/permission/location_permission_service.dart';
import '../../../../core/services/remote_config/remote_config_service.dart';
import '../../../../core/services/fcm/push_navigation_service.dart';
import '../../../../core/services/vibration_service.dart';
import '../../../../core/widgets/buttons/svg_icon_button.dart';
import '../../../../core/widgets/buttons/previous_button.dart';
import '../../../../core/widgets/dialogs/app_dialog.dart';
import '../../../../core/widgets/dialogs/reconnect_modal.dart';
import '../../../../core/widgets/navigation/app_top_bar.dart';
import '../../../../router/route_paths.dart';
import '../../../chat/presentation/providers/chat_notification_provider.dart';
import '../../../chat/presentation/providers/chat_provider.dart';
import '../../../chat/presentation/widgets/chat_overlay.dart';
import '../../../session/presentation/providers/game_participant_provider.dart';
import '../../../session/presentation/providers/session_provider.dart';
import '../../../session/presentation/widgets/game_rules_content.dart';
import '../../data/datasources/game_event_stomp_datasource.dart';
import '../../data/models/game_area_model.dart';
import '../../data/models/wanted_round_model.dart';
import '../../domain/entities/area_shape.dart';
import '../../domain/arrest_lock_visibility.dart';
import '../../domain/distance_send_policy.dart';
import '../../domain/location_send_policy.dart';
import '../../domain/vision_filter.dart';
import '../../domain/vision_radius_animator.dart';
import '../../domain/jail_escape_detector.dart';
import '../../domain/qr_payload.dart';
import '../../domain/revealed_split.dart';
import '../../domain/zone_exit_detector.dart';
import '../../domain/shrink_schedule.dart';
import '../../../session/data/models/game_settings_response.dart';
import '../../../session/data/models/in_game_participants_response.dart';
import '../helpers/shrink_controller.dart';
import '../../domain/shrink_animation_policy.dart';
import '../widgets/shrink_pulse_rings.dart';
import '../../domain/zone_warning_flow.dart';
import '../../data/datasources/zone_warning_local_datasource.dart';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/services/fcm/local_notifications_service.dart';
import '../../domain/ping_chat_policy.dart';
import '../../domain/game_menu_entries.dart';
import '../../../radio/domain/radio_rules.dart';
import '../../../radio/presentation/providers/radio_session_provider.dart';
import '../../../radio/presentation/widgets/radio_ptt_button.dart';
import '../../../radio/presentation/widgets/radio_speaker_pill.dart';
import '../../domain/zone_grid.dart';
import '../helpers/game_over_guard.dart';
import '../helpers/round_scope.dart';
import '../helpers/zone_exit_reconnect_policy.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../providers/chaser_positions_provider.dart';
import '../providers/game_area_provider.dart';
import '../../domain/event_evidence.dart';
import '../providers/event_evidence_provider.dart';
import '../providers/game_event_provider.dart';
import '../providers/lock_screen_status_controller.dart';
import '../providers/game_result_provider.dart';
import '../../../../core/widgets/buttons/my_location_button.dart';
import '../../../../core/widgets/snackbars/app_snackbar.dart';
import '../widgets/arrest_lock_overlay.dart';
import '../widgets/game_fab_menu.dart';
import '../widgets/game_over_intro_modal.dart';
import '../widgets/wanted_result_view.dart';
import '../widgets/wanted_round_scene.dart';
import '../widgets/game_over_result_dialog.dart';
import '../widgets/qr_display_dialog.dart';
import '../widgets/qr_scanner_page.dart';
import '../widgets/game_timer_text.dart';
import '../../domain/entities/ping.dart';
import '../providers/ping_provider.dart';
import '../providers/player_game_record_provider.dart';
import '../widgets/google_map_view.dart';
import '../widgets/jail_bars_overlay.dart';
import '../widgets/participant_overlay.dart';
import '../widgets/ping_selection_card.dart';
import '../widgets/marquee_alert_banner.dart';
import '../widgets/police_start_countdown.dart';
import '../widgets/zone_exit_banner.dart';
import '../widgets/zone_exit_vignette.dart';
import '../../../../core/services/storage/game_rules_hint_prefs.dart';
import '../../../../core/widgets/dialogs/dialog_animation.dart';
import '../../domain/start_flow.dart';
import '../../domain/wanted_zone.dart';
import '../helpers/start_intro_controller.dart';
import '../widgets/start/band_transition.dart';
import '../widgets/start/chase_scene.dart';
import '../widgets/start/dispatch_countdown.dart';
import '../widgets/start/chase_scene_rules.dart';
import '../widgets/start/start_banners.dart';
import '../widgets/infection_alarm.dart';
import '../widgets/infection_glitch.dart';
import '../widgets/vision_shade.dart';

import 'package:cops_and_robbers/core/constants/game_config.dart';
import 'package:cops_and_robbers/core/constants/game_event_messages.dart';
import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/core/constants/game_status.dart';
import 'package:cops_and_robbers/core/constants/game_team.dart';
import 'package:cops_and_robbers/core/i18n/role_names.dart';
import 'package:cops_and_robbers/core/constants/participant_status.dart';

import '../../../../core/constants/dev_flags.dart';
import '../../../../core/constants/game_result_reason.dart';
import '../widgets/event_arrest_success_dialog.dart';
import '../widgets/event_result_board.dart';

/// 인게임 지도 화면
///
/// 게임 진행 중 사용되는 메인 화면
class GamePage extends ConsumerStatefulWidget {
  const GamePage({
    required this.sessionId,
    required this.team,
    required this.participantId,
    this.isDummy = false,
    super.key,
  });

  /// 게임 세션 ID
  final String sessionId;

  /// 플레이어 팀 ('POLICE' 또는 'ROBBER')
  final String team;

  /// 플레이어 참가자 ID
  final int participantId;

  /// 더미 모드 (서버 미연동 시 UI 테스트용)
  final bool isDummy;

  @override
  ConsumerState<GamePage> createState() => _GamePageState();
}

class _GamePageState extends ConsumerState<GamePage>
    with WidgetsBindingObserver, TickerProviderStateMixin {
  final _googleMapKey = GlobalKey<GoogleMapViewState>();

  /// 게임 화면 본문. 감염 지직거림이 도는 동안 한 겹 감싸여도 아래 상태가 그대로 남게 고정한다.
  final _bodyKey = GlobalKey();

  /// 감염되는 순간 본문 전체를 한 번 지직거린다 (역할 공개와 같은 효과·길이)
  late final AnimationController _infectionGlitch = AnimationController(
    vsync: this,
    duration: RoleBanner.infectionGlitchDuration,
  );

  /// 지직거림과 함께 역할 공개 때와 같은 감염 경보(사이렌·경고 띠)를 게임 화면 위에 한 번 울린다
  late final AnimationController _infectionAlarm = AnimationController(
    vsync: this,
    duration: InfectionAlarm.duration,
  );

  bool _gameOverDialogShown = false;
  // 결과 다이얼로그 버튼 연타 가드 — 라우팅·Analytics 중복 기록 방지
  bool _exitTriggered = false;

  /// 이 판을 나갈 때 전면 광고 대신 스토어 리뷰 창을 띄운다 (#706)
  bool _reviewDue = false;

  /// 능동 중도 퇴장 진행 중 — 자기 몰수 GAME_OVER 모달/resume 라우팅 차단 + 연타 방지
  bool _isLeaving = false;

  bool _isCheckingGameStatus = false;
  bool _isLocationPermissionDenied = false;
  bool _isLocationFocused = false;
  bool _isProgrammaticMove = false;

  /// 좌표 격자 (#636) — 게임마다 꺼진 상태로 시작, 구역이 로드되면 계산해 둔다
  bool _showGrid = false;
  ZoneGrid? _zoneGrid;
  final _pingChatPolicy = PingChatPolicy();

  /// dispose()에서 ref 사용 불가이므로 사전에 저장
  ChatNotifier? _chatNotifier;
  GameEventNotifier? _gameEventNotifier;
  GameEventStompDatasource? _gameEventDatasource;

  /// dispose() + 재진입 가드에서 사용하기 위해 사전에 저장
  /// keepAlive provider이므로 게임 화면 dispose 이후에도 인스턴스 유효.
  /// initState에서 동기 할당 (post-frame 이전 dispose 시 LateInitializationError 방지)
  late final BackgroundService _backgroundService;

  /// 무전을 시작한 경우만 — dispose 중에는 ref를 못 써서 잡아 둔다
  RadioSession? _radioSession;

  /// 무전을 켠 순간부터 세션을 붙잡아 둔다 — build의 watch는 다음 프레임에야 붙어서,
  /// 그 사이 지켜보는 곳이 없으면 autoDispose가 방금 켠 세션을 버리고 꺼진 새 세션이 화면에 붙는다
  ProviderSubscription<RadioSessionState>? _radioKeepAlive;

  /// 현상수배에서 채팅을 붙잡아 둔다 — 수배범 화면에는 채팅을 보는 위젯이 없어 autoDispose가
  /// 받은 메시지까지 버린다
  ProviderSubscription<ChatState>? _chatKeepAlive;

  /// dispose 이후 ref 무효화 대비, 사전에 저장한 내 기록 notifier.
  late final PlayerGameRecordNotifier _recordNotifier;

  StreamSubscription<Position>? _locationSubscription;

  /// 네트워크 종류가 바뀌면 게임 소켓을 새로 붙인다
  StreamSubscription<void>? _networkSubscription;
  Position? _lastSentPosition;
  DateTime? _lastSentTime;

  /// 1판에 들어왔을 때의 게임 시작 시각 (현상수배). 판마다 덮이는 참가 정보와 따로 둔다
  DateTime? _wantedGameStartedAt;

  /// 현상수배: 마지막 GPS 측정값과 2초 전송 타이머. 판이 바뀌어도 이어지므로 [_round]에 두지 않는다
  Position? _lastFix;

  /// 측정 시각을 실어 보낸 마지막 측정값의 시각
  DateTime? _sentFixAt;
  Timer? _wantedUploadTimer;

  /// 좀비 모드 시야 — 마지막 GPS 위치. 마지막으로 그린 마커(`_round.lastVision`)와
  /// 결과가 같으면 다시 그리지 않는다(다시 그리면 깜빡임 연출이 돈다).
  GeoPoint? _myPosition;

  /// 좀비 모드 시야 안개의 서버 반경 애니메이션 (#754). 화면 반경은 여기에 구역 비율을 곱한다
  final _visionAnimator = VisionRadiusAnimator();
  Timer? _visionTimer;

  /// 시야 반경을 마지막으로 고른 팀 — 바뀌면(내가 감염됨) 애니메이션 없이 새 팀 반경으로
  String? _visionTeam;

  /// 내가 감염된 뒤 이 시각까지 오는 반경은 애니메이션 없이 바로 바꾼다.
  /// 팀(ARREST)이 먼저 바뀌고 새 반경(GET /state)은 조금 뒤에 오기 때문이다
  DateTime? _visionSnapUntil;
  static const _visionSnapWindow = Duration(seconds: 3);
  DateTime? _lastDistanceSentTime;
  double? _lastSentDistanceMeters;

  /// 더미 모드 전용 타이머 시작 시각
  DateTime? _dummyStartTime;

  /// 지금 판의 값과 타이머. 판이 바뀌면 통째로 갈아 끼우므로 final이 아니다.
  late RoundScope _round = _newRound();

  RoundScope _newRound() => RoundScope(
    zoneExitDetector: ZoneExitDetector(
      onExitZone: () {
        if (_isReconnectModalShown) {
          // 재연결 모달 중 이탈 → 모달 닫힘 후 재평가(_processPendingZoneExit)
          _round.pendingZoneExit = true;
          return;
        }
        _onZoneExited();
      },
      onEnterZone: () {
        // 구역 복귀 시 보류 플래그도 함께 초기화
        _round.pendingZoneExit = false;
        _onZoneEntered();
      },
    ),
  );

  ZoneWarningLocalDataSource? _warningStore;

  /// 체포 QR(스캐너·내 QR)이 열려 있는지 — 열려 있으면 축소 연출로 화면을 덮지 않는다 (#668)
  bool _isQrOpen = false;

  /// 열려 있는 QR 스캐너 화면
  Route<QrPayload>? _scannerRoute;

  /// [_setUpShrink] 세대 번호 — 겹쳐 돌면 마지막 호출만 남긴다
  int _shrinkGen = 0;

  /// 판 시간이 끝난 뒤 이미 가까이 있던 보안관이 QR을 찍을 수 있는 시간
  static const _graceDuration = Duration(seconds: 10);

  /// 현상수배가 처음 받은 방 설정. 최종 반경은 게임 중에 바뀌지 않는다 — 판마다 다시 받으면
  /// 통신이 나쁜 폰만 새 원과 경고가 빠진다
  GameSettingsResponse? _wantedSettings;

  /// 마지막으로 받은 내 위치 (축소로 밀려났는지 판단)
  Position? _lastZonePosition;

  /// 재연결 모달 표시 중 여부 (중복 표시 방지)
  bool _isReconnectModalShown = false;

  /// 게임 이벤트 STOMP 최초 연결 성공 여부
  /// (초기 연결 실패는 모달 대신 기존 에러 처리에 위임)
  bool _hasGameEventConnectedOnce = false;

  bool _isGameStateSyncing = false;
  bool _isGameStateSynchronized = false;
  int _gameStateSyncGeneration = 0;
  Timer? _gameStateSyncRetryTimer;

  /// 재연결 모달에 전달하는 현재 연결 상태 Notifier
  ValueNotifier<StompConnectionState>? _reconnectStateNotifier;

  int get _gameId => int.tryParse(widget.sessionId) ?? 0;

  /// 들어올 때 참가 정보를 라우트(서버) 팀으로 맞췄는지. 맞추기 전에는 라우트 값을 쓴다.
  /// 감염 감지는 이 값이 true인 뒤의 팀 변화만 본다 — 진입 맞춤을 감염으로 착각하지 않게.
  bool _teamSynced = false;

  /// 방 설정을 서버에서 한 번 받았는지 (현상수배가 들어오며 두 번 받지 않게)
  bool _settingsFetched = false;

  /// 마지막으로 본 참가 정보의 팀·모드. 나가면서 참가 정보가 비워진 뒤 화면이 내려가는 동안
  /// 라우트 팀(감염 전 생존자)·기본 모드로 한 프레임 뒤집혀 그려지지 않게 한다.
  ({String team, GameMode mode})? _lastSeen;

  /// 내 팀. 좀비 모드는 게임 중 팀이 바뀌므로(감염) 맞춘 뒤에는 참가 정보를 따른다.
  String get _team => _teamSynced
      ? (ref.read(gameParticipantProvider)?.team ??
            _lastSeen?.team ??
            widget.team)
      : widget.team;

  bool get _isDarkMode =>
      _gameMode.isDarkFor(isPolice: !GameTeam.isRobber(_team));

  /// 지금 내 역할로 채팅을 쓰는지. 좀비 방은 아무도, 현상수배는 보안관만 쓴다.
  bool get _allowsChat =>
      _gameMode.chatAllowedFor(isPolice: GameTeam.isPolice(_team));

  /// 방장이 무전을 켠 일반 게임의 경찰만 오른쪽 아래 채팅 자리에 무전 버튼을 둔다 (#697, #723)
  bool get _hasRadio {
    if (widget.isDummy) return false;
    final info = ref.read(gameParticipantProvider);
    return radioAvailable(
      isPolice: GameTeam.isPolice(_team),
      isEventGame: info?.isEventGame ?? false,
      isRadioEnabled: info?.radioEnabled ?? false,
      policeCount: ref.read(gameEventProvider).policeCount,
    );
  }

  /// 경찰 인원이 바뀌었다 — 둘 이상이 되면 무전을 켜고, 혼자 남으면 끈다 (#741).
  /// 좀비 모드는 첫 감염으로 좀비가 둘이 되는 순간 여기서 무전이 열린다.
  void _onPoliceCountChanged() {
    if (!mounted || _isLeaving) return;
    if (ref.read(gameEventProvider).isGameOver) return;
    final releaseAt = _round.policeReleaseAt;
    if (_hasRadio) {
      if (releaseAt != null) _startRadioIfAllowed(releaseAt);
    } else {
      _stopRadio();
    }
    setState(() {});
  }

  /// 무전 방에서 나온다. `stop()`은 첫 await 전에 방을 떼어 내므로 기다리지 않고 바로 다시 켜도 된다 —
  /// 기다리면 끊긴 방의 퇴장 응답(약 10초)에 묶인다.
  void _stopRadio() {
    unawaited(_radioSession?.stop());
    // 화면이 더는 지켜보지 않아 세션이 정리된다 — 낡은 참조를 남기지 않는다
    _radioSession = null;
    _radioKeepAlive?.close();
    _radioKeepAlive = null;
  }

  @override
  void initState() {
    super.initState();
    if (widget.isDummy) _dummyStartTime = DateTime.now();
    WidgetsBinding.instance.addObserver(this);
    // keepAlive 서비스 — 동기 할당해서 첫 프레임 전 dispose에도 안전.
    // ref.read는 initState에서 합법 (ref.watch만 금지).
    _backgroundService = ref.read(backgroundServiceProvider);
    _recordNotifier = ref.read(playerGameRecordProvider.notifier);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // 진입 경로 여러 곳이 서버 팀을 라우트에만 싣는다(대기방 복귀·스플래시·홈·딥링크).
      // 좀비 방은 참가 정보에 로비 팀이 남아 있으므로 여기서 한 번 라우트 값으로 맞춘다.
      if (!mounted) return;
      final participant = ref.read(gameParticipantProvider);
      if (participant != null && participant.team != widget.team) {
        ref.read(gameParticipantProvider.notifier).setTeam(widget.team);
      }
      // 맞출 것이 없어도 true로 둔다 — false로 남으면 감염돼도 라우트 팀에 고정된다
      setState(() => _teamSynced = true);
      // 게임 진입마다 내 기록 시작 — 앱이 죽었다 같은 라운드에 재진입하면 기기 파일에서
      // 복원하고, 다른 게임·다른 라운드면 초기화한다(앱 resume 시에는 initState 미실행 → 보존).
      // initState 본문에서 직접 호출하면 build 중 provider 수정 에러(Riverpod) —
      // 복원이 끝난 뒤 위치 스트림을 시작해야 새 점이 복원된 경로 뒤에 붙는다.
      if (!widget.isDummy) {
        // 같은 방의 다음 라운드는 gameId가 같아 서버 시작 시각으로 라운드를 가른다(#641).
        // 대기실 경유면 GAME_START로 이미 있고, 앱 재실행이면 설정 API로 먼저 채운다.
        await _initSettingsFromApiIfNeeded();
        final wanted = _gameMode == GameMode.wanted
            ? await _fetchWantedRound()
            : null;
        if (!mounted) return;
        final startedAt = IsoTimestampParser.parse(
          ref.read(gameParticipantProvider)?.gameStartTime,
        );
        if (wanted?.wantedRound == 1) _wantedGameStartedAt = startedAt;
        await _recordNotifier.begin(
          _gameId,
          // 현상수배의 시작 시각은 판마다 바뀌고 서버는 게임 시작 시각을 주지 않는다.
          // `방 판 번호 - 게임 판 번호`는 한 게임 안에서 같고 다음 게임이면 달라, 이 값으로 묶는다.
          // 분 간격으로 벌리는 것은 저장소가 2초 안의 차이를 같은 게임으로 보기 때문이다
          startedAt: wanted == null
              ? startedAt
              : DateTime.fromMillisecondsSinceEpoch(
                  (wanted.roundNumber - wanted.wantedRound) *
                      Duration.millisecondsPerMinute,
                ),
        );
      }
      if (!mounted) return;
      // 위치 권한 + STOMP 초기화 + participantInfo 로드를 끝까지 기다린 뒤
      // 재진입 가드를 호출해야 콜드 재시작 케이스에서 participantInfo.gameStartTime
      // 이 채워진 상태로 가드가 판정 가능.
      await _ensureLocationAndInit();
      if (!mounted) return;
      // 재진입 가드: 게임 도중 앱을 닫았다 다시 들어온 경우
      // GAME_START 이벤트를 못 받았어도 백그라운드 인프라를 강제 시작
      _ensureBackgroundInfrastructureForOngoingGame();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // 누른 채 전화가 오거나 앱이 내려가면 손을 뗀 것으로 본다 — 열린 마이크가 남으면 안 된다
    if (state != AppLifecycleState.resumed && _hasRadio) {
      ref.read(radioSessionProvider(_gameId).notifier).onAppPaused();
    }
    if (state == AppLifecycleState.resumed) {
      // 백그라운드에서 출동 시각이 지나 미뤄 둔 무전 입장을 지금 한다
      _radioSession?.onAppResumed();
      _checkLocationPermissionOnResume();
      // 일시정지 동안 지나간 축소는 연출 없이 지금 차수로 다시 그린다 (DEC-0149)
      _round.shrinkController?.recompute(animate: false);
      // 백그라운드에서 멈춰 있던 동안 출동 시각이 지났으면 타이머를 기다리지 않고 바로 닫는다
      final releaseAt = _round.policeReleaseAt;
      if (releaseAt != null && !clock.now().isBefore(releaseAt)) {
        _onPoliceReleased();
      } else if (releaseAt != null &&
          !clock.now().isBefore(releaseAt.subtract(dispatchOverlayLead))) {
        // 카운팅 구간에 돌아왔다 — 남은 숫자부터 센다
        _startDispatchCountdown();
      }
    }
  }

  /// 위치 권한 확인 후 게임 초기화
  ///
  /// 위치 권한이 없으면 권한 요청 다이얼로그를 표시하고,
  /// 허용될 때까지 게임 초기화(위치 스트림, STOMP 연결 등)를 보류합니다.
  Future<void> _ensureLocationAndInit() async {
    final canAccess = await LocationPermissionService.canAccessLocation();
    if (!mounted) return;

    if (canAccess) {
      await _initGameConnections();
      return;
    }

    // 권한 없음 → 상태 업데이트 + 다이얼로그 표시
    setState(() => _isLocationPermissionDenied = true);
    await _showLocationPermissionDialog();
  }

  /// 위치 권한 요청 다이얼로그
  ///
  /// 설정에서 권한을 허용하고 돌아오면 재확인 후 게임 초기화를 진행합니다.
  Future<void> _showLocationPermissionDialog() async {
    final serviceEnabled = await LocationPermissionService.isServiceEnabled();
    if (!mounted) return;

    final text = LocationPermissionMessages.getText(
      context: context,
      isServiceDisabled: !serviceEnabled,
      locationContext: LocationPermissionContext.game,
    );

    // 게임 중에는 나갈 수 없으므로 설정 이동 버튼만 제공
    AppDialog.show(
      context: context,
      title: text.title,
      message: text.message,
      confirmText: AppLocalizations.of(context).buttonGoToSettings,
      barrierDismissible: false,
      isDarkMode: _isDarkMode,
      onConfirm: () async {
        if (!serviceEnabled) {
          await LocationPermissionService.openLocationSettings();
        } else {
          await LocationPermissionService.openAppSettings();
        }
        if (mounted) await _ensureLocationAndInit();
      },
    );
  }

  /// 게임 연결 및 초기화 (위치 권한 확보 후 실행)
  ///
  /// STOMP 연결 시 `_fetchLastRobberLocations` 가드가 `participantInfo`의
  /// gameStartTime/chaserWait에 의존하므로, 반드시 설정 로드 후에
  /// STOMP 연결을 시작한다. 로비 경유 진입에서는 이미 설정이 있어 지연 없음.
  /// splash 재진입 시에만 settings API 1회 호출 비용이 발생한다.
  Future<void> _initGameConnections() async {
    if (_isLocationPermissionDenied) {
      setState(() => _isLocationPermissionDenied = false);
    }
    _connectChat();

    await _initSettingsFromApiIfNeeded();
    if (!mounted) return;

    // 이벤트 모드: 로컬 검거 집합 복원이 끝나야 재체포 차단/카운트/증거 인덱스가 정확하다.
    // 반드시 await — unawaited면 복원 전 QR 체포가 가능해 재체포/유실 위험(코드리뷰 P1).
    // (loadMyArrests는 union 병합이라 만약의 겹침에도 신규 검거를 잃지 않는다.)
    // 복원 실패(저장소 I/O 예외)가 게임 초기화 전체를 막지 않도록 비치명 처리한다.
    // 빈 집합으로 시작 — _persistMyArrests의 영속화 실패 비치명 처리와 동일 철학.
    if (ref.read(gameParticipantProvider)?.isEventGame ?? false) {
      // 체포 순간에 받으면 사진이 늦게 뜬다. 입장 때 미리 받고, 기다리지는 않는다 (#657)
      unawaited(
        ref
            .read(eventEvidenceProvider.notifier)
            .prepare(
              _gameId,
              eventEvidenceUrlsFrom(
                RemoteConfigService.instance.eventEvidenceImageValues,
              ),
            ),
      );
      try {
        await ref.read(gameEventProvider.notifier).loadMyArrests(_gameId);
        if (!mounted) return;
      } catch (e) {
        debugPrint('[GamePage] ⚠️ 이벤트 검거 복원 실패(무시): $e');
      }
    }

    _connectGameEvents();
    _loadGameArea();
    if (_gameMode == GameMode.wanted) {
      await _loadWantedRound();
      return;
    }
    _startIntro();
    _sendGameStartSystemMessages();
  }

  /// 지금 몇 판인지 받아 화면에 맞춘다. 실패하면 소켓 연결 뒤 동기화가 다시 받는다.
  Future<void> _loadWantedRound() async {
    final fetched = await _fetchWantedRound();
    if (!mounted) return;
    if (fetched != null) {
      ref.read(gameEventProvider.notifier).applyWantedRound(fetched);
    }
    // 응답을 기다리는 사이 새 판 알림이 먼저 왔을 수 있다 — 응답이 아니라 상태에 남은 판을 쓴다
    final round = ref.read(gameEventProvider).wantedRound;
    if (round != null) _applyRoundContext(round);
  }

  /// 서버의 지금 판. 적용하지 않고 돌려주기만 한다. 못 받으면 null.
  Future<WantedRoundModel?> _fetchWantedRound() async {
    try {
      final state = await ref.read(gameSystemApiProvider).getGameState(_gameId);
      return state.wanted;
    } catch (e) {
      debugPrint('[GamePage] ⚠️ 판 정보 조회 실패: $e');
      return null;
    }
  }

  /// 판 번호·시작 시각·내 역할을 맞추고 이 판의 시작 흐름을 만든다. 같은 판으로 여러 번 불러도 된다.
  void _applyRoundContext(WantedRoundModel round) {
    _ensureWantedParticipant();
    ref
        .read(gameParticipantProvider.notifier)
        .setRound(wantedRound: round.wantedRound, startTime: round.startedAt);
    ref.read(gameEventProvider.notifier)
      ..adoptTeam(
        round.wantedParticipantId == widget.participantId
            ? GameTeam.robber
            : GameTeam.police,
      )
      ..resubscribeRoundChannels();
    _syncWantedChat();
    final isFirstCallOfRound = _round.intro == null;
    _startIntro(withScenes: false, withRoleBanner: round.wantedRound == 1);
    if (isFirstCallOfRound) _startRoundSceneAndTimeUp();
    // 판마다 다시 불려도 타이머는 하나다
    _wantedUploadTimer ??= _newWantedUploadTimer();
    // 수배범 화면에는 채팅이 없어 요청이 남는다 — 다음 판에 보안관이 되면 저절로 열린다
    if (!_allowsChat) {
      ref.read(openGameChatPushProvider.notifier).state = null;
    }
    // 역할이 바뀌면 보안관을 보는 길(2초 채널·공개 위치)도 바뀐다
    _drawChasers();
  }

  /// 판마다 한 번 — 판 전환 장면을 띄우고 판 시간 종료를 건다.
  /// 둘 다 [_startIntro]가 단말 시계로 옮겨 둔 판 시작 시각을 쓴다.
  void _startRoundSceneAndTimeUp() {
    final start = _round.introStartTime;
    if (start == null || _gameOverDialogShown) return;
    final now = clock.now();
    // 늦게 들어왔으면 띄우지 않는다. 들어오자마자 카운팅이면 카운팅이 먼저다
    _round.showRoundScene =
        now.isBefore(start.add(WantedRoundScene.duration)) &&
        !(_round.intro?.showDispatchCountdown ?? false);
    _scheduleTimeUp();
    setState(() {});
  }

  void _scheduleTimeUp() {
    final start = _round.introStartTime;
    final length = ref.read(gameParticipantProvider)?.roundLength;
    if (start == null || length == null || _gameOverDialogShown) return;
    final timeUp = start.add(length);
    final graceEnd = timeUp.add(_graceDuration);
    if (!clock.now().isBefore(graceEnd)) return;
    // 이미 지났으면 남은 시간이 음수라 바로 켜진다
    _round.timeUpTimer = Timer(timeUp.difference(clock.now()), () {
      if (!mounted) return;
      setState(() => _round.isGrace = true);
      // 다음 판 알림이 늦어도 그 뒤 공지를 가리지 않는다
      _round.timeUpTimer = Timer(graceEnd.difference(clock.now()), () {
        if (mounted) setState(() => _round.isGrace = false);
      });
    });
  }

  /// 방 규칙을 이제야 받았다 — 분 값으로 잡아 둔 출동·무전·판 종료 예약을 규칙대로 다시 잡는다.
  /// 판 전환 장면과 체포·구역 밖 누적은 이 판의 것이라 건드리지 않는다.
  void _restartRoundFlow() {
    final old = _round.intro;
    // 아직 시작 전이면 처음부터 규칙대로 만든다. 끝난 게임은 결과 화면 위로 카운팅을 되살리지 않는다
    if (old == null || _gameOverDialogShown) return;
    _round.policeReleaseTimer?.cancel();
    _round.dispatchCountdownTimer?.cancel();
    _round.roleBannerTimer?.cancel();
    _round.timeUpTimer?.cancel();
    old
      ..removeListener(_onIntroChanged)
      ..dispose();
    _round.intro = null;
    _stopRadio();
    // 몇 판인지 모르면 판을 알게 될 때 [_applyRoundContext]가 만든다
    if (ref.read(gameEventProvider).wantedRound == null) return;
    // 이미 끝난 역할 배너를 다시 띄우지 않는다
    _startIntro(withScenes: false, withRoleBanner: old.showRoleBanner);
    _scheduleTimeUp();
  }

  Timer _newWantedUploadTimer() => Timer.periodic(
    GameConfig.wantedLocationInterval,
    (_) => _sendWantedLocation(),
  );

  /// 현상수배의 위치 전송은 모두 여기를 지난다. 움직이지 않았으면 같은 측정값을 [age]만 늘려 다시
  /// 보내고, 끊긴 동안의 값은 쌓지 않는다.
  ///
  /// 측정 시각은 처음 보낼 때만 싣는다. 서버는 저장한 것과 같거나 이른 시각을 버려서, 다시 실으면
  /// 가만히 있는 사람이 연결 끊김으로 판정된다.
  void _sendWantedLocation() {
    final fix = _lastFix;
    if (fix == null || _gameOverDialogShown || _isLeaving) return;
    final event = ref.read(gameEventProvider);
    if (event.isGameOver ||
        event.connectionState != StompConnectionState.connected) {
      return;
    }
    final isNewFix = fix.timestamp != _sentFixAt;
    _sentFixAt = fix.timestamp;
    _gameEventDatasource?.publishLocation(
      _gameId,
      fix.latitude,
      fix.longitude,
      measuredAt: isNewFix ? fix.timestamp.millisecondsSinceEpoch : null,
      // GPS 시각이 폰 시계보다 조금 앞서면 음수가 된다
      age: math.max(0, clock.now().difference(fix.timestamp).inSeconds),
    );
  }

  /// 판 정보가 왔으면 현상수배 방이다. 방 설정을 못 받아 참가 정보가 없거나 모드가 다르면 여기서
  /// 맞춘다 — 그대로 두면 역할이 바뀌지 않아 수배범이 보안관 채팅·핑을 계속 듣는다.
  /// 규칙 값은 비워 둔다. 설정 조회가 나중에 성공하면 채운다.
  void _ensureWantedParticipant() {
    final info = ref.read(gameParticipantProvider);
    final notifier = ref.read(gameParticipantProvider.notifier);
    if (info != null) {
      if (info.gameMode != GameMode.wanted) {
        notifier.setGameMode(GameMode.wanted);
      }
      return;
    }
    // 있다가 비워졌으면 게임에서 나가는 중이다 — 되살리면 다음 게임에 남는다
    if (_lastSeen != null || _isLeaving) return;
    notifier.setGameInfo(
      gameId: _gameId,
      nickname: '',
      team: widget.team,
      participantId: widget.participantId,
      gameMode: GameMode.wanted,
    );
  }

  /// 현상수배 채팅을 지금 판·내 역할에 맞춘다. 몇 판인지 모르면 아직 붙지 않는다.
  void _syncWantedChat() {
    final round = ref.read(gameEventProvider).wantedRound;
    if (round == null || _gameOverDialogShown) return;
    _chatKeepAlive ??= ref.listenManual(chatProvider, (_, _) {});
    final chat = ref.read(chatProvider.notifier);
    _chatNotifier = chat;
    unawaited(
      chat.switchRound(
        gameId: _gameId,
        team: _allowsChat ? GameTeam.toLowerKey(_team) : null,
        round: round.roundNumber,
      ),
    );
  }

  /// 다음 판으로 넘어간다. 지도·소켓·GPS는 그대로 두고 판에 딸린 것만 새로 만든다.
  void _enterRound(WantedRoundModel round) {
    // 지난 판에서 연 스캐너·내 QR·다이얼로그를 닫는다. 스캐너는 PopupRoute가 아니라서
    // 게임 화면이 나올 때까지 닫는다. 위치 권한 안내는 남긴다 — 닫으면 다시 띄울 길이 없다
    final gameRoute = ModalRoute.of(context);
    final scannerRoute = _scannerRoute;
    if (!_isLocationPermissionDenied) {
      if (gameRoute != null) {
        Navigator.of(context).popUntil((route) => route == gameRoute);
      }
    } else if (scannerRoute != null && scannerRoute.isActive) {
      // 안내 밑의 스캐너만 뺀다 — 남으면 안내가 닫힌 뒤 읽은 QR이 조용히 버려진다
      Navigator.of(context).removeRoute(scannerRoute);
    }
    _round.dispose();
    setState(() => _round = _newRound());
    // 지난 판에 보낸 명단 응답이 새 판을 덮지 않게 한다
    _gameStateSyncGeneration++;
    ref.invalidate(fetchGameParticipantsProvider(_gameId));
    ref.read(pingProvider.notifier).clear();
    ref.read(chaserPositionsProvider.notifier).clear();
    _stopRadio();
    final team = _team;
    _refreshRound(round);
    // 화면을 안 보고 뛰는 중에도 쫓고 쫓기는 쪽이 바뀐 걸 알게 한다
    if (_team != team) VibrationService.instance().gameStart();
  }

  /// 판의 화면·명단을 서버에 맞춘다
  void _refreshRound(WantedRoundModel round) {
    _applyRoundContext(round);
    unawaited(_syncGameStateOnReconnect());
    // 구역까지 못 받은 폰은 [_setUpShrink]의 재시도가 없다 — 판마다 규칙을 다시 받아 본다
    if (ref.read(gameParticipantProvider)?.wanted == null) {
      unawaited(_initSettingsFromApiIfNeeded());
    }
  }

  /// 앱 포그라운드 복귀 시 위치 권한 재확인
  ///
  /// 게임 중 설정에서 위치 권한을 끄고 돌아온 경우,
  /// 위치 스트림을 중단하고 권한 요청 다이얼로그를 표시합니다.
  /// 권한 허용 후에는 앱 재시작이 필요합니다.
  Future<void> _checkLocationPermissionOnResume() async {
    if (_isLeaving) return;
    if (_isLocationPermissionDenied) return;

    final canAccess = await LocationPermissionService.canAccessLocation();
    if (!mounted || canAccess) return;

    // 위치 스트림 중단
    _locationSubscription?.cancel();
    _locationSubscription = null;
    // 권한을 끈 뒤에는 현상수배 타이머도 옛 위치를 보내지 않는다
    _lastFix = null;

    setState(() => _isLocationPermissionDenied = true);
    await _showLocationPermissionDialog();
  }

  /// 진행 중인 게임이면 백그라운드 인프라를 활성화 (멱등)
  ///
  /// 이미 GAME_START 이벤트를 통해 활성화된 상태라면 멱등성 덕에 no-op.
  ///
  /// 사용 케이스 1: 사용자가 게임 도중 앱을 닫았다 다시 들어왔을 때
  /// GAME_START 이벤트는 이미 발생한 후라 못 받음. 이 가드가 그 케이스 방어.
  ///
  /// 사용 케이스 2: LobbyStomp가 GAME_START을 먼저 가로채 화면을 전환한 뒤
  /// GameEventStomp가 늦게 구독하는 race condition. GameEventNotifier의
  /// gameStartTime은 영원히 null이므로 participantInfo로 폴백 판단.
  void _ensureBackgroundInfrastructureForOngoingGame() {
    if (!mounted) return;
    final gameEvent = ref.read(gameEventProvider);
    if (gameEvent.isGameOver) return;

    // gameStartTime 우선순위:
    //   1) GameEventNotifier.gameStartTime (GAME_START 수신 시 세팅)
    //   2) participantInfo.gameStartTime (lobby/API 응답에 포함된 ISO 문자열)
    final participantInfo = ref.read(gameParticipantProvider);
    final participantStartTimeStr = participantInfo?.gameStartTime;
    final effectiveStartTime =
        gameEvent.gameStartTime ??
        IsoTimestampParser.parse(participantStartTimeStr);

    if (effectiveStartTime == null) return;

    _backgroundService.start(gameId: _gameId);
    AppLifecycleService.instance().enableKeepAlive();
    debugPrint('[GamePage] ✅ 재진입 가드: 백그라운드 인프라 활성화');
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _radioSession?.shutdown();
    _gameStateSyncRetryTimer?.cancel();
    _round.dispose();
    _infectionGlitch.dispose();
    _infectionAlarm.dispose();
    _locationSubscription?.cancel();
    _networkSubscription?.cancel();
    _visionTimer?.cancel();
    _wantedUploadTimer?.cancel();
    // dispose() 중 provider 상태 수정은 Riverpod이 차단하므로 다음 프레임으로 지연.
    // gameEventNotifier.disconnect()는 내부에서 ref.read()를 호출하므로
    // provider가 dispose된 후 호출 시 에러 가능. datasource를 직접 참조해 우회.
    _reconnectStateNotifier?.dispose();
    _reconnectStateNotifier = null;
    final chatNotifier = _chatNotifier;
    final gameEventDatasource = _gameEventDatasource;
    final isDummy = widget.isDummy;
    final backgroundService = _backgroundService;
    Future.microtask(() {
      chatNotifier?.disconnectChat();
      if (!isDummy) gameEventDatasource?.disconnect();
      // 게임 화면 이탈 시 백그라운드 인프라 정리
      // GAME_OVER 이벤트로 이미 정리된 경우는 멱등성으로 no-op
      backgroundService.stop();
      AppLifecycleService.instance().disableKeepAlive();
    });
    super.dispose();
  }

  /// 게임 시작 흐름을 정한다. 이벤트 게임도 일반 게임과 같은 연출을 쓴다 (#713).
  /// 무전 켜진 경찰은 여기서 출동 시각까지 무전 입장을 걸어 둔다.
  /// [withRoleBanner]가 false면(게임 중 감염) 역할 공개 없이 지금 팀의 장면부터 띄운다.
  /// [withScenes]가 false면(현상수배) 경찰 대기·도둑 설명 장면 없이 지도를 바로 보여 준다.
  void _startIntro({bool withRoleBanner = true, bool withScenes = true}) {
    // 위치 권한을 다시 허용하면 _initGameConnections가 한 번 더 돈다 — 흐름은 한 번만 만든다
    if (widget.isDummy || _round.intro != null) return;
    final info = ref.read(gameParticipantProvider);
    final serverStart = IsoTimestampParser.parse(info?.gameStartTime);
    if (serverStart == null) return;
    // 폰 시계가 틀려도 모두 같은 순간에 출동하도록 이 폰 시계 기준으로 옮긴다
    final start = ServerClock.instance.toDevice(serverStart);
    final wait = info?.chaserWait ?? Duration.zero;
    final now = clock.now();
    final releaseAt = policeReleaseAt(gameStartTime: start, wait: wait)!;
    _round.introStartTime = start;
    _round.policeReleaseAt = releaseAt;
    _startRadioIfAllowed(releaseAt);
    // 장면(분 문구)만 쓴다 — 현상수배는 이 장면을 쓰지 않는다
    _round.introWaitMinutes = wait.inMinutes;
    _round.introRevealMinutes = info?.locationRevealIntervalMinutes ?? 5;
    final intro = StartIntroController(
      steps: startIntroSteps(
        isPolice: GameTeam.isPolice(_team),
        gameStartTime: start,
        wait: wait,
        now: now,
        withScenes: withScenes,
      ).where((s) => withRoleBanner || s != StartIntroStep.roleBanner).toList(),
      hasPoliceWait: wait > Duration.zero,
    )..addListener(_onIntroChanged);
    _round.intro = intro;
    final bannerAt = start.add(roleBannerLead);
    if (intro.showRoleBanner && now.isBefore(bannerAt)) {
      _round.roleBannerTimer = Timer(bannerAt.difference(now), () {
        if (mounted) setState(() {});
      });
    }
    if (now.isBefore(releaseAt)) {
      _round.policeReleaseTimer = Timer(
        releaseAt.difference(now),
        _onPoliceReleased,
      );
      final countdownAt = releaseAt.subtract(dispatchOverlayLead);
      if (now.isBefore(countdownAt)) {
        _round.dispatchCountdownTimer = Timer(
          countdownAt.difference(now),
          _startDispatchCountdown,
        );
      } else {
        _startDispatchCountdown(); // 카운팅 도중에 들어왔다
      }
    } else {
      intro.policeReleased(inForeground: false);
    }
    setState(() {});
  }

  /// 무전이 있는 팀이면 출동 시각까지 기다렸다가 무전 방에 들어간다.
  /// 게임 중 감염된 좀비도 [_onInfected]가 다시 부르는 [_startIntro]를 지나 여기로 온다
  /// (`start`는 두 번 불러도 한 번만 켠다).
  void _startRadioIfAllowed(DateTime releaseAt) {
    if (!_hasRadio) return;
    _radioKeepAlive ??= ref.listenManual(
      radioSessionProvider(_gameId),
      (_, _) {},
    );
    final session = ref.read(radioSessionProvider(_gameId).notifier);
    _radioSession = session;
    session.start(policeReleaseAt: releaseAt);
  }

  void _onIntroChanged() {
    if (!mounted) return;
    setState(() {});
    if (_round.intro?.hintDue ?? false) unawaited(_showRulesHintOnce());
    _restartNoticeWhenSceneOpens();
  }

  /// 생존자였던 내가 감염돼 좀비가 됐다. 팀·테마·메뉴는 [_team]을 따라 다시 그려진다.
  void _onInfected() {
    // 내 QR을 보여 주던 중이면 닫는다 — 이제 내가 스캔하는 쪽이다
    if (_isQrOpen) _closePopups();
    // 구역 밖 경고 누적은 생존자만 센다(강제 감염 대상)
    _round.zoneWarningTicker?.cancel();
    _round.zoneWarningTicker = null;
    _round.warningFlow = null;
    // 시작 흐름을 좀비 쪽으로 다시 만든다 — 출동 전이면 다른 좀비처럼 대기 장면, 역할 공개는 다시 없다
    _round.policeReleaseTimer?.cancel();
    _round.dispatchCountdownTimer?.cancel();
    _round.intro
      ?..removeListener(_onIntroChanged)
      ..dispose();
    _round.intro = null;
    _startIntro(withRoleBanner: false);
    // 애니메이션 줄이기를 켠 폰은 번쩍임·흔들림 없이 바로 바뀐다
    if (!MediaQuery.disableAnimationsOf(context)) {
      _infectionGlitch.forward(from: 0);
      _infectionAlarm.forward(from: 0);
    }
    setState(() {});
  }

  /// 출동이면 경찰·도둑 상관없이 카운팅이 끝난 뒤 인게임(지도)이 나와야 한다 —
  /// 게임 화면 위에 열린 다이얼로그(ⓘ 규칙 다시 보기·나가기 확인 등)를 닫고 목록·채팅도 접는다
  void _clearForDispatch() {
    setState(() {
      _round.showParticipants = false;
      _round.showChat = false;
      // 핑 카드도 지도 위 열린 창이다 — 남으면 카운팅 뒤 전체 화면 탭 영역까지 남는다
      _round.pingCardOffset = null;
      _round.pendingPingLatLng = null;
      // 카운팅이 판 전환 장면을 덮는다 — 밑에 남기지 않는다
      _round.showRoundScene = false;
    });
    // 방금 건 setState 프레임과 겹치지 않게 다이얼로그는 다음 프레임에 닫는다
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _closePopups();
    });
  }

  /// 게임 화면 위에 열린 다이얼로그를 닫는다. 위치 권한 안내가 떠 있으면 아무것도 닫지 않는다 —
  /// 안내가 닫히면 다시 띄울 길이 없어 로딩 화면에 갇힌다. 게임 종료만 이 가드 없이 직접 닫는다.
  void _closePopups() {
    if (_isLocationPermissionDenied) return;
    Navigator.of(
      context,
      rootNavigator: true,
    ).popUntil((route) => route is! PopupRoute);
  }

  /// 역할 배너 동안 온 공지(시작 직후 "게임 시간은 N분")는 장면 카드 줄에서 처음 보인다.
  /// 공지 시계(8.8초)를 보낸 시각이 아니라 장면이 열린 시각부터 다시 세어야
  /// 장면에서 8초를 다 보여 주고 서서히 사라진다 — 그대로 두면 몇 초 만에 끊긴다.
  void _restartNoticeWhenSceneOpens() {
    final intro = _round.intro;
    final open =
        intro != null && (intro.showPoliceWait || intro.showRobberExplainer);
    if (open && !_round.sceneWasOpen) {
      final message = ref.read(gameEventProvider).bannerMessage;
      if (message != null) _gameEventNotifier?.setBannerMessage(message);
    }
    _round.sceneWasOpen = open;
  }

  /// 출동 5초 전 — 화면이 보일 때만 카운팅을 띄운다. 꺼져 있었으면 돌아올 때 다시 부른다.
  void _startDispatchCountdown() {
    if (!mounted || !_appVisible) return;
    final intro = _round.intro;
    if (intro == null || intro.showDispatchCountdown) return;
    intro.dispatchCountdownStarted();
    // 뜨는 순간 한 번만 지도 위를 정리한다
    if (intro.showDispatchCountdown) _clearForDispatch();
  }

  /// 앱이 화면에 보이는지. 테스트처럼 아직 상태를 모르면 보이는 것으로 본다.
  bool get _appVisible {
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    return lifecycle == null || lifecycle == AppLifecycleState.resumed;
  }

  /// 경찰 출동 — 기기 시계 타이머와 서버 POLICE_MOVE_START 중 먼저 온 쪽(컨트롤러가 한 번만 받는다).
  /// 카운팅이 떠 있으면 그 아래 장면만 닫고, 카운팅은 자기 시계대로 "출동!"까지 간다.
  void _onPoliceReleased() {
    final releaseAt = _round.policeReleaseAt;
    if (!mounted || releaseAt == null) return;
    _round.policeReleaseTimer?.cancel();
    // 백그라운드에 있다 돌아와 늦게 처리되는 출동은 카운팅 없이 장면만 닫는다
    final onTime = clock.now().isBefore(
      releaseAt.add(const Duration(seconds: 2)),
    );
    _round.intro?.policeReleased(inForeground: onTime && _appVisible);
  }

  /// "규칙은 오른쪽 위 ⓘ에서 다시 볼 수 있어요" — 기기당 한 번, 기존 위쪽 공지 배너로.
  ///
  /// 시작 시스템 메시지(20초 신고 안내)가 아직 공지 배너에 남아 있으면 내려간 뒤에 띄운다.
  /// 도둑이 설명 화면을 일찍 닫으면 그대로 띄울 때 시작 공지 배너에 덮인다.
  Future<void> _showRulesHintOnce() async {
    if (_round.rulesHintRequested) return;
    _round.rulesHintRequested = true;
    final round = _round;
    if (await GameRulesHintPrefs.seen()) return;
    if (!mounted || !identical(round, _round)) return;
    final wait =
        _round.startBannersEndAt?.difference(clock.now()) ?? Duration.zero;
    if (wait > Duration.zero) {
      _round.rulesHintTimer = Timer(wait, _showRulesHint);
    } else {
      _showRulesHint();
    }
  }

  /// 실제로 띄웠을 때만 본 것으로 저장한다 — 띄우기 전에 화면이 닫히면 다음 게임에서 다시 뜬다.
  void _showRulesHint() {
    if (!mounted) return;
    // 공지 배너가 가려지는 동안(구역 이탈 경고·참가자 목록·백그라운드)은 보이지 않으므로 잠시 뒤 다시 시도한다
    if (_round.isZoneExitWarningActive ||
        _round.showParticipants ||
        !_appVisible) {
      _round.rulesHintTimer = Timer(const Duration(seconds: 3), _showRulesHint);
      return;
    }
    _gameEventNotifier?.setBannerMessage(
      AppLocalizations.of(context).startRulesHint,
    );
    unawaited(GameRulesHintPrefs.markSeen());
  }

  /// 게임 설정 API 보완 초기화
  ///
  /// splash 재접속 등으로 [gameParticipantProvider] 상태가 없거나
  /// 설정값이 누락된 경우 `GET /api/games/{gameId}` API로 보완합니다.
  /// 로비를 거친 정상 진입 경로에서는 이미 설정값이 있으므로 early return됩니다.
  Future<void> _initSettingsFromApiIfNeeded() async {
    if (widget.isDummy) return;

    final info = ref.read(gameParticipantProvider);
    // 현상수배는 분 값이 있어도 다시 받는다 — 대기방에서 바뀐 wanted 설정은 로비 이벤트로 실리지 않는다
    final isWanted = info?.gameMode == GameMode.wanted;
    if (info?.roundLength != null && (!isWanted || _settingsFetched)) {
      return; // 이미 초기화됨
    }

    try {
      if (isWanted) ref.invalidate(fetchGameSettingsProvider(_gameId));
      final settings = await ref.readFuture(
        fetchGameSettingsProvider(_gameId).future,
      );
      if (!mounted) return;
      _applySettings(settings);
    } catch (_) {
      // 실패해도 게임 진행에는 영향 없음 (타이머만 미표시).
      // 현상수배의 규칙은 [_setUpShrink]의 재시도가 받아 채운다
    }
  }

  /// 조회한 방 설정을 참가 정보에 넣는다
  void _applySettings(GameSettingsResponse settings) {
    final info = ref.read(gameParticipantProvider);
    // 있다가 비워졌으면 게임에서 나가는 중이다 — 되살리면 다음 게임에 남는다
    if (info == null && (_lastSeen != null || _isLeaving)) return;
    _settingsFetched = true;

    final isEvent = settings.isEventGame || kEventGameDevOverride;
    final notifier = ref.read(gameParticipantProvider.notifier);

    // state가 null이면 (splash 재접속) 기본값으로 초기화
    if (info == null) {
      notifier.setGameInfo(
        gameId: _gameId,
        nickname: '',
        team: widget.team,
        participantId: widget.participantId,
        isEventGame: isEvent,
        gameMode: settings.gameMode,
      );
    }

    notifier.initFromLobby(
      participantId: widget.participantId,
      maxParticipants: settings.maxParticipants,
      locationRevealIntervalMinutes: settings.locationRevealIntervalMinutes,
      policeWaitMinutes: settings.policeWaitMinutes,
      roundTimeMinutes: settings.roundDurationMinutes,
      isEventGame: isEvent,
      gameMode: settings.gameMode,
      radioEnabled: settings.radioEnabled,
      wanted: settings.wanted,
    );

    if (settings.gameStartTime != null) {
      notifier.setGameStartTime(settings.gameStartTime!);
    }
    if (info?.wanted == null && settings.wanted != null) _restartRoundFlow();
  }

  /// 들어올 때 못 받은 현상수배 규칙을 뒤늦게 받았으면 채운다. 비워 두면 보안관이 5분 대기로
  /// 계산돼 게임 내내 검거하지 못한다.
  void _fillWantedRules(GameSettingsResponse settings) {
    if (settings.gameMode != GameMode.wanted) return;
    final info = ref.read(gameParticipantProvider);
    if (info?.gameMode == GameMode.wanted &&
        (info?.wanted != null || settings.wanted == null)) {
      return;
    }
    _applySettings(settings);
    // 현상수배인 줄 몰라 판을 묻지 않았을 수 있다
    if (ref.read(gameEventProvider).wantedRound == null) {
      unawaited(_syncGameStateOnReconnect());
    }
  }

  /// 도둑팀 전용: 경찰 시작 시각 계산
  ///
  /// gameStartTime + chaserWait. 경찰팀이거나 대기 시간이 없으면 null.
  DateTime? _computePoliceStartTime() {
    if (!GameTeam.isRobber(_team)) return null;

    final info = ref.read(gameParticipantProvider);
    final wait = info?.chaserWait;
    if (wait == null || wait <= Duration.zero) return null;

    final startTimeStr = info?.gameStartTime;
    final startTime = _toDeviceTime(IsoTimestampParser.parse(startTimeStr));
    // 더미 모드 시 _dummyStartTime 사용
    // 흐름이 만들어진 뒤에는 장면·카운팅과 같은 값을 쓴다
    final effectiveStartTime =
        _dummyStartTime ?? _round.introStartTime ?? startTime;
    if (effectiveStartTime == null) return null;

    return effectiveStartTime.add(wait);
  }

  /// 채팅 연결 및 구독
  void _connectChat() {
    // 좀비 방은 서버가 채팅을 막는다 — 연결하지 않는다
    if (!_gameMode.allowsChat) return;
    // 현상수배는 판 번호를 알아야 주소가 나온다 — [_applyRoundContext]가 붙인다
    if (_gameMode == GameMode.wanted && !widget.isDummy) return;
    final team = GameTeam.toLowerKey(_team);
    _chatNotifier = ref.read(chatProvider.notifier);

    if (widget.isDummy) {
      _chatNotifier!.enableDummyMode(
        participantId: widget.participantId,
        team: team,
      );
    } else {
      _chatNotifier!.connectAndSubscribe(gameId: _gameId, team: team);
    }
  }

  /// 게임 이벤트 STOMP 연결
  void _connectGameEvents() {
    if (widget.isDummy) return;
    _gameEventNotifier = ref.read(gameEventProvider.notifier);
    _gameEventNotifier!.setLocalParticipantId(widget.participantId);
    _gameEventDatasource = ref.read(gameEventStompDatasourceProvider);
    _gameEventNotifier!.connectAndSubscribe(
      _gameId,
      team: GameTeam.toLowerKey(_team),
    );
    // 권한 재허용으로 여기를 다시 지나도 구독은 하나만 둔다
    _networkSubscription ??= ref
        .read(connectivityServiceProvider)
        .onNetworkChanged
        .listen((_) => unawaited(_gameEventNotifier?.forceReconnect()));
    // 단일 GPS 스트림 시작(양 팀): 구역 이탈 감지 + (도둑) 위치 전송 통합.
    _startLocationStream();
    // 도둑(좀비 모드는 양 팀): STOMP 연결 후 초기 위치 1회 전송.
    if (_gameMode.uploadsLocationFor(isPolice: !GameTeam.isRobber(_team))) {
      _sendInitialLocation();
    }

    // 게임 시작 시스템 채팅 4단계 시퀀스는 _initSettingsFromApiIfNeeded 완료 후 호출
    // (START 이벤트는 로비 STOMP에서 수신되므로 게임 이벤트 STOMP로는 오지 않음.
    //  terminate 재접속 시 participantInfo가 아직 null이므로 설정 로드 후 판단해야 함)
  }

  /// 게임 시작 시 전체채팅에 4단계 시스템 메시지를 10초 간격으로 순차 주입
  ///
  /// 한번에 보내면 배너에 마지막 메시지만 보이므로 텀을 둔다.
  /// 재입장 시에는 이미 시스템 메시지가 존재하므로 중복 발송하지 않는다.
  void _sendGameStartSystemMessages() {
    // 재입장 감지: 게임 시작 후 20초 이상 경과했으면 스킵
    // (앱 재시작 시 인메모리 채팅 state가 초기화되므로 경과 시간으로 판단)
    final participantInfo = ref.read(gameParticipantProvider);
    final startTimeStr = participantInfo?.gameStartTime;
    if (startTimeStr != null) {
      final startTime = IsoTimestampParser.parse(startTimeStr);
      if (startTime != null &&
          DateTime.now().difference(startTime).inSeconds > 20) {
        return;
      }
    }

    final gameDuration = participantInfo?.roundLength?.inMinutes;
    final l10n = AppLocalizations.of(context);

    // 시작 공지 넷은 일반·이벤트 게임 모두 채팅과 공지 배너에 띄운다(DEC-0138, DEC-0096 대체).
    // 대기 장면에서는 카드 줄 공지 칸에 보인다.
    final messages = <String>[
      if (gameDuration != null) l10n.gameEventStartTime(gameDuration),
      l10n.gameEventStartReady,
      l10n.gameEventStartReportTip,
      l10n.gameEventStartGo,
    ];

    // 공지 배너는 8.8초(표시 8초 + 사라짐 0.8초) 동안 남는다
    _round.startBannersEndAt = clock.now().add(
      Duration(milliseconds: 10000 * (messages.length - 1) + 8800),
    );

    for (var i = 0; i < messages.length; i++) {
      final message = messages[i];
      void send() {
        ref
            .read(chatProvider.notifier)
            .addSystemMessage(gameId: _gameId, message: message);
        _gameEventNotifier?.setBannerMessage(message);
      }

      if (i == 0) {
        // 첫 메시지는 즉시 발송
        send();
      } else {
        // 이후 메시지는 10초 간격으로 발송
        _round.noticeTimers.add(
          Timer(Duration(milliseconds: 10000 * i), () {
            if (mounted) send();
          }),
        );
      }
    }
  }

  /// 게임 맵 영역 로드 (FutureProvider 트리거)
  void _loadGameArea() {
    if (widget.isDummy) return;
    ref.read(gameAreaProvider(_gameId));
  }

  /// WebSocket 재연결 성공 후 게임 상태 동기화
  ///
  /// STOMP는 끊김 구간의 이벤트를 재전송하지 않으므로,
  /// 재연결 시 서버 참가자 목록을 직접 조회해 체포 현황과 남은 도둑 수를 보정합니다.
  Future<void> _syncGameStateOnReconnect({int retryAttempt = 0}) async {
    _gameStateSyncRetryTimer?.cancel();
    if (widget.isDummy || !mounted || _isLeaving) return;
    final eventState = ref.read(gameEventProvider);
    if (eventState.isGameOver ||
        eventState.connectionState != StompConnectionState.connected) {
      return;
    }
    // GAME_OVER 후엔 서버가 400 "게임 진행 중 아님"을 응답하므로 호출 자체를 스킵.
    if (GameOverGuard.shouldSkipSync(
      gameOverDialogShown: _gameOverDialogShown,
    )) {
      debugPrint('[GamePage] GameOver 표시 중 → sync 스킵');
      return;
    }

    final syncGeneration = ++_gameStateSyncGeneration;
    _isGameStateSyncing = true;
    _isGameStateSynchronized = false;

    try {
      // 끊긴 사이 판이 넘어갔을 수 있다 — 명단보다 먼저 지금 몇 판인지 본다
      if (_gameMode == GameMode.wanted) {
        final wanted =
            (await ref.read(gameSystemApiProvider).getGameState(_gameId))
                .wanted;
        if (!mounted || syncGeneration != _gameStateSyncGeneration) return;
        if (wanted != null) {
          final known = ref.read(gameEventProvider).wantedRound?.roundNumber;
          ref.read(gameEventProvider.notifier).applyWantedRound(wanted);
          // 판이 넘어가면 [_enterRound]가 새 동기화를 시작한다
          if (known != null && wanted.roundNumber > known) return;
        }
      }

      // sync 요청 직전 상태 snapshot — sync 창에 STOMP가 추가한 변화 추적용
      final before = ref.read(gameEventProvider);
      final arrestedBefore = before.arrestedParticipantIds;
      final escapedBefore = before.escapedParticipantIds;

      // autoDispose provider이므로 ref.refresh로 최신 데이터 보장
      final result = await ref.refresh(
        fetchGameParticipantsProvider(_gameId).future,
      );

      if (!mounted || syncGeneration != _gameStateSyncGeneration) return;

      // 좀비 모드는 끊긴 사이 감염됐을 수 있다 — 명단에서 내가 있는 쪽을 따른다.
      // 감염 알림(push)이 따로 없어 ARREST를 놓쳤으면 이 명단이 유일한 근거다. 방향 제한은 adoptTeam이 한다.
      // 현상수배는 판 정보의 수배범 번호가 역할의 기준이라 판을 알면 명단으로 바꾸지 않는다.
      if (_gameMode.assignsTeamsAtStart &&
          ref.read(gameEventProvider).wantedRound == null) {
        final team = result.teamOf(widget.participantId);
        if (team != null) {
          ref.read(gameEventProvider.notifier).adoptTeam(team);
        }
      }

      // sync 요청~응답 사이에 STOMP가 반영한 ID delta 계산
      // HTTP 응답(서버 snapshot)은 요청 시점 기준이라, 그 동안 STOMP로 들어온
      // 신규 체포/탈옥을 덮어쓰지 않도록 delta를 별도로 추출해 layer한다.
      final after = ref.read(gameEventProvider);
      final stompNewArrests = after.arrestedParticipantIds.difference(
        arrestedBefore,
      );
      final stompNewEscapes = after.escapedParticipantIds.difference(
        escapedBefore,
      );

      // 서버 snapshot 기반 수감자 집합
      final serverArrested = result.robbers
          .where((p) => p.status == ParticipantStatus.jailed)
          .map((p) => p.participantId)
          .toSet();

      // 서버 snapshot 위에 sync 창 delta layer:
      //   - STOMP가 새로 체포한 사람은 추가
      //   - STOMP가 새로 탈옥시킨 사람은 제외
      final finalArrested = serverArrested
          .union(stompNewArrests)
          .difference(stompNewEscapes);

      // 같은 sync 창에서 본인이 JAILED→ALIVE→JAILED로 돌아오면 set delta는
      // 비어도 체포 주기는 바뀐다. 이 경우 HTTP snapshot보다 최신 STOMP 상태를 유지한다.
      if (after.localArrestRevision != before.localArrestRevision) {
        if (after.arrestedParticipantIds.contains(widget.participantId)) {
          finalArrested.add(widget.participantId);
        } else {
          finalArrested.remove(widget.participantId);
        }
      }

      // 서버 기준 생존 수에 sync 창 delta를 반영 (0 ~ 전체 도둑 수 범위로 clamp)
      final serverAlive = result.robbers
          .where((p) => p.status == ParticipantStatus.alive)
          .length;
      final remainingThieves =
          (serverAlive - stompNewArrests.length + stompNewEscapes.length).clamp(
            0,
            result.robbers.length,
          );

      ref
          .read(gameEventProvider.notifier)
          .syncFromParticipants(
            arrestedIds: finalArrested,
            remainingThieves: remainingThieves,
            // 잠금 화면 현황이 추가 조회 없이 도주 중 수를 세는 기준 명단
            robberIds: result.robbers.map((p) => p.participantId).toSet(),
            policeIds: result.police.map((p) => p.participantId).toSet(),
            // 판마다 편이 바뀌므로 합치면 지난 판 보안관(지금 수배범)이 남는다
            replacePolice: _gameMode == GameMode.wanted,
          );
      _isGameStateSynchronized = true;
    } on DioException catch (e) {
      if (!mounted || syncGeneration != _gameStateSyncGeneration) return;
      final apiError = ApiErrorResponse.tryParse(e.response?.data);
      if (GameOverGuard.isGameNotInProgressError(
        statusCode: e.response?.statusCode,
        errorCode: apiError?.errorCode,
      )) {
        debugPrint('[GamePage] GAME_OVER 유실 의심 — 상태 동기화 API가 게임 종료 응답');
        await _showMissedGameOverFallbackDialog();
        return;
      }
      // 동기화 실패 시 게임 진행에 지장을 주지 않도록 예외를 삼킴
      debugPrint('[GamePage] ⚠️ 재연결 후 상태 동기화 실패 (무시): $e');
    } catch (e) {
      // 동기화 실패 시 게임 진행에 지장을 주지 않도록 예외를 삼킴
      debugPrint('[GamePage] ⚠️ 재연결 후 상태 동기화 실패 (무시): $e');
    } finally {
      if (mounted && syncGeneration == _gameStateSyncGeneration) {
        _isGameStateSyncing = false;
        // 소켓이 살아 있어도 HTTP 조회만 일시 실패할 수 있다. 총 3회로 제한한다.
        final latest = ref.read(gameEventProvider);
        if (!_isGameStateSynchronized &&
            retryAttempt < 2 &&
            !_isLeaving &&
            !_gameOverDialogShown &&
            !latest.isGameOver &&
            latest.connectionState == StompConnectionState.connected) {
          _gameStateSyncRetryTimer = Timer(
            Duration(seconds: 2 << retryAttempt),
            () {
              if (mounted && syncGeneration == _gameStateSyncGeneration) {
                unawaited(
                  _syncGameStateOnReconnect(retryAttempt: retryAttempt + 1),
                );
              }
            },
          );
        }
      }
    }
  }

  /// 도둑 초기 위치 1회 전송 (STOMP 연결 대기 후, best-effort)
  ///
  /// 이후의 주기적 전송과 구역 이탈 감지는 [_startLocationStream]의 단일 스트림이 담당한다.
  Future<void> _sendInitialLocation() async {
    // GPS 조회 (STOMP 연결 대기와 병렬 수행)
    Position? initial;
    try {
      initial = await DeviceLocationService.getCurrentPosition();
    } catch (e) {
      debugPrint('[위치] 초기 위치 조회 실패: $e');
    }
    if (!mounted) return;

    // STOMP가 아직 connecting 중이면 connected 될 때까지 대기 (최대 15초)
    const maxWait = Duration(seconds: 15);
    final deadline = DateTime.now().add(maxWait);
    while (mounted && DateTime.now().isBefore(deadline)) {
      final connState = ref.read(gameEventProvider).connectionState;
      if (connState == StompConnectionState.connected) break;
      if (connState == StompConnectionState.error) return;
      await Future.delayed(const Duration(milliseconds: 300));
    }
    if (!mounted) return;

    // 최초 위치 전송 (best-effort: 초기 조회 실패 시 스킵)
    if (_gameMode == GameMode.wanted) {
      // GPS 스트림이 먼저 준 값이 있으면 그것이 더 새 값이다
      _lastFix ??= initial;
      _sendWantedLocation();
      return;
    }
    if (initial != null) {
      _gameEventDatasource?.publishLocation(
        _gameId,
        initial.latitude,
        initial.longitude,
      );
      _lastSentPosition = initial;
      _lastSentTime = DateTime.now();
    }
  }

  /// 내 누적 이동 거리를 30초마다 서버로 보낸다 (양 팀, 팀 MVP 동점 판정용 — BE #212).
  ///
  /// 서버는 게임 종료 순간 이미 받은 값으로 즉시 판정하므로 끝날 때가 아니라 게임 중에 보낸다.
  /// 이벤트 게임은 서버가 MVP를 판정하지 않으므로 보내지 않는다.
  void _maybePublishDistance() {
    if (ref.read(gameParticipantProvider)?.isEventGame ?? false) return;
    if (ref.read(gameEventProvider).connectionState !=
        StompConnectionState.connected) {
      return;
    }
    final now = DateTime.now();
    final meters = ref.read(playerGameRecordProvider).distanceMeters;
    if (!shouldSendDistance(
      lastSentTime: _lastDistanceSentTime,
      now: now,
      lastSentMeters: _lastSentDistanceMeters,
      currentMeters: meters,
    )) {
      return;
    }
    _gameEventDatasource?.publishDistance(_gameId, meters);
    _lastDistanceSentTime = now;
    _lastSentDistanceMeters = meters;
  }

  /// 단일 GPS 스트림(양 팀): 구역 이탈 감지 + (도둑·연결됨) 위치 전송
  ///
  /// 기존 전송용(distanceFilter 10m)·구역감지용(0) 두 스트림을 하나로 통합하여
  /// 도둑 팀의 GPS 구독을 2개→1개로 줄인다(배터리 절감).
  /// - 구역 이탈 감지: 양 팀, 매 틱 ([_checkZoneExit])
  /// - 위치 전송: 도둑 팀, STOMP 연결 상태에서 [shouldSendLocation] 게이트
  ///   (체포·5초 throttle·10m 이동)를 통과할 때만. OS 10m 필터를 코드 레벨 거리로 대체.
  void _startLocationStream() {
    if (widget.isDummy) return;
    _locationSubscription =
        DeviceLocationService.getPositionStream(distanceFilter: 0).listen(
          (pos) {
            if (!mounted) return;

            // 1) 감옥 자동 탈옥·플레이그라운드 이탈 감지 — 매 틱
            _checkAutoEscape(pos);
            _checkZoneExit(pos);
            _checkStayPut(pos);

            // 내 이동 경로 누적(양 팀, 휘발성). 잡힌 도둑도 로컬 수신은 계속된다.
            _recordNotifier.addPoint(
              LatLngModel(latitude: pos.latitude, longitude: pos.longitude),
            );
            // 좀비 모드 시야 — 아래 전송 조건(연결·5초·10m)과 무관하게 매 틱 다시 거른다
            _myPosition = GeoPoint(
              latitude: pos.latitude,
              longitude: pos.longitude,
            );
            _refreshVision();
            _maybePublishDistance();

            // 2) 위치 전송 — 도둑 팀(좀비 모드는 양 팀), STOMP 연결 상태에서만
            _lastFix = pos;
            // 현상수배는 2초 타이머가 보낸다 ([_sendWantedLocation])
            if (_gameMode == GameMode.wanted) return;
            if (!_gameMode.uploadsLocationFor(
              isPolice: !GameTeam.isRobber(_team),
            )) {
              return;
            }
            final gameState = ref.read(gameEventProvider);
            if (gameState.connectionState != StompConnectionState.connected) {
              return;
            }
            // 'escaped > arrested' 우선순위(_effectiveRobberStatus·isArrestedNow와 동일 정의).
            // 이벤트 핸들러가 두 집합을 disjoint하게 유지하지만, 표준 정의로 통일해
            // 향후 불변식이 깨져도 탈옥자가 전송 차단되지 않도록 한다.
            final isArrested =
                gameState.arrestedParticipantIds.contains(
                  widget.participantId,
                ) &&
                !gameState.escapedParticipantIds.contains(widget.participantId);
            if (!shouldSendLocation(
              lastSentTime: _lastSentTime,
              now: DateTime.now(),
              lastLat: _lastSentPosition?.latitude,
              lastLng: _lastSentPosition?.longitude,
              newLat: pos.latitude,
              newLng: pos.longitude,
              isArrested: isArrested,
            )) {
              return;
            }
            _gameEventDatasource?.publishLocation(
              _gameId,
              pos.latitude,
              pos.longitude,
            );
            _lastSentPosition = pos;
            _lastSentTime = DateTime.now();
          },
          // 스트림 에러/종료 시 구독을 null로 리셋한다.
          // 누락 시 _locationSubscription이 non-null로 남아 포그라운드 복귀 시
          // 재시작 가드(_locationSubscription == null)가 막혀 위치 전송·구역
          // 감지가 영구 중단된다.
          onError: (e) {
            debugPrint('[위치] 위치 스트림 에러: $e');
            _locationSubscription = null;
          },
          onDone: () {
            _locationSubscription = null;
          },
        );
  }

  /// 현상수배 보안관이 출동 전에 자리를 뜨면 판마다 한 번 안내한다. 벌은 없다
  void _checkStayPut(Position pos) {
    final releaseAt = _round.policeReleaseAt;
    if (_gameMode != GameMode.wanted ||
        !GameTeam.isPolice(_team) ||
        _round.stayPutAsked ||
        releaseAt == null ||
        !clock.now().isBefore(releaseAt)) {
      return;
    }
    // ponytail: GPS 흔들림은 고정 거리로 거른다. 실내에서 잘못 뜨면 값을 키운다
    const leaveMeters = 20.0;
    if (pos.accuracy > leaveMeters) return;
    final anchor = _round.stayAnchor ??= pos;
    final moved = Geolocator.distanceBetween(
      anchor.latitude,
      anchor.longitude,
      pos.latitude,
      pos.longitude,
    );
    if (moved <= leaveMeters) return;
    _round.stayPutAsked = true;
    AppSnackbar.show(
      context,
      message: AppLocalizations.of(context).wantedStayPut,
      isDarkMode: _isDarkMode,
    );
  }

  /// 플레이그라운드 영역 이탈 여부 판단 → 이탈 시 진동 + 경고 배너
  ///
  /// 매 위치 업데이트마다 호출되어 구역 안/밖 전환을 감지한다.
  /// 구역 밖이면 경계까지의 거리를 setState로 갱신하여 배너에 실시간 반영한다.
  void _checkZoneExit(Position pos) {
    _trackZoneWarning(pos);
    // 게임 종료 또는 체포 상태에서는 불필요
    if (_gameOverDialogShown) return;
    final gameState = ref.read(gameEventProvider);
    if (gameState.arrestedParticipantIds.contains(widget.participantId)) return;

    final area = ref.read(gameAreaProvider(_gameId)).value;
    if (area == null) return;

    // 원형/폴리곤 무관하게 shape.contains로 판정 (분기는 AreaShape 내부에 은닉)
    final isOutside = !_judgedPlayground(area)
        .contains(GeoPoint(latitude: pos.latitude, longitude: pos.longitude));
    _round.zoneExitDetector.update(isOutside: isOutside);
  }

  /// 수감된 본인이 이번 수감 중 감옥에 들어갔다가 확실히 나가면 탈옥을 요청한다.
  ///
  /// 소켓 연결·동기화 여부는 보지 않는다 — 탈옥은 HTTP이고 서버가 수감·진행 여부를
  /// 다시 검증한다. 구역 이탈 감지와 같은 위치 콜백이라 백그라운드에서도 돈다.
  void _checkAutoEscape(Position pos) {
    if (!GameTeam.isRobber(_team) || _gameOverDialogShown || _isLeaving) {
      return;
    }
    final eventState = ref.read(gameEventProvider);
    final isJailed =
        !eventState.isGameOver &&
        shouldShowArrestLock(
          isRobber: true,
          isEventGame: ref.read(gameParticipantProvider)?.isEventGame ?? false,
          isArrested: eventState.arrestedParticipantIds.contains(
            widget.participantId,
          ),
          isEscaped: eventState.escapedParticipantIds.contains(
            widget.participantId,
          ),
          isMultiRound: _gameMode == GameMode.wanted,
        );
    if (!isJailed) return;
    final area = ref.read(gameAreaProvider(_gameId)).value;
    // 감옥 없는 방(술래잡기)은 자동 탈옥 판정 대상이 아니다
    final jail = area?.jail;
    if (area == null || jail == null) return;

    final detector = _round.jailEscapeDetector ??= JailEscapeDetector();
    final shouldEscape = detector.update(
      jail: jail,
      point: GeoPoint(latitude: pos.latitude, longitude: pos.longitude),
      accuracyInMeters: pos.accuracy,
      receivedAt: clock.now(),
    );
    if (shouldEscape) unawaited(_requestAutoEscape());
  }

  Future<void> _requestAutoEscape() async {
    final result = await ref
        .read(gameEventProvider.notifier)
        .escape(_gameId, widget.participantId);
    debugPrint('[자동탈옥] 요청 결과: ${result.name}');
    // 실패해도 입장 기록은 유지한다. 서버가 이미 풀었는지는 기존 동기화로 확인하고
    // (소켓 연결 시 실행), 계속 밖이면 판정기가 5초 뒤 다시 요청한다.
    if (result == EscapeRequestResult.failure && mounted) {
      unawaited(_syncGameStateOnReconnect());
    }
  }

  /// 구역 이탈 진입 처리: 진동(즉시 + 5초 주기 반복) + 배너 표시 + 지도 리다이렉트
  ///
  /// 참가자 화면이 떠있을 때 이탈하면 지도가 가려져 복귀 경로를 파악할 수 없으므로,
  /// 이탈 진입 시점에 지도 화면으로 강제 리다이렉트한다.
  void _onZoneExited() {
    if (!mounted) return;
    VibrationService.instance().zoneExit();
    _round.zoneExitVibrationTimer?.cancel();
    _round.zoneExitVibrationTimer = Timer.periodic(const Duration(seconds: 5), (
      _,
    ) {
      if (!mounted || !_round.zoneExitDetector.isOutside) return;
      VibrationService.instance().zoneExit();
    });
    setState(() {
      _round.isZoneExitWarningActive = true;
      _round.showParticipants = false;
    });
  }

  /// 구역 복귀 처리: 진동 Timer 정리 + 배너 숨김
  void _onZoneEntered() {
    _clearZoneExitWarning();
  }

  /// 외부 사유(체포·게임 종료·재연결 모달)로 이탈 경고 신호를 강제 정리
  ///
  /// `_onZoneEntered`와 달리 ZoneExitDetector 상태(isOutside)와 무관하게 호출되며,
  /// 진동 타이머만 cancel하고 시각 신호 플래그도 false로 내린다. ZoneExitDetector
  /// 자체 상태는 건드리지 않으므로, 외부 사유가 해제되면 다음 위치 업데이트에서
  /// 정상적으로 이탈 콜백이 다시 발화한다.
  void _clearZoneExitWarning() {
    _round.zoneExitVibrationTimer?.cancel();
    _round.zoneExitVibrationTimer = null;
    if (!mounted || !_round.isZoneExitWarningActive) return;
    setState(() => _round.isZoneExitWarningActive = false);
  }

  /// 재연결 모달 닫힘 후 보류된 구역 이탈 처리
  ///
  /// 모달 중 발생한 이탈(_round.pendingZoneExit)이 있고
  /// 여전히 구역 밖(_round.zoneExitDetector.isOutside)이면 진동·배너를 복구한다.
  /// 복귀했다면 플래그만 초기화하고 아무것도 하지 않는다.
  void _processPendingZoneExit() {
    if (!_round.pendingZoneExit) return;
    _round.pendingZoneExit = false;
    if (!mounted || !_round.zoneExitDetector.isOutside) return;
    // 체포 중에는 구역 이탈 경고를 켜지 않는다(_checkZoneExit와 같은 규칙).
    // 켜면 오른쪽 버튼 줄이 숨어 그 자리의 수감 버튼까지 사라진다.
    if (ref
        .read(gameEventProvider)
        .arrestedParticipantIds
        .contains(widget.participantId)) {
      return;
    }
    _onZoneExited();
  }

  /// 재연결 모달 표시 헬퍼 — 중복 표시 방지 및 N회 연속 끊김 재귀 처리
  ///
  /// 모달 .then() 콜백에서 재귀 호출하므로, 닫힘 애니메이션(~250ms) 중
  /// 발생한 끊김도 놓치지 않고 다시 표시할 수 있습니다.
  void _showReconnectModalIfNeeded() {
    // 게임 종료 다이얼로그 시퀀스 시작 후에는 재연결 모달 표시 금지
    // (_gameOverDialogShown은 disconnect()보다 먼저 세팅되므로 isGameOver 리셋 영향 없음)
    // 능동 퇴장 중에는 disconnect()가 동기 발화시키는 재연결 모달을 막는다
    if (!mounted ||
        _isReconnectModalShown ||
        _gameOverDialogShown ||
        _isLeaving) {
      return;
    }

    final currentState = ref.read(gameEventProvider);
    if (currentState.isGameOver ||
        (currentState.connectionState != StompConnectionState.disconnected &&
            currentState.connectionState != StompConnectionState.error)) {
      _processPendingZoneExit();
      return;
    }

    // 이탈 팝업이 떠 있거나 현재 구역 밖이라면, 재연결 모달이 닫힌 뒤
    // 팝업을 복구해야 함을 보류 플래그로 기록한다.
    // (ZoneExitDetector 는 상태 전환에만 콜백이 발화하므로 모달 종료 후
    //  위치 업데이트만으로는 자동 복구되지 않음)
    if (shouldMarkZoneExitAsPendingOnReconnect(
      isPopupShown: _round.isZoneExitWarningActive,
      isDetectorOutside: _round.zoneExitDetector.isOutside,
    )) {
      _round.pendingZoneExit = true;
    }

    // 재연결 모달 진입 시 진동·시각 신호를 모두 정리 (모달 위에 펄스/배너가 겹치는 것 방지)
    // 모달 닫힘 후 _processPendingZoneExit이 _round.pendingZoneExit 플래그를 보고 복구한다.
    _clearZoneExitWarning();
    _reconnectStateNotifier = ValueNotifier(currentState.connectionState);
    _isReconnectModalShown = true;
    ReconnectModal.show(
      context: context,
      isDarkMode: _isDarkMode,
      stateNotifier: _reconnectStateNotifier!,
      onReconnect: () {
        // dispose 후 모달이 화면에 남은 경우 ref 접근 크래시 방지
        if (!mounted) return;
        ref.read(gameEventProvider.notifier).manualReconnect();
        // 두 채널 모두 사용자 한 번 탭으로 복구되도록 Chat도 같이 재연결
        if (_allowsChat) {
          ref.read(chatProvider.notifier).manualReconnect();
        }
      },
    ).then((_) {
      _isReconnectModalShown = false;
      _reconnectStateNotifier?.dispose();
      _reconnectStateNotifier = null;
      _showReconnectModalIfNeeded();
    });
  }

  /// 현재 위치를 거리 무관하게 즉시 1회 전송
  Future<void> _sendPositionNow() async {
    if (ref
        .read(gameEventProvider)
        .arrestedParticipantIds
        .contains(widget.participantId)) {
      return;
    }
    final Position? pos;
    try {
      pos = await DeviceLocationService.getCurrentPosition();
    } catch (e) {
      debugPrint('[위치] 즉시 전송 위치 조회 실패: $e');
      return;
    }
    if (!mounted || pos == null) return;
    _gameEventDatasource?.publishLocation(_gameId, pos.latitude, pos.longitude);
    _lastSentPosition = pos;
  }

  Future<void> _moveToCurrentLocation() async {
    _isProgrammaticMove = true;
    setState(() => _isLocationFocused = true);
    final result =
        await _googleMapKey.currentState?.moveCameraToCurrentLocation() ??
        LocationCameraResult.failed;
    if (!mounted || result == LocationCameraResult.moved) return;
    _isProgrammaticMove = false;
    setState(
      () => _isLocationFocused = result == LocationCameraResult.initialized,
    );
  }

  void _toggleGrid() {
    setState(() => _showGrid = !_showGrid);
    _googleMapKey.currentState?.updateGrid(_showGrid ? _zoneGrid : null);
  }

  void _onMapCameraMoved() {
    _closePingCard();
    if (_isProgrammaticMove) {
      _isProgrammaticMove = false;
      return;
    }
    if (_isLocationFocused) {
      setState(() => _isLocationFocused = false);
    }
  }

  /// 맵 롱프레스 → 화면 좌표 변환 후 선택 카드 표시
  Future<void> _onMapLongPress(LatLng latLng) async {
    // 서버는 수배범의 핑을 버린다 — 찍힌 것처럼 보이지 않게 카드를 열지 않는다
    if (_gameMode == GameMode.wanted && !GameTeam.isPolice(_team)) return;
    final round = _round;
    // 서버는 원래 구역 기준이라 줄어든 구역 밖 핑을 말없이 버린다 — 앱이 먼저 막는다 (#668)
    final area = ref.read(gameAreaProvider(_gameId)).value;
    if (_round.shrinkAt != null &&
        area != null &&
        !_judgedPlayground(area).contains(
          GeoPoint(latitude: latLng.latitude, longitude: latLng.longitude),
        )) {
      AppSnackbar.show(
        context,
        message: AppLocalizations.of(context).pingOutsideShrunkZone,
      );
      return;
    }
    // 롱프레스 인식 즉시 1회 — offset/mounted 분기와 무관하게 발생(= "인식 시")
    VibrationService.instance().longPress();
    final offset = await _googleMapKey.currentState?.latLngToScreenOffset(
      latLng,
    );
    if (!mounted || offset == null || !identical(round, _round)) return;

    final size = MediaQuery.of(context).size;
    final clamped = Offset(
      offset.dx.clamp(60.w, size.width - 60.w),
      offset.dy.clamp(80.h, size.height - 80.h),
    );

    setState(() {
      _round.pendingPingLatLng = latLng;
      _round.pingCardOffset = clamped;
    });
  }

  void _closePingCard() {
    if (_round.pingCardOffset == null) return;
    setState(() {
      _round.pingCardOffset = null;
      _round.pendingPingLatLng = null;
    });
  }

  /// 발견/의심 선택 → addPing(rate-limit) → 카드 닫기
  void _onSelectPing(PingType type) {
    final latLng = _round.pendingPingLatLng;
    if (latLng == null) return;
    final ok = ref
        .read(pingProvider.notifier)
        .addPing(
          type: type,
          latitude: latLng.latitude,
          longitude: latLng.longitude,
          gameId: _gameId,
        );
    _closePingCard();
    if (ok) _announcePingInTeamChat(type, latLng);
    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).pingCooldownNotice),
        ),
      );
    }
  }

  /// 격자를 켠 상태면 핑 찍은 칸을 팀 채팅에도 내 이름으로 올린다 (#636)
  ///
  /// 핑은 2.5초면 사라지므로 그때 지도를 안 보던 팀원도 채팅으로 알 수 있게 한다.
  /// 보낼지·어느 칸인지는 [PingChatPolicy]가 정한다.
  void _announcePingInTeamChat(PingType type, LatLng latLng) {
    if (!_allowsChat) return;
    final cell = _pingChatPolicy.cellToAnnounce(
      grid: _showGrid ? _zoneGrid : null,
      type: type,
      point: GeoPoint(latitude: latLng.latitude, longitude: latLng.longitude),
      now: clock.now(),
    );
    if (cell == null || !mounted) return;

    final l10n = AppLocalizations.of(context);
    final message = switch ((type, GameTeam.isPolice(_team))) {
      (PingType.found, true) => byMode(
        _gameMode,
        classic: l10n.pingChatFoundRobber(cell),
        tag: l10n.pingChatFoundRobberTag(cell),
        zombie: l10n.pingChatFoundRobberTag(cell), // 좀비 모드에서는 이 화면이 없다
        wanted: l10n.pingChatFoundRobberWanted(cell),
      ),
      (PingType.suspect, true) => byMode(
        _gameMode,
        classic: l10n.pingChatSuspectRobber(cell),
        tag: l10n.pingChatSuspectRobberTag(cell),
        zombie: l10n.pingChatSuspectRobberTag(cell), // 좀비 모드에서는 이 화면이 없다
        wanted: l10n.pingChatSuspectRobberWanted(cell),
      ),
      (PingType.found, false) => byMode(
        _gameMode,
        classic: l10n.pingChatFoundCops(cell),
        tag: l10n.pingChatFoundCopsTag(cell),
        zombie: l10n.pingChatFoundCopsTag(cell), // 좀비 모드에서는 이 화면이 없다
      ),
      (PingType.suspect, false) => byMode(
        _gameMode,
        classic: l10n.pingChatSuspectCops(cell),
        tag: l10n.pingChatSuspectCopsTag(cell),
        zombie: l10n.pingChatSuspectCopsTag(cell), // 좀비 모드에서는 이 화면이 없다
      ),
    };
    _chatNotifier?.sendMessage(
      gameId: _gameId,
      message: message,
      scope: ChatScope.team,
    );
  }

  /// 서버가 내려준 시각을 이 폰 시계 기준으로 옮긴다. 시각을 모르면 null.
  DateTime? _toDeviceTime(DateTime? serverTime) =>
      serverTime == null ? null : ServerClock.instance.toDevice(serverTime);

  /// 게임 규칙 (앱바 우측 info 버튼)
  ///
  /// 시작 때 본 장면을 내 팀 테마로 다시 띄운다. 시작 시각을 모르면 예전 다이얼로그.
  /// 현상수배는 장면의 규칙이 맞지 않아 늘 다이얼로그다.
  void _showGameRulesDialog() {
    // 역할 배너를 기다리는 동안 다이얼로그를 열면 배너가 그 뒤에 깔린다
    if (_round.roleBannerTimer?.isActive ?? false) return;
    // 다이얼로그 열기 전 포커스 해제 — 다이얼로그 닫힘 시
    // 채팅 입력 TextField로 포커스가 복원되어 시트가 올라오는 현상 방지
    FocusScope.of(context).unfocus();
    final info = ref.read(gameParticipantProvider);
    final start =
        _round.introStartTime ??
        _toDeviceTime(IsoTimestampParser.parse(info?.gameStartTime));
    if (start == null || _gameMode == GameMode.wanted) {
      GameRulesContent.showAsDialog(
        context,
        isDarkMode: _isDarkMode,
        locationRevealIntervalMinutes: info?.locationRevealIntervalMinutes,
        gameMode: _gameMode,
        wanted: info?.wanted,
        maxParticipants: info?.maxParticipants,
        radioEnabled: info?.radioEnabled ?? false,
        // 현상수배의 참가 정보에는 시간에 따라 줄어드는 축소만 남아 늘 꺼짐이다 — 방 설정을 본다
        shrinkEnabled: _gameMode == GameMode.wanted
            ? _wantedSettings?.shrinkFinalRadiusInMeters != null
            : info?.shrinkEnabled ?? false,
      );
      return;
    }
    showGeneralDialog<void>(
      context: context,
      barrierDismissible: false,
      barrierColor: DialogAnimation.barrierColor,
      transitionDuration: DialogAnimation.duration,
      transitionBuilder: DialogAnimation.buildTransition,
      pageBuilder: (dialogContext, _, _) => ChaseScene(
        mode: ChaseSceneMode.rulesReplay,
        gameMode: _gameMode,
        isPolice: GameTeam.isPolice(_team),
        gameStartTime: start,
        policeWaitMinutes: info?.policeWaitMinutes ?? 0,
        revealMinutes: info?.locationRevealIntervalMinutes ?? 5,
        roundTimeMinutes: info?.roundTimeMinutes,
        onClose: () => Navigator.of(dialogContext).pop(),
      ),
    );
  }

  /// 구역 경계 Circle 오버레이 (원형 구역만 해당)
  ///
  /// 폴리곤 구역은 [_buildAreaBorderPolygons]가 담당한다.
  Set<Circle> _buildAreaCircles(GameAreaEntity area, {CircleShape? current}) {
    final circles = <Circle>{};
    // 축소 중이면 지금 차수의 원을 그린다 (#668)
    final playground = current ?? area.playground;
    if (playground is CircleShape) {
      circles.add(
        Circle(
          circleId: const CircleId('playground'),
          center: LatLng(
            playground.center.latitude,
            playground.center.longitude,
          ),
          radius: playground.radiusInMeters,
          fillColor: AppColors.transparent,
          strokeColor: AppColors.blue800,
          strokeWidth: 2,
          consumeTapEvents: false,
        ),
      );
    }
    final jail = area.jail;
    if (jail is CircleShape) {
      circles.add(
        Circle(
          circleId: const CircleId('jail'),
          center: LatLng(jail.center.latitude, jail.center.longitude),
          radius: jail.radiusInMeters,
          fillColor: AppColors.transparent,
          strokeColor: AppColors.red500,
          strokeWidth: 2,
          consumeTapEvents: false,
        ),
      );
    }
    return circles;
  }

  /// 구역 경계 Polygon 오버레이 (다각형 구역만 해당)
  Set<Polygon> _buildAreaBorderPolygons(GameAreaEntity area) {
    final polygons = <Polygon>{};
    final playground = area.playground;
    if (playground is PolygonShape) {
      polygons.add(
        Polygon(
          polygonId: const PolygonId('playground_border'),
          points: [
            for (final p in playground.points) LatLng(p.latitude, p.longitude),
          ],
          fillColor: AppColors.transparent,
          strokeColor: AppColors.blue800,
          strokeWidth: 2,
          consumeTapEvents: false,
        ),
      );
    }
    final jail = area.jail;
    if (jail is PolygonShape) {
      polygons.add(
        Polygon(
          polygonId: const PolygonId('jail_border'),
          points: [
            for (final p in jail.points) LatLng(p.latitude, p.longitude),
          ],
          fillColor: AppColors.transparent,
          strokeColor: AppColors.red500,
          strokeWidth: 2,
          consumeTapEvents: false,
        ),
      );
    }
    return polygons;
  }

  /// 위경도 원을 [points]개 꼭짓점 다각형으로 근사 — 시야 그림자와 같은 계산을 쓴다
  List<LatLng> _approximateCircle(
    LatLng center,
    double radiusMeters, {
    int points = 64,
  }) => approximateCircle(center, radiusMeters, points: points);

  /// 구역 경계·외부 딤·축소 표시를 한 번에 다시 그린다.
  /// [circle]을 주면 그 원을 지금 원으로 그린다(줄어드는 중간 원). 다음 경계 점선은 다 줄어든 뒤에 보인다.
  void _drawArea(GameAreaEntity area, {CircleShape? circle}) {
    final shrink = _round.shrinkController?.current;
    final current = circle ?? shrink?.current ?? _round.fixedCircle;
    _round.drawnShrinkCircle = current;
    final map = _googleMapKey.currentState;
    map?.updateAreaCircles(_buildAreaCircles(area, current: current));
    map?.updateAreaPolygons({
      ..._buildAreaBorderPolygons(area),
      ..._buildOutsideOverlay(area),
      ..._buildShrinkLostArea(area, shrink, current: current),
    });
    map?.updateBoundaryPolylines(
      circle == null ? _buildNextBoundary(shrink) : const {},
    );
    // 시야 안개도 구역이 줄어드는 만큼 같이 줄이고, 줄어든 판정 반경 밖 상대 마커는 바로 뺀다 (#754)
    _refreshVision();
  }

  /// 축소로 잃은 땅 = 원래 원 − 지금 원. 원래 구역 밖은 기존 검정 딤이 그대로 덮는다 (#668)
  Set<Polygon> _buildShrinkLostArea(
    GameAreaEntity area,
    ShrinkState? shrink, {
    CircleShape? current,
  }) {
    final start = area.playground;
    final now = current ?? shrink?.current;
    if (now == null || start is! CircleShape) return {};
    if (now.radiusInMeters >= start.radiusInMeters) return {};
    return {
      Polygon(
        polygonId: const PolygonId('shrink_lost'),
        points: _approximateCircle(
          LatLng(start.center.latitude, start.center.longitude),
          start.radiusInMeters,
        ),
        holes: [
          _approximateCircle(
            LatLng(now.center.latitude, now.center.longitude),
            now.radiusInMeters,
          ).reversed.toList(),
        ],
        fillColor: AppColors.redAlpha30,
        strokeWidth: 0,
        consumeTapEvents: false,
      ),
    };
  }

  /// 다음 축소 경계 점선. 최종 구역이면 없다.
  Set<Polyline> _buildNextBoundary(ShrinkState? shrink) {
    final next = shrink?.next;
    if (next == null) return {};
    final points = _approximateCircle(
      LatLng(next.center.latitude, next.center.longitude),
      next.radiusInMeters,
    );
    return {
      Polyline(
        polylineId: const PolylineId('shrink_next'),
        points: [...points, points.first],
        // 지금 경계(blue800 실선)와 색부터 갈라야 묻히지 않는다 — blue500·두께 2·6/6은 실기기에서
        // 잘 안 보였다 (#668 시안 16-B)
        color: _isDarkMode ? AppColors.white : AppColors.black700,
        width: 3,
        patterns: [PatternItem.dash(12), PatternItem.gap(8)],
        consumeTapEvents: false,
      ),
    };
  }

  /// 축소 시계를 만든다. 축소값은 참가자 상태가 아니라 게임 정보 조회값을 쓴다 —
  /// 대기방을 거쳐 들어오면 [_initSettingsFromApiIfNeeded]가 조회를 건너뛰기 때문이다.
  Future<void> _setUpShrink(GameAreaEntity area) async {
    if (widget.isDummy) return;
    final round = _round;
    // 구역 로드·시작 시각 수신이 겹쳐 두 번 돌면 마지막 호출만 남긴다 — 컨트롤러가 둘이면
    // 알림이 두 번 나가고 카메라 연출이 겹쳐 이동 제한이 풀린다
    final gen = ++_shrinkGen;
    _round.shrinkRetryTimer?.cancel();
    final GameSettingsResponse settings;
    try {
      // 대기방이 살려 둔 캐시는 끊긴 동안 놓친 설정 변경을 모른다 — 새로 받는다.
      // 현상수배는 이 화면에서 한 번 받은 값을 계속 쓴다
      settings =
          _wantedSettings ??
          await ref.refresh(fetchGameSettingsProvider(_gameId).future);
      if (settings.gameMode == GameMode.wanted) _wantedSettings = settings;
    } catch (e) {
      debugPrint('[GamePage] ⚠️ 구역 축소 설정 조회 실패: $e');
      // 한 번 실패로 그 판 내내 이 폰만 축소가 꺼지지 않게 다시 조회한다
      if (mounted && gen == _shrinkGen && identical(round, _round)) {
        _scheduleShrinkRetry(area);
      }
      return;
    }
    if (!mounted || gen != _shrinkGen || !identical(round, _round)) return;
    _fillWantedRules(settings);
    // 참가자 상태는 조회 뒤에 읽고, 앱을 다시 켜 아직 비어 있으면 조회값으로 채운다
    final info = ref.read(gameParticipantProvider);
    final inputs = resolveShrinkInputs(
      eventStart: ref.read(gameEventProvider).gameStartTime,
      participantStart: info?.gameStartTime,
      participantRound: info?.roundTimeMinutes,
      participantWait: info?.policeWaitMinutes,
      infoStart: settings.gameStartTime,
      infoRound: settings.roundDurationMinutes,
      infoWait: settings.policeWaitMinutes,
    );
    // 현상수배는 시간에 따라 줄지 않는다 — 판 번호로 정한 원이 판 내내 간다. 원형이 아니면 원래 구역
    final isWanted = _gameMode == GameMode.wanted;
    final wanted = ref.read(gameEventProvider).wantedRound;
    final fixed = switch (area.playground) {
      final CircleShape start when isWanted => wantedPlayground(
        start: start,
        finalRadiusInMeters: settings.shrinkFinalRadiusInMeters,
        round: wanted?.wantedRound ?? 1,
        totalRounds: wanted?.totalRounds ?? 1,
      ),
      _ => null,
    };
    final ShrinkState Function(DateTime now)? at;
    if (!isWanted) {
      at = shrinkClockFor(
        area: area,
        finalRadius: settings.shrinkFinalRadiusInMeters,
        start: inputs.start,
        roundDurationMinutes: inputs.round,
        policeWaitMinutes: inputs.wait,
      );
    } else if (fixed != null) {
      at = (_) =>
          ShrinkState(stage: 0, current: fixed, nextAt: null, next: null);
    } else {
      at = null;
    }
    // 현상수배는 축소를 꺼도 구역 밖 경고를 센다. 몇 판인지 모르면 아직 세지 않는다 — 설정의 시작
    // 시각은 첫 판 것이라, 그 키로 0을 저장하면 앱을 다시 켜기 전에 쌓은 이번 판 시간이 지워진다
    final flow = await _loadZoneWarning(
      enabled: isWanted ? wanted != null : at != null,
      start: inputs.start,
    );
    if (!mounted || gen != _shrinkGen || !identical(round, _round)) return;
    _round.shrinkController?.dispose();
    _round.shrinkController = null;
    setState(() {
      _round.shrinkAt = at;
      _round.fixedCircle = fixed;
      _round.shrinkStart = inputs.start;
      _round.warningFlow = flow;
    });
    _round.zoneWarningTicker?.cancel();
    _round.zoneWarningTicker = flow == null
        ? null
        : Timer.periodic(const Duration(seconds: 1), (_) => _tickZoneWarning());
    // 잠금 화면 현황이 네트워크 없이 축소 여부를 알게 남긴다
    ref
        .read(gameParticipantProvider.notifier)
        .setShrinkEnabled(!isWanted && at != null);
    if (isWanted) {
      _drawArea(area);
      // 가만히 서 있으면 위치가 거의 안 오고, 다시 검사시킬 축소 시계도 없다
      if (_lastZonePosition case final pos?) _checkZoneExit(pos);
      return;
    }
    if (at == null) {
      _drawArea(area);
      // 축소는 켜졌는데 시작 시각을 아직 못 받았다 — 원래 구역으로 판정하며 다시 조회한다 (DEC-0149)
      if (settings.shrinkFinalRadiusInMeters != null && inputs.start == null) {
        _scheduleShrinkRetry(area);
      }
      return;
    }
    // 대입한 뒤에 start한다 — `..start()`는 대입보다 먼저 돌아, 첫 그리기에서 _drawArea가
    // 컨트롤러를 못 보고 다음 경계 점선 없이 그렸다(실기기에서 1차 축소 전 점선이 안 보임)
    final controller = ShrinkController(
      stateAt: at,
      onChange: (state, {required animate}) {
        if (!mounted) return;
        if (!animate) {
          _drawArea(area);
          // 재진입·복귀로 놓친 축소에 밀려났을 수 있다 — 가만히 서 있으면 위치가 거의 안 와서
          // 다음 위치까지 배너·경고가 시작되지 않는다
          if (_lastZonePosition case final pos?) _checkZoneExit(pos);
          return;
        }
        _announceShrink(state);
        unawaited(_playShrinkMoment(area, state));
      },
    );
    _round.shrinkController = controller;
    controller.start();
  }

  void _scheduleShrinkRetry(GameAreaEntity area) {
    _round.shrinkRetryTimer?.cancel();
    _round.shrinkRetryTimer = Timer(
      const Duration(seconds: 5),
      () => unawaited(_setUpShrink(area)),
    );
  }

  /// 경고 누적을 준비한다. 같은 라운드면 앱을 다시 켜도 이어서 센다 (게임 id + 시작 시각 2초).
  /// 같은 라운드를 다시 준비하는 거면(시작 시각을 늦게 받은 경우) 지금 세던 흐름을 그대로 쓴다.
  Future<ZoneWarningFlow?> _loadZoneWarning({
    required bool enabled,
    required DateTime? start,
  }) async {
    final isEvent = ref.read(gameParticipantProvider)?.isEventGame ?? false;
    if (!enabled || isEvent || !GameTeam.isRobber(_team)) return null;
    final current = _round.warningFlow;
    final prevStart = _round.shrinkStart;
    if (current != null &&
        prevStart != null &&
        start != null &&
        start.difference(prevStart).abs() <= const Duration(seconds: 2)) {
      return current;
    }
    final store =
        _warningStore ??
        ZoneWarningLocalDataSource(await SharedPreferences.getInstance());
    _warningStore = store;
    final restored = await store.load(gameId: _gameId, startedAt: start);
    return ZoneWarningFlow(restoredSeconds: restored);
  }

  /// 위치마다 구역 밖 경고를 센다. 3번이면 강제 체포를 한 번 부른다 (#668).
  void _trackZoneWarning(Position pos) {
    _lastZonePosition = pos;
    final flow = _round.warningFlow;
    if (flow == null) return;
    final area = ref.read(gameAreaProvider(_gameId)).value;
    final eligible = _zoneWarningEligible(area);
    // "플레이그라운드를 벗어났어요" 배너(_checkZoneExit)와 같은 판정 — 배너가 떠 있는데 숫자가
    // 멈춰 있으면 이상하다(실기기). GPS 오차로 경계에서 잠깐 쌓이는 시간도 20초·1분 누적에 들어간다.
    final counts =
        eligible &&
        area != null &&
        !_judgedPlayground(
          area,
        ).contains(GeoPoint(latitude: pos.latitude, longitude: pos.longitude));
    final now = clock.now();
    _afterZoneWarningStep(
      flow,
      flow.onPosition(eligible: eligible, countsAsOutside: counts, at: now),
      now,
    );
  }

  /// 수감·종료 동안은 세지 않는다 — 탈옥 직후 수감 시간이 한꺼번에 더해지지 않게
  bool _zoneWarningEligible(GameAreaEntity? area) {
    final gameState = ref.read(gameEventProvider);
    return area != null &&
        !_gameOverDialogShown &&
        !gameState.isGameOver &&
        !gameState.arrestedParticipantIds.contains(widget.participantId);
  }

  /// 1초 틱 — 마지막 위치의 안/밖 그대로 이어 센다
  void _tickZoneWarning() {
    final flow = _round.warningFlow;
    if (!mounted || flow == null) return;
    final area = ref.read(gameAreaProvider(_gameId)).value;
    final now = clock.now();
    _afterZoneWarningStep(
      flow,
      flow.onTick(eligible: _zoneWarningEligible(area), at: now),
      now,
    );
  }

  /// 누적을 저장하고, 3번째 경고면 강제 체포를 부른다
  void _afterZoneWarningStep(
    ZoneWarningFlow flow,
    bool shouldArrest,
    DateTime now,
  ) {
    final start = _round.shrinkStart;
    if (start != null && flow.shouldSave(now)) {
      flow.markSaved(now);
      unawaited(
        _warningStore?.save(
          gameId: _gameId,
          startedAt: start,
          outsideSeconds: flow.outsideSeconds,
        ),
      );
    }
    if (shouldArrest) unawaited(_requestForceArrest(flow));
  }

  Future<void> _requestForceArrest(ZoneWarningFlow flow) async {
    final round = _round;
    final result = await ref
        .read(gameEventProvider.notifier)
        .forceArrest(_gameId);
    if (!identical(round, _round)) return;
    flow.onForceArrestResult(result);
    if (result == ForceArrestResult.retry) return;
    unawaited(_warningStore?.clear());
    // 응답만 잃었거나 이미 끝난 경우 — 서버 상태로 맞춘다
    if (result == ForceArrestResult.terminal && mounted) {
      unawaited(_syncGameStateOnReconnect());
    }
  }

  /// 앱바 경고 줄. 구역 밖 배너가 떠 있는 동안만.
  ({int count, Duration untilNext})? _zoneWarningAt(DateTime now) {
    final flow = _round.warningFlow;
    if (flow == null || !_round.isZoneExitWarningActive) return null;
    return (count: flow.warnings, untilNext: flow.untilNextWarningAt(now));
  }

  /// 축소 순간 연출 — 모든 차수가 같은 기울기 연출. 하던 일을 끊는 상황이면 원만 바꾼다.
  Future<void> _playShrinkMoment(GameAreaEntity area, ShrinkState state) async {
    final isFinal = state.stage >= 4;
    final round = _round;
    void shrinkNow() {
      // 카메라 연출을 기다린 뒤에 불릴 수 있다 — 그 사이 판이 바뀌었으면 그리지 않는다
      if (!mounted || !identical(round, _round)) return;
      _tweenShrink(area, from: _round.drawnShrinkCircle, to: state.current);
      VibrationService.instance().zoneShrink(isFinal: isFinal);
      unawaited(_pulseIfPushedOut(state));
      // 가만히 서 있으면 GPS 틱이 드물다 — 밀려났으면 배너·경고를 바로 시작한다
      if (_lastZonePosition case final pos?) _checkZoneExit(pos);
    }

    final animation = shrinkAnimationFor(
      stage: state.stage,
      appVisible: _appVisible,
      qrOpen: _isQrOpen,
      chatOpen: _round.showChat,
      participantsOpen: _round.showParticipants,
    );
    final map = _googleMapKey.currentState;
    if (animation == ShrinkAnimation.none || map == null) {
      shrinkNow();
      return;
    }
    // 시작 구역 전체가 보이게 넓혀서 줄어드는 폭이 한눈에 들어오게 한다
    final start = area.playground as CircleShape;
    await map.playShrinkCamera(
      center: LatLng(
        state.current.center.latitude,
        state.current.center.longitude,
      ),
      fitRadiusMeters: start.radiusInMeters,
      onShrink: shrinkNow,
    );
  }

  /// 원이 한 번에 바뀌지 않고 [_shrinkTweenDuration] 동안 줄어들게 그린다
  void _tweenShrink(
    GameAreaEntity area, {
    required CircleShape? from,
    required CircleShape to,
  }) {
    _round.shrinkTweenTimer?.cancel();
    if (from == null) {
      _drawArea(area);
      return;
    }
    final startedAt = clock.now();
    _round.shrinkTweenTimer = Timer.periodic(const Duration(milliseconds: 40), (
      t,
    ) {
      if (!mounted) return t.cancel();
      final p =
          clock.now().difference(startedAt).inMilliseconds /
          _shrinkTweenDuration.inMilliseconds;
      if (p >= 1) {
        t.cancel();
        _drawArea(area);
        return;
      }
      // 처음엔 빠르게, 끝에선 천천히 (easeOutCubic)
      final eased = 1 - math.pow(1 - p, 3).toDouble();
      _drawArea(area, circle: lerpCircle(from, to, eased));
    });
  }

  static const _shrinkTweenDuration = Duration(milliseconds: 900);

  /// 새 경계 밖에 놓였으면 내 위치에 빨간 링 두 번
  Future<void> _pulseIfPushedOut(ShrinkState state) async {
    final round = _round;
    final pos = _lastZonePosition;
    if (pos == null) return;
    final latLng = LatLng(pos.latitude, pos.longitude);
    if (state.current.contains(
      GeoPoint(latitude: pos.latitude, longitude: pos.longitude),
    )) {
      return;
    }
    final offset = await _googleMapKey.currentState?.latLngToScreenOffset(
      latLng,
    );
    if (!mounted || offset == null || !identical(round, _round)) return;
    setState(() {
      _round.shrinkPulseAt = offset;
      _round.shrinkPulseKey = UniqueKey();
    });
  }

  /// 축소 순간: 시스템 채팅 + 공지 배너, 백그라운드면 로컬 알림 (DEC-0148)
  void _announceShrink(ShrinkState state) {
    final l10n = AppLocalizations.of(context);
    final message = state.stage >= 4
        ? l10n.gameShrinkFinalNotice
        : l10n.gameShrinkNotice(state.stage);
    ref
        .read(chatProvider.notifier)
        .addSystemMessage(gameId: _gameId, message: message);
    ref.read(gameEventProvider.notifier).setBannerMessage(message);
    if (!_appVisible) {
      unawaited(
        LocalNotificationsService.instance().showNotification(
          l10n.shrinkTitle,
          message,
          null,
        ),
      );
    }
  }

  /// 판정에 쓸 지금의 플레이그라운드. 타이머보다 위치 콜백이 먼저 와도 맞도록 그 자리에서 계산한다.
  AreaShape _judgedPlayground(GameAreaEntity area) =>
      _round.shrinkAt?.call(clock.now()).current ?? area.playground;

  /// 플레이그라운드 외부 영역 반투명 오버레이 폴리곤 생성
  Set<Polygon> _buildOutsideOverlay(GameAreaEntity area) {
    final c = area.playground.centroid;
    const delta = 2.0;
    final outerBounds = [
      LatLng(c.latitude + delta, c.longitude - delta),
      LatLng(c.latitude + delta, c.longitude + delta),
      LatLng(c.latitude - delta, c.longitude + delta),
      LatLng(c.latitude - delta, c.longitude - delta),
    ];

    // hole은 outer와 반대 방향 감김이 필요 — 원 근사·폴리곤 모두 reversed 적용
    final hole = area.playground.when(
      circle: (center, radius) => _approximateCircle(
        LatLng(center.latitude, center.longitude),
        radius,
      ).reversed.toList(),
      polygon: (points) =>
          [for (final p in points) LatLng(p.latitude, p.longitude)].reversed
              .toList(),
    );

    return {
      Polygon(
        polygonId: const PolygonId('outside_overlay'),
        points: outerBounds,
        holes: [hole],
        fillColor: AppColors.black.withValues(alpha: 0.4),
        strokeWidth: 0,
        consumeTapEvents: false,
      ),
    };
  }

  /// 현상수배 보안관 마커. 보안관은 2초 채널만, 수배범은 공개 주기에 온 위치만 본다.
  /// 나와 나간 사람은 뺀다.
  void _drawChasers() {
    if (_gameMode != GameMode.wanted || _gameOverDialogShown) return;
    final event = ref.read(gameEventProvider);
    final Map<int, ({GeoPoint point, bool isStale})> chasers;
    if (GameTeam.isPolice(_team)) {
      chasers = ref.read(chaserPositionsProvider);
    } else {
      final revealed = splitRevealed(
        event.robberLocations,
        event.revealedTeams,
      ).chasers;
      chasers = {
        for (final MapEntry(:key, :value) in revealed.entries)
          key: (
            point: GeoPoint(
              latitude: value.latitude,
              longitude: value.longitude,
            ),
            isStale: false,
          ),
      };
    }
    _googleMapKey.currentState?.updateChaserMarkers({
      for (final MapEntry(key: id, value: chaser) in chasers.entries)
        if (id != widget.participantId &&
            !event.leftParticipantIds.contains(id))
          id: (
            position: LatLng(chaser.point.latitude, chaser.point.longitude),
            isStale: chaser.isStale,
          ),
    });
  }

  /// LOCATION_REVEAL 수신 시 도둑 위치 마커 갱신
  ///
  /// 경찰팀에게는 빨간 dot, 도둑팀에게는 초록 dot으로 표시한다.
  void _updateRobberMarkers(Map<int, LatLngModel> locations) {
    final latLngs = locations.map(
      (id, model) => MapEntry(id, LatLng(model.latitude, model.longitude)),
    );
    _googleMapKey.currentState?.updateRobberMarkers(
      latLngs,
      isPolice: GameTeam.isPolice(_team),
    );
  }

  /// 좀비 모드: 공개된 양 팀 위치 중 같은 편은 전부, 상대는 내 편 시야 반경 안만 그린다.
  ///
  /// 반경은 서버 값에 구역 비율을 곱한다(DEC-0214). 공개 위치가 없어도 반경이 있으면 시야 안개는 그린다.
  void _refreshVision() {
    if (!_gameMode.revealsBothTeams) return;
    final map = _googleMapKey.currentState;
    if (map == null) return;
    final state = ref.read(gameEventProvider);
    final myTeam = _team;
    final isPolice = GameTeam.isPolice(myTeam);
    final serverRadius = visionRadiusFor(
      isPolice: isPolice,
      chaserRadiusMeters: state.chaserVisionRadiusMeters,
      runnerRadiusMeters: state.runnerVisionRadiusMeters,
    );
    // 내가 감염되면 팀이 먼저 바뀌고 새 반경(GET /state)은 나중에 온다 — 생존자 반경에서
    // 커지는 애니메이션 없이 다크 전환과 함께 좀비 반경으로 바꾼다
    final now = clock.now();
    if (_visionTeam != null && _visionTeam != myTeam) {
      _visionSnapUntil = now.add(_visionSnapWindow);
    }
    _visionTeam = myTeam;
    final snapUntil = _visionSnapUntil;
    _visionAnimator.setTarget(
      serverRadius?.toDouble(),
      at: now,
      snap: snapUntil != null && now.isBefore(snapUntil),
    );
    // 상대가 보이는지는 그림 애니메이션을 기다리지 않고 목표 반경으로 바로 정한다
    final radius = serverRadius == null
        ? null
        : (serverRadius * _zoneRatio(drawn: false)).round();
    final visible = visibleReveals(
      reveals: {
        for (final MapEntry(key: id, value: loc)
            in state.robberLocations.entries)
          if (state.revealedTeams[id] case final team?)
            id: (
              team: team,
              point: GeoPoint(latitude: loc.latitude, longitude: loc.longitude),
            ),
      },
      myParticipantId: widget.participantId,
      myTeam: myTeam,
      myPosition: _myPosition,
      visionRadiusMeters: radius,
    );
    final allies = {
      for (final id in visible.keys)
        if (state.revealedTeams[id] == myTeam) id,
    };
    final last = _round.lastVision;
    if (last == null ||
        !mapEquals(last.visible, visible) ||
        !setEquals(last.allies, allies)) {
      _round.lastVision = (visible: visible, allies: allies);
      map.updateRobberMarkers(
        visible.map((id, p) => MapEntry(id, LatLng(p.latitude, p.longitude))),
        isPolice: isPolice,
        allyIds: allies,
      );
    }
    _drawVision();
  }

  /// 시야 안개를 지금 프레임으로 그린다. 서버 반경이 움직이는 동안은 40ms마다 다시 그린다.
  /// 화면 반경 = 서버 반경(애니메이션) × 지금 그려진 구역 비율(축소 원 애니메이션) — 둘을 따로 움직여
  /// 축소 중 감염 같은 겹침도 그대로 이어진다.
  void _drawVision() {
    if (!_gameMode.revealsBothTeams) return;
    final map = _googleMapKey.currentState;
    if (map == null) return;
    final now = clock.now();
    final frame = _visionAnimator.frameAt(now);
    final me = _myPosition;
    map.updateVisionCircle(
      center: me == null ? null : LatLng(me.latitude, me.longitude),
      radiusMeters: frame == null
          ? null
          : frame.radius * _zoneRatio(drawn: true),
      // 안개는 지금 그려진(줄어드는 중인) 구역 안에만 깐다(#759)
      zone:
          _round.drawnShrinkCircle ??
          ref.read(gameAreaProvider(_gameId)).value?.playground,
      opacity: frame?.opacity ?? 1,
    );
    if (!_visionAnimator.isAnimatingAt(now)) {
      _visionTimer?.cancel();
      _visionTimer = null;
    } else {
      _visionTimer ??= Timer.periodic(const Duration(milliseconds: 40), (_) {
        if (mounted) _drawVision();
      });
    }
  }

  /// 지금 구역 반경 ÷ 처음 구역 반경. 서버 시야는 처음 구역으로 계산되고 축소는 앱만 안다(DEC-0145).
  /// [drawn]이면 지도에 그려진(줄어드는 중인) 원, 아니면 지금 시각의 판정 원.
  /// 축소가 없거나 원이 아니면 1.
  double _zoneRatio({required bool drawn}) {
    final area = ref.read(gameAreaProvider(_gameId)).value;
    if (area?.playground case final CircleShape start?) {
      final current = drawn
          ? _round.drawnShrinkCircle
          : _judgedPlayground(area!);
      if (current case final CircleShape now? when start.radiusInMeters > 0) {
        return now.radiusInMeters / start.radiusInMeters;
      }
    }
    return 1;
  }

  /// 게임 종료 다이얼로그를 띄우기 전 화면/소켓/위치 리소스를 정리한다.
  void _prepareGameOverPresentation() {
    // 종료 시점에 구역 밖이었다면 진동 타이머·시각 신호가 살아있을 수 있다.
    // 결과 다이얼로그 위에 펄스/배너가 깜빡이고 진동이 폭주하지 않도록 정리한다.
    _clearZoneExitWarning();
    _shrinkGen++;
    _round.shrinkController?.dispose();
    _round.shrinkTweenTimer?.cancel();
    _round.shrinkRetryTimer?.cancel();
    _round.zoneWarningTicker?.cancel();
    _round.timeUpTimer?.cancel();
    if (mounted) {
      setState(() {
        _round.isGrace = false;
        _round.showRoundScene = false;
      });
    }

    // 현상수배: 위치 전송을 멈추고 보안관 마커를 지운다
    _wantedUploadTimer?.cancel();
    ref.read(chaserPositionsProvider.notifier).clear();
    // 수배범의 보안관 마커는 provider가 아니라 공개 위치에서 와서 지도에서도 지운다
    _googleMapKey.currentState?.updateChaserMarkers(const {});

    // 위치 스트림 종료 전에 누적 경로/거리의 종료 시각을 확정한다.
    if (!widget.isDummy) _recordNotifier.markEnd(DateTime.now());

    // iOS 파란 위치 인디케이터 즉시 해제: 게임 종료 이후 위치 수집 불필요.
    // dispose()까지 미루면 결과 다이얼로그 표시 시간 내내 인디케이터가 유지된다.
    _locationSubscription?.cancel();
    _locationSubscription = null;

    // 채팅 알림 상태 초기화 (다음 게임에서 기본값 ON으로 시작)
    ref.invalidate(chatNotificationEnabledProvider);
    // STOMP 구독 즉시 해제 (늦게 도달하는 이벤트 차단).
    // disconnect()는 시각 상태(arrestedParticipantIds 등)를 보존하므로,
    // 참가자 목록 오버레이는 마지막 체포 스냅샷을 유지한다.
    ref.read(chatProvider.notifier).disconnectChat();
    ref.read(gameEventProvider.notifier).disconnect();
    // 혹시 열려있는 다른 팝업/다이얼로그 모두 닫기
    if (mounted) {
      Navigator.of(context).popUntil((route) => route is! PopupRoute);
    }
  }

  /// GAME_OVER 이벤트를 놓쳤지만 REST 상태로 종료가 감지된 경우의 중립 fallback.
  Future<void> _showMissedGameOverFallbackDialog() async {
    if (_gameOverDialogShown) return;
    _gameOverDialogShown = true;

    debugPrint('[GamePage] GAME_OVER 유실 fallback 다이얼로그 표시');
    _prepareGameOverPresentation();

    // 유실 fallback 경로도 이탈 시 광고 노출 대상 (더미 모드 제외)
    if (!widget.isDummy) {
      unawaited(ref.read(adServiceProvider).preloadGameEndInterstitial());
    }

    if (!mounted) return;

    final gameId = int.tryParse(widget.sessionId);
    await _showFallbackResultDialog(null, gameId);
  }

  /// 게임 종료 후 "홈으로" 선택 시 홈 목적지.
  ///
  /// fromGameExit: 방금 퇴장 요청을 보냈으므로 홈의 활성 게임 안전망이
  /// (leave 완료 전의) stale WAITING 참가 상태를 보고 대기방으로 되돌리는
  /// 레이스를 1회 차단한다.
  static const String _homeAfterGameExit =
      '${RoutePaths.home}?fromGameExit=true';

  /// 경찰은 출동 전엔 나갈 수 없다 — 지금의 대기 팝업(PopScope canPop: false)과 같다.
  /// 대기 화면 앞의 역할 배너(3.37초)도 출동 전이다.
  bool get _policeHeldBeforeDispatch {
    final intro = _round.intro;
    if (intro == null) return false;
    return intro.showPoliceWait ||
        (GameTeam.isPolice(_team) &&
            intro.hasPoliceWait &&
            intro.showRoleBanner);
  }

  /// 게임 중 나가기 진입점 — AppBar 나가기 버튼 / 시스템 뒤로가기 공통.
  ///
  /// 단순 확인 다이얼로그(대기방 톤) → 확인 시 [_leaveGameActively].
  Future<void> _confirmLeaveGame() async {
    // 이미 나가는 중이거나 게임 종료 다이얼로그가 떠 있으면 무시(중복/충돌 방지)
    if (_isLeaving || _gameOverDialogShown) return;
    if (_policeHeldBeforeDispatch) return;

    // 더미 모드는 서버 호출 없이 즉시 홈
    if (widget.isDummy) {
      if (mounted) context.go(RoutePaths.home);
      return;
    }

    // 확인 다이얼로그를 읽는 동안 종료 광고를 미리 로드(표시 성공률 ↑)
    unawaited(ref.read(adServiceProvider).preloadGameEndInterstitial());

    final l10n = AppLocalizations.of(context);
    final confirmed = await AppDialog.confirm(
      context: context,
      title: l10n.gameLeaveConfirmTitle,
      message: l10n.gameLeaveConfirmMessage,
      confirmText: l10n.buttonLeave,
      cancelText: l10n.buttonCancel,
      isDestructive: true,
      confirmTextColor: AppColors.white,
      isDarkMode: _isDarkMode,
      backgroundColor: _isDarkMode ? AppColors.black : null,
    );
    if (confirmed != true || !mounted) return;
    await _leaveGameActively();
  }

  /// 능동 퇴장 실행 — API 우선 await. 실패 시 잔류, 성공 시에만 소켓 정리 + 홈 이동.
  ///
  /// [_isLeaving] 가드를 먼저 세워, await 동안 서버가 브로드캐스트한 내 몰수
  /// GAME_OVER가 결과 다이얼로그로 뜨는 것을 막는다(B-3 타이밍).
  Future<void> _leaveGameActively() async {
    if (_isLeaving) return; // 중복 진입 방지
    _isLeaving = true; // GAME_OVER 리스너 / resume 가드 ON

    final l10n = AppLocalizations.of(context);
    try {
      // ① 서버 퇴장 먼저 await
      await ref.readFuture(leaveGameProvider(_gameId).future);
    } catch (e) {
      debugPrint('[GamePage] ⚠️ 퇴장 API 실패: $e');
      _isLeaving = false;
      if (!mounted) return;
      // 클라이언트 실패 사이 서버가 (마지막 플레이어 몰수 등으로) 게임을 종료했을 수 있다.
      // await 창에서 도착한 GAME_OVER를 _isLeaving 가드가 한 번 삼켰으므로,
      // 이미 종료 상태면 정상 결과창으로 복구한다(소켓 정리는 _showGameOverDialog가 수행).
      final eventState = ref.read(gameEventProvider);
      if (eventState.isGameOver) {
        _showGameOverDialog(eventState.winnerTeam, eventState.gameOverReason);
        return;
      }
      // 게임이 계속됨 → 잔류(소켓 유지) + 안내
      AppSnackbar.show(
        context,
        message: l10n.gameLeaveFailedMessage,
        backgroundColor: AppColors.red,
        isDarkMode: _isDarkMode,
      );
      // 나가는 동안에는 판이 바뀌어도 명단·참가 정보를 받지 않았다
      if (eventState.wantedRound case final round?) _refreshRound(round);
      return;
    }

    if (!mounted) return;

    // ② 로컬 참가자 상태 clear (게임 종료 홈경로와 동일)
    ref.read(gameParticipantProvider.notifier).clear();

    // ③ 소켓/위치/채팅 정리 — 게임 종료와 동일 cleanup 재사용
    _prepareGameOverPresentation();

    // ④ 홈 이동 + 종료 광고(이동 먼저, 광고는 전환 위)
    _exitGameAfterAd(choice: 'leave_mid_game', destination: _homeAfterGameExit);
  }

  /// 서버 퇴장 요청 (fire-and-forget) — 실패해도 이탈 흐름을 막지 않는다.
  ///
  /// 실패 시 서버엔 WAITING 참가 상태가 남지만, 이후 콜드 스타트 복구 등
  /// 안전망이 서버 상태에 수렴하므로 재시도하지 않는다.
  void _requestLeaveGameSilently(int gameId) {
    unawaited(
      ref
          .readFuture(leaveGameProvider(gameId).future)
          .then<void>(
            (_) => debugPrint('[GamePage] ✅ 게임 종료 후 퇴장 완료'),
            onError: (Object e, StackTrace st) {
              debugPrint('[GamePage] ⚠️ 게임 종료 후 퇴장 실패(무시): $e');
            },
          ),
    );
  }

  /// 이 판을 나갈 때 띄울 것을 정한다 — 리뷰 요청 대상이면 리뷰 창, 아니면 전면 광고.
  ///
  /// 리뷰 대상 판은 광고를 아예 받지 않는다. 받아 두고 안 쓰면 다음 판까지 남아
  /// 만료된 광고를 띄우려다 실패한다.
  /// 이벤트 게임, 승패를 알 수 없는 판(GAME_OVER 유실 fallback), 한 팀이 모두 나가
  /// 몰수로 끝난 판은 판 수에 넣지 않는다 — 끝까지 한 판이 아니다.
  Future<void> _prepareExitAdOrReview(
    bool? isWin,
    String? reason,
    int? gameResultId,
  ) async {
    // await 뒤에는 GamePage가 dispose됐을 수 있어 ref를 미리 확보한다
    final adService = ref.read(adServiceProvider);
    final reviewService = ref.read(reviewPromptServiceProvider);
    final isEventGame = ref.read(gameParticipantProvider)?.isEventGame ?? false;

    final isForfeit =
        reason == GameResultReason.policeForfeited ||
        reason == GameResultReason.robberForfeited;

    if (!isEventGame && !isForfeit && isWin != null && gameResultId != null) {
      try {
        _reviewDue = await reviewService.recordFinishedGame(
          gameResultId: gameResultId,
          isWin: isWin,
        );
      } catch (e) {
        debugPrint('[GamePage] ⚠️ 리뷰 요청 판정 실패(무시): $e');
      }
    }

    if (!_reviewDue) unawaited(adService.preloadGameEndInterstitial());
  }

  /// 결과 다이얼로그 이탈 선택 처리 — 먼저 목적지로 이동하고 전면 광고를 그 위에 덮는다.
  ///
  /// 라우팅을 광고 닫힘 콜백에 의존시키면 안 된다:
  /// - 콜백 유실/가드 차단 시 PopScope(canPop:false) 다이얼로그에 사용자가 갇히고,
  /// - 이동이 광고 닫힘 직후(paused→resumed 전환 중)에 일어나 목적지 화면의
  ///   초기화(API/STOMP)가 누락되어 stale UI가 보이는 문제가 실기기에서 재현됐다.
  /// 먼저 이동하면 목적지 화면이 앱 active 상태에서 즉시 초기화되고,
  /// 광고는 전환 위에 떴다가 사라질 뿐이라 두 문제 모두 구조적으로 사라진다.
  void _exitGameAfterAd({required String choice, required String destination}) {
    // 라우트 전환 완료 전 프레임의 두 번째 탭이 이벤트 중복 기록을 만들지 않도록
    if (_exitTriggered) return;
    _exitTriggered = true;

    // context.go 이후 GamePage가 dispose되면 ref를 쓸 수 없으므로 미리 확보
    // (둘 다 keepAlive 싱글턴이라 dispose 이후 사용해도 안전)
    final analytics = ref.read(analyticsServiceProvider);
    final adService = ref.read(adServiceProvider);
    final reviewService = ref.read(reviewPromptServiceProvider);

    unawaited(analytics.logGameExitChoice(choice: choice));

    // 1. 이동 먼저 — 광고 성공/실패와 무관하게 항상 실행된다
    context.go(destination);

    // 리뷰 요청 대상 판은 광고 없이 스토어 리뷰 창만 띄운다 — 이긴 직후에 묻기 위해서다.
    // 창이 실제로 떴는지는 스토어가 알려 주지 않아 요청 횟수만 남긴다.
    // 중도 퇴장은 대상이 아니다 — 퇴장 확인창과 GAME_OVER가 겹쳐도 리뷰 창은 띄우지 않는다.
    if (_reviewDue && choice != 'leave_mid_game') {
      unawaited(analytics.logReviewRequest());
      unawaited(reviewService.requestReview());
      return;
    }

    // 2. 광고를 전환 위에 표시 — 닫힘 시 할 일 없음 (이동은 이미 끝남)
    final result = adService.showGameEndInterstitial(onComplete: () {});

    unawaited(analytics.logAdInterstitialResult(status: result.analyticsValue));
  }

  /// 게임 종료 → 결과 팝업 2단계 시퀀스
  ///
  /// 1단계: "게임 종료" 알림 팝업 (3초 자동 닫힘)
  /// 2단계: GameOverResultDialog — 캐릭터 오버레이 + 통계 + 홈으로/한 번 더
  ///
  /// 1단계 진입 직전에 [gameResultProvider]를 사전 트리거하여,
  /// 2단계 다이얼로그가 뜰 때 API 응답이 이미 준비되도록 한다.
  Future<void> _showGameOverDialog(String? winnerTeam, String? reason) async {
    if (_gameOverDialogShown) return;
    _gameOverDialogShown = true;

    // GAME_OVER 이벤트 state에서 gameResultId 캡처.
    final gameResultId = ref.read(gameEventProvider).gameResultId;

    _prepareGameOverPresentation();

    if (_gameMode == GameMode.wanted) {
      await _showWantedResult(reason, gameResultId);
      return;
    }

    // winnerTeam이 null이면 승패 미상
    final isWin = winnerTeam == null ? null : winnerTeam == _team;

    // 이탈(홈으로/한 번 더) 시점에 전면 광고나 리뷰 창 중 하나를 1회 노출한다.
    // 더미 모드 제외, 실패해도 무시 (fail-open)
    if (!widget.isDummy) {
      unawaited(_prepareExitAdOrReview(isWin, reason, gameResultId));
    }

    _logGameOver(isWin, reason, ref.read(gameEventProvider).gameStartTime);

    // 결과 API 사전 트리거 (1단계 3초 동안 백그라운드에서 로딩)
    if (gameResultId != null) {
      // fire-and-forget — 다이얼로그에서 ref.watch로 같은 Provider를 구독한다.
      // 에러는 Provider에 캐시되어 결과 다이얼로그의 AsyncValue.error 분기로 표시된다.
      // 여기서는 미소비 Future 에러가 전역 에러로 번지지 않도록 소비만 한다.
      unawaited(
        ref
            .read(gameResultProvider(gameResultId).future)
            .then<void>(
              (_) {},
              onError: (Object e, StackTrace st) {
                debugPrint('[GamePage] ⚠️ 게임 결과 사전 조회 실패: $e');
              },
            ),
      );
      // 개인 기록도 같이 — 「개인」 탭을 열 때 재요청이 없게. 실패는 전체 탭과 독립이라
      // 여기서도 소비만 한다.
      unawaited(
        ref
            .read(myGameRecordProvider(gameResultId).future)
            .then<void>(
              (_) {},
              onError: (Object e, StackTrace st) {
                debugPrint('[GamePage] ⚠️ 개인 기록 사전 조회 실패: $e');
              },
            ),
      );
    }

    // 1단계: 게임 종료 알림 + 팀 MVP 공개 (DEC-0093 ⑤).
    // MVP가 없으면(이전 서버·이벤트 게임·조회 실패) 예전 팝업처럼 3초 뒤 닫힌다.
    // 결과는 위에서 사전 트리거한 같은 provider Future를 넘긴다(keepAlive 캐시).
    final isEventGame = ref.read(gameParticipantProvider)?.isEventGame ?? false;
    await GameOverIntroModal.show(
      context: context,
      isDarkMode: _isDarkMode,
      gameMode: _gameMode,
      reason: reason,
      result: gameResultId == null || isEventGame
          ? null
          : ref.read(gameResultProvider(gameResultId).future),
    );

    if (!mounted) return;

    // 2단계: 결과 다이얼로그 (캐릭터 오버레이 + 통계)
    final gameId = int.tryParse(widget.sessionId);

    // 이벤트 모드: 서버 통계 대신 로컬 검거 카운트 + 증거 보드.
    if (ref.read(gameParticipantProvider)?.isEventGame ?? false) {
      final arrestCount = ref
          .read(gameEventProvider)
          .myArrestedRobberIds
          .length;
      await EventResultBoard.show(
        context: context,
        arrestCount: arrestCount,
        evidence: ref.read(eventEvidenceProvider),
        onGoHome: () {
          if (GameOverGuard.shouldSkipDialogCallback(isMounted: mounted)) {
            return;
          }
          if (GameOverGuard.shouldRequestLeaveGameAfterGameOver() &&
              gameId != null) {
            _requestLeaveGameSilently(gameId);
          }
          ref.read(gameParticipantProvider.notifier).clear();
          _exitGameAfterAd(choice: 'home', destination: _homeAfterGameExit);
        },
      );
      if (!mounted) return;
      return;
    }

    // gameResultId가 null인 경우 기존 방식으로 fallback (AppDialog 최소 정보만)
    if (gameResultId == null || winnerTeam == null) {
      await _showFallbackResultDialog(winnerTeam, gameId);
      return;
    }

    await GameOverResultDialog.show(
      context: context,
      isDarkMode: _isDarkMode,
      gameMode: _gameMode,
      myTeam: _team,
      winnerTeam: winnerTeam,
      gameResultId: gameResultId,
      onGoHome: () => _goHomeFromResult(gameId),
      onRematch: _rematchFromResult,
    );
  }

  /// game_over 퍼널 이벤트 (_gameOverDialogShown 가드 뒤에서만 불러 게임당 1회).
  /// 승패를 모르면 lose로 오기록하지 않고 unknown으로 분류한다.
  void _logGameOver(bool? isWin, String? reason, DateTime? startedAt) {
    unawaited(
      ref
          .read(analyticsServiceProvider)
          .logGameOver(
            result: isWin == null ? 'unknown' : (isWin ? 'win' : 'lose'),
            team: _team,
            reason: reason ?? 'unknown',
            durationMinutes: startedAt == null
                ? 0
                : DateTime.now().difference(startedAt).inMinutes,
          ),
    );
  }

  void _goHomeFromResult(int? gameId) {
    // GamePage가 외부 사유로 이미 dispose된 경우 ref/context 사용 금지 (안전망)
    if (GameOverGuard.shouldSkipDialogCallback(isMounted: mounted)) return;
    if (GameOverGuard.shouldRequestLeaveGameAfterGameOver() && gameId != null) {
      _requestLeaveGameSilently(gameId);
    }
    ref.read(gameParticipantProvider.notifier).clear();
    _exitGameAfterAd(choice: 'home', destination: _homeAfterGameExit);
  }

  void _rematchFromResult() {
    if (GameOverGuard.shouldSkipDialogCallback(isMounted: mounted)) return;
    ref.read(gameParticipantProvider.notifier).clear();
    _exitGameAfterAd(
      choice: 'rematch',
      destination: RoutePaths.waitingRoomWithId(widget.sessionId),
    );
  }

  /// 현상수배의 게임 종료. 승리 팀이 없어 연출·승패 다이얼로그 대신 순위 화면을 띄운다.
  /// 내가 1위면 이긴 판으로 본다.
  Future<void> _showWantedResult(String? reason, int? gameResultId) async {
    final eventState = ref.read(gameEventProvider);
    // gameStartTime은 마지막 판의 것이다. 1판부터 화면에 있었으면 그때 시각부터 센다
    // (도중에 다시 켠 앱은 게임 시작을 알 길이 없어 지표의 게임 시간이 짧게 남는다)
    final startedAt = _wantedGameStartedAt ?? eventState.gameStartTime;

    var result = eventState.wantedResult;
    if (result == null && gameResultId != null) {
      // 소켓·위치는 이미 껐다. 응답이 늦으면 멈춘 게임 화면처럼 보이므로 그동안 덮어 둔다
      final loading = AppLoading.showMessage(
        context,
        message: AppLocalizations.of(context).gameOverBannerTitle,
      );
      try {
        result = (await ref.readFuture(gameResultProvider(gameResultId).future))
            .wantedResult;
      } catch (e) {
        debugPrint('[GamePage] ⚠️ 순위 조회 실패: $e');
      } finally {
        await loading.close();
      }
    }
    if (!mounted) return;

    final myUserId = ref.read(currentUserIdProvider);
    final myRank = result?.ranking
        .where((r) => r.userId == myUserId)
        .firstOrNull
        ?.rank;
    final isWin = myRank == null ? null : myRank == 1;
    if (!widget.isDummy) {
      unawaited(_prepareExitAdOrReview(isWin, reason, gameResultId));
    }
    _logGameOver(isWin, reason, startedAt);

    final gameId = int.tryParse(widget.sessionId);
    final ranked = result;
    if (ranked == null) {
      // 팀 승패가 없는 모드라 서버가 승리 팀을 보내도 쓰지 않는다
      await _showFallbackResultDialog(null, gameId);
      return;
    }

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      useSafeArea: false,
      builder: (dialogContext) => PopScope(
        canPop: false,
        child: WantedResultView(
          result: ranked,
          myUserId: myUserId,
          onShare: () => unawaited(
            shareText(
              wantedRankingShareText(
                AppLocalizations.of(dialogContext),
                ranked,
              ),
            ),
          ),
          onHome: () => _goHomeFromResult(gameId),
          onRematch: _rematchFromResult,
        ),
      ),
    );
  }

  /// 이 게임의 모드 — 역할 표기 단일 소스(GameParticipantInfo)
  GameMode get _gameMode =>
      ref.read(gameParticipantProvider)?.gameMode ??
      _lastSeen?.mode ??
      GameMode.copsAndRobbers;

  /// `gameResultId`가 없을 때 기존 AppDialog 기반 최소 결과 다이얼로그 표시 (방어 로직)
  Future<void> _showFallbackResultDialog(
    String? winnerTeam,
    int? gameId,
  ) async {
    final l10n = AppLocalizations.of(context);
    final hasWinnerTeam =
        GameTeam.isPolice(winnerTeam) || GameTeam.isRobber(winnerTeam);
    final isWin = hasWinnerTeam && winnerTeam == _team;
    final winnerTeamLabel = teamName(
      l10n,
      _gameMode,
      isPolice: GameTeam.isPolice(winnerTeam),
    );

    await AppDialog.show(
      context: context,
      title: hasWinnerTeam
          ? (isWin ? l10n.gameResultWin : l10n.gameResultLose)
          : l10n.gameOverBannerTitle,
      message: hasWinnerTeam
          ? l10n.messageGameOverWinner(winnerTeamLabel)
          : l10n.gameOverFallbackMessage,
      titleStyle:
          // 크기는 공용 다이얼로그 제목(18)과 같게, 색만 승패로 바꾼다
          (_isDarkMode
                  ? AppTextStyles.robberHeading.copyWith(fontSize: 18.sp)
                  : AppTextStyles.subHeading_18)
              .copyWith(
                color: _isDarkMode
                    ? AppColors.green
                    : hasWinnerTeam
                    ? (isWin ? AppColors.blue : AppColors.red)
                    : AppColors.black,
              ),
      cancelText: l10n.buttonGoHome,
      confirmText: l10n.buttonPlayAgain,
      isDarkMode: _isDarkMode,
      backgroundColor: _isDarkMode ? AppColors.black : null,
      barrierDismissible: false,
      onCancel: () {
        if (GameOverGuard.shouldSkipDialogCallback(isMounted: mounted)) return;
        // GAME_OVER 유실 fallback(승패 미상)도 서버상 WAITING 참가자로 남으므로
        // 동일하게 퇴장한다 — hasWinnerTeam 여부와 무관
        if (GameOverGuard.shouldRequestLeaveGameAfterGameOver() &&
            gameId != null) {
          _requestLeaveGameSilently(gameId);
        }
        ref.read(gameParticipantProvider.notifier).clear();
        _exitGameAfterAd(choice: 'home', destination: _homeAfterGameExit);
      },
      onConfirm: () {
        if (GameOverGuard.shouldSkipDialogCallback(isMounted: mounted)) return;
        ref.read(gameParticipantProvider.notifier).clear();
        _exitGameAfterAd(
          choice: 'rematch',
          destination: RoutePaths.waitingRoomWithId(widget.sessionId),
        );
      },
    );
  }

  /// resumed 복귀 시 소켓 재연결 (필요한 경우에만)
  ///
  /// OS가 백그라운드에서 WebSocket을 끊거나, 지수 백오프 5회 소진 후
  /// dead 상태로 방치된 경우를 복구합니다.
  void _reconnectSocketsIfNeeded() {
    if (widget.isDummy) return;
    // 능동 퇴장 중 백그라운드→포그라운드 복귀 시 소켓 재연결 금지(끊는 흐름과 충돌)
    if (_isLeaving) return;
    if (GameOverGuard.shouldSkipResume(
      gameOverDialogShown: _gameOverDialogShown,
    )) {
      debugPrint('[GamePage] GameOver 모달 표시 중 → 소켓 재연결 스킵');
      return;
    }

    final chatState = ref.read(chatProvider).connectionState;
    if (_gameMode.allowsChat &&
        chatState != StompConnectionState.connected &&
        chatState != StompConnectionState.connecting) {
      if (_gameMode == GameMode.wanted) {
        _syncWantedChat();
      } else {
        final team = GameTeam.toLowerKey(_team);
        _chatNotifier?.connectAndSubscribe(gameId: _gameId, team: team);
      }
    }

    final gameEventState = ref.read(gameEventProvider).connectionState;
    if (gameEventState == StompConnectionState.connected &&
        !_isGameStateSyncing &&
        !_isGameStateSynchronized) {
      unawaited(_syncGameStateOnReconnect());
    }
    if (gameEventState != StompConnectionState.connected &&
        gameEventState != StompConnectionState.connecting) {
      _gameEventNotifier?.connectAndSubscribe(
        _gameId,
        team: GameTeam.toLowerKey(_team),
      );
    }

    // 양 팀: 위치/구역 감지 스트림이 끊겼으면 재시작 (백그라운드 복귀 시 복구).
    // 도둑 위치 즉시 재전송은 STOMP connected 핸들러(_sendPositionNow)가 담당한다.
    if (_locationSubscription == null) {
      _startLocationStream();
    }
  }

  /// resumed 복귀 시 게임 종료 여부 확인
  ///
  /// 백그라운드 중 게임이 끝났을 경우 홈으로 이동,
  /// 대기실로 돌아간 경우 로비로 이동합니다.
  Future<void> _checkGameStatusOnResume() async {
    if (_isLeaving) return;
    // GameOver 모달 표시 중에는 lifecycle resume의 자동 라우팅을 스킵한다.
    // 사용자가 모달의 '홈으로'/'한 번 더'를 명시 선택하면 그 콜백에서 라우팅된다.
    // 가드가 없으면 백그라운드 중 GAME_OVER 후 포그라운드 복귀 시 GamePage가 dispose되어
    // 모달 콜백의 ref/context 사용이 실패한다(ref disposed 에러).
    if (GameOverGuard.shouldSkipResume(
      gameOverDialogShown: _gameOverDialogShown,
    )) {
      debugPrint('[GamePage] GameOver 모달 표시 중 → resume 자동 라우팅 스킵');
      return;
    }

    debugPrint(
      '[GamePage] _checkGameStatusOnResume 호출 '
      '(isChecking=$_isCheckingGameStatus, isDummy=${widget.isDummy})',
    );
    if (_isCheckingGameStatus || widget.isDummy) return;
    _isCheckingGameStatus = true;
    try {
      final status = await ref.read(getMyActiveGameUsecaseProvider).execute();
      debugPrint(
        '[GamePage] API 응답: isParticipating=${status.isParticipating}, '
        'gameStatus=${status.participationInfo?.gameStatus}',
      );
      if (!mounted) {
        debugPrint('[GamePage] mounted=false, return');
        return;
      }

      final info = status.participationInfo;

      if (info == null ||
          GameOverGuard.shouldShowMissedGameOverFallback(
            isParticipating: status.isParticipating,
            gameStatus: info.gameStatus,
          )) {
        debugPrint(
          '[GamePage] GAME_OVER 유실 의심 — resume 상태: '
          'isParticipating=${status.isParticipating}, '
          'gameStatus=${info?.gameStatus}',
        );
        await _showMissedGameOverFallbackDialog();
      } else if (info.gameStatus == GameStatus.waiting) {
        // 대기실 상태 → 로비로 복귀
        debugPrint('[GamePage] WAITING 감지 → 로비 이동');
        // 다시하기와 같이 참가 정보를 비운다 — 이전 판 시작 시각이 남으면 좀비 대기방이 어둡게 뜬다.
        // 대기방은 비어 있으면 setGameInfo로 다시 채운다
        ref.read(gameParticipantProvider.notifier).clear();
        context.go(RoutePaths.waitingRoomWithId(info.gameId.toString()));
      } else {
        debugPrint('[GamePage] IN_PROGRESS → 현재 화면 유지');
      }
    } catch (e) {
      // API 실패 시 현재 화면 유지
      debugPrint('[GamePage] _checkGameStatusOnResume 에러: $e');
    } finally {
      _isCheckingGameStatus = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    // 내 팀이 바뀌면(진입 맞춤·감염) 다시 그린다 — 화면 곳곳이 _team을 읽는다
    ref.watch(gameParticipantProvider.select((i) => i?.team));
    final seen = ref.read(gameParticipantProvider);
    if (seen != null) _lastSeen = (team: seen.team, mode: seen.gameMode);

    // 감염: 생존자 → 좀비. 진입 맞춤(setTeam(widget.team))이 끝나기 전의 변화는 감염이 아니다 —
    // 로비 팀이 남은 채 좀비로 뽑혀 들어온 사람에게 역할 공개를 지우고 지직거림을 틀게 된다.
    ref.listen(gameParticipantProvider.select((i) => i?.team), (prev, next) {
      if (!mounted) return;
      // 팀이 바뀌면 같은 편·시야 반경이 바뀐다 (좀비 모드에서만 동작)
      _refreshVision();
      if (!_teamSynced || !_gameMode.infectsOnCatch) return;
      if (GameTeam.isRobber(prev) && GameTeam.isPolice(next)) _onInfected();
    });

    // resumed 복귀 시 게임 종료 여부 확인
    ref.listen(lifecycleStateProvider, (_, next) {
      if (next.value == AppLifecycleState.resumed) {
        _checkGameStatusOnResume();
        _reconnectSocketsIfNeeded();
      }
    });

    // 현상수배 판 전환. 같은 상태를 듣는 아래 리스너들이 새 [_round]를 보도록 가장 먼저 듣는다
    ref.listen(gameEventProvider.select((s) => s.wantedRound?.roundNumber), (
      prev,
      next,
    ) {
      final round = ref.read(gameEventProvider).wantedRound;
      if (!mounted || _gameOverDialogShown || round == null) return;
      if (prev == null) {
        _applyRoundContext(round);
      } else if (round.roundNumber > prev) {
        _enterRound(round);
      }
    });

    // 체포 이벤트 감지 → 열려있는 다이얼로그(QR 등) 닫기 + 이탈 경고 정리
    // 본인이 체포되면 _checkZoneExit가 가드되어 더 이상 호출되지 않지만,
    // 이미 켜진 진동 타이머와 시각 신호 플래그는 ArrestLockOverlay 위에 잔존하므로
    // 여기서 명시적으로 정리한다.
    ref.listen(
      gameEventProvider.select(
        (s) => (
          revision: s.localArrestRevision,
          isArrested: s.arrestedParticipantIds.contains(widget.participantId),
        ),
      ),
      (prev, next) {
        if (prev != null &&
            next.revision != prev.revision &&
            next.isArrested &&
            mounted) {
          _clearZoneExitWarning();
          setState(() {
            _round.showParticipants = false;
            _round.showChat = false;
            _round.showArrestInfo = false;
          });
          _closePopups();
        }
      },
    );

    // 수감이 시작되거나 풀리면 자동 탈옥 기록을 새로 시작한다(스펙 5장).
    // localArrestRevision은 연결이 끊길 때도 오르므로 기준으로 쓰지 않는다.
    ref.listen(
      gameEventProvider.select(
        (s) =>
            s.arrestedParticipantIds.contains(widget.participantId) &&
            !s.escapedParticipantIds.contains(widget.participantId),
      ),
      (prev, next) {
        if (prev == next) return;
        _round.jailEscapeDetector = null;
        debugPrint('[자동탈옥] ${next ? '수감 — 판정 시작' : '수감 해제 — 판정 종료'}');
      },
    );

    // 게임 이벤트 감지 → 게임 종료 다이얼로그
    ref.listen(gameEventProvider, (prev, next) {
      if (_isLeaving) return;
      if (!(prev?.isGameOver ?? false) && next.isGameOver) {
        _round.policeReleaseTimer?.cancel();
        if (_hasRadio) ref.read(radioSessionProvider(_gameId).notifier).stop();
        // 결과 화면 밑에서 뜨면 못 본 안내가 본 것으로 저장된다 — 다음 게임에서 띄운다
        _round.rulesHintTimer?.cancel();
        _round.intro?.gameOver();
        _showGameOverDialog(next.winnerTeam, next.gameOverReason);
      }
    });

    ref.listen(
      gameEventProvider.select((s) => s.policeCount),
      (_, _) => _onPoliceCountChanged(),
    );

    // 무전 서버 혼잡·복구 안내 (#722) — 노티파이어는 상태만 바꾸고 스낵바는 화면이 띄운다.
    // 혼잡한 동안 상태가 serverBusy에 머물러 10초 재시도마다 다시 뜨지 않는다.
    // 무전이 없는 화면(도둑·이벤트 게임·더미)에서는 세션 provider를 만들지 않는다.
    if (_hasRadio) {
      ref.listen(radioSessionProvider(_gameId).select((s) => s.status), (
        prev,
        next,
      ) {
        // 결과 화면이 뜬 뒤(GAME_OVER 유실 대비 경로는 무전을 멈추지 않는다)에는 안내하지 않는다
        if (_isLeaving || _gameOverDialogShown) return;
        final notice = radioStatusNotice(
          AppLocalizations.of(context),
          prev,
          next,
        );
        if (notice == null) return;
        AppSnackbar.show(context, message: notice, isDarkMode: _isDarkMode);
      });
    }

    // 게임 이벤트 → 전체채팅 시스템 메시지 주입 (chat feature와 game feature를 중재)
    ref.listen(gameEventProvider.select((s) => s.policeMoveStartTime), (
      prev,
      next,
    ) {
      if (next != null && next != _round.lastHandledPoliceMove) {
        _round.lastHandledPoliceMove = next;
        ref
            .read(chatProvider.notifier)
            .addSystemMessage(
              gameId: _gameId,
              message: resolveGameEventMessage(
                AppLocalizations.of(context),
                GameEventMessageKey.policeMove,
                null,
                _gameMode,
              ),
            );
        _onPoliceReleased();
      }
    });

    ref.listen(gameEventProvider.select((s) => s.lastLocationRevealTime), (
      prev,
      next,
    ) {
      if (next != null && next != _round.lastHandledLocationReveal) {
        _round.lastHandledLocationReveal = next;
        ref
            .read(chatProvider.notifier)
            .addSystemMessage(
              gameId: _gameId,
              message: resolveGameEventMessage(
                AppLocalizations.of(context),
                GameEventMessageKey.locationReveal,
                null,
                _gameMode,
              ),
            );
      }
    });

    // 체포 이벤트 → 전체채팅 시스템 메시지 (닉네임을 selector에 포함하여 atomic 보장)
    ref.listen(
      gameEventProvider.select(
        (s) => (
          s.arrestEventCount,
          s.lastArrestNickname,
          s.lastArrestPoliceNickname,
          s.lastArrestForced,
        ),
      ),
      (prev, next) {
        final (count, robberNick, policeNick, forced) = next;
        if (count > _round.lastHandledArrestCount) {
          _round.lastHandledArrestCount = count;
          final l10n = AppLocalizations.of(context);
          final robber =
              robberNick ?? roleLabel(l10n, _gameMode, isPolice: false);
          ref
              .read(chatProvider.notifier)
              .addSystemMessage(
                gameId: _gameId,
                // 구역 밖 강제 체포는 잡은 경찰이 없다 (#668)
                message: forced
                    ? resolveGameEventMessage(
                        l10n,
                        GameEventMessageKey.forcedArrestNotice,
                        [robber],
                        _gameMode,
                      )
                    : resolveGameEventMessage(
                        l10n,
                        GameEventMessageKey.arrestNotice,
                        [
                          policeNick ??
                              roleLabel(l10n, _gameMode, isPolice: true),
                          robber,
                        ],
                        _gameMode,
                      ),
              );
        }
      },
    );

    // 이벤트 모드 — 내 검거 성공(STOMP ARREST 수신, 스펙 §3) 시 증거 공개 다이얼로그.
    // HTTP 응답이 아니라 ARREST 수신을 트리거로 삼아 네트워크 불안정에도 정확히 노출.
    ref.listen(gameEventProvider.select((s) => s.myArrestSeq), (prev, next) {
      if (next > _round.lastHandledMyArrestSeq && mounted) {
        _round.lastHandledMyArrestSeq = next;
        final s = ref.read(gameEventProvider);
        EventArrestSuccessDialog.show(
          context: context,
          evidenceIndex: s.myArrestedRobberIds.length,
          evidence: ref.read(eventEvidenceProvider),
          robberNickname:
              s.lastMyArrestNickname ??
              roleLabel(
                AppLocalizations.of(context),
                _gameMode,
                isPolice: false,
              ),
        );
      }
    });

    // 탈옥 이벤트 → 전체채팅 시스템 메시지 (STOMP 확정 카운터 기반 dedup)
    ref.listen(gameEventProvider.select((s) => s.escapeEventCount), (
      prev,
      next,
    ) {
      if (next > _round.lastHandledEscapeCount) {
        _round.lastHandledEscapeCount = next;
        ref
            .read(chatProvider.notifier)
            .addSystemMessage(
              gameId: _gameId,
              message: AppLocalizations.of(context).gameEventEscapeNotice,
            );
      }
    });

    final bannerMessage = ref.watch(
      gameEventProvider.select((s) => s.bannerMessage),
    );

    final isEventGame = ref.watch(
      gameParticipantProvider.select((p) => p?.isEventGame ?? false),
    );
    final l10n = AppLocalizations.of(context);
    final isArrested = ref.watch(
      gameEventProvider.select(
        (s) => s.arrestedParticipantIds.contains(widget.participantId),
      ),
    );
    final isEscaped = ref.watch(
      gameEventProvider.select(
        (s) => s.escapedParticipantIds.contains(widget.participantId),
      ),
    );
    final isArrestedNow = shouldShowArrestLock(
      isRobber: GameTeam.isRobber(_team),
      isEventGame: isEventGame,
      isArrested: isArrested,
      isEscaped: isEscaped,
      isMultiRound: _gameMode == GameMode.wanted,
    );

    // 도둑팀 경찰 시작 카운트다운용 시각 계산
    final policeStartTime = _computePoliceStartTime();
    final intro = _round.intro;
    final sceneMode = intro == null
        ? null
        : intro.showPoliceWait
        ? ChaseSceneMode.policeWait
        : intro.showRobberExplainer
        ? ChaseSceneMode.robberExplainer
        : null;

    // 연결 성공 시 게임 상태 동기화 + 도둑 팀 위치 즉시 재전송 / 끊김 시 재연결 모달 처리
    ref.listen(gameEventProvider.select((s) => s.connectionState), (
      prev,
      next,
    ) {
      // 연결 성공 → 게임 상태 동기화 + 도둑 팀 위치 즉시 재전송
      if (next == StompConnectionState.connected &&
          prev != StompConnectionState.connected) {
        // 끊김 구간 + 앱 재시작 후 첫 진입에서 누락된 체포·탈옥 상태를 서버 조회로 보정.
        // 최초 connected에서도 호출해, 재실행 시 JAILED 상태가 ArrestLockOverlay에 반영되도록 한다.
        // 의도적으로 await하지 않음 — 아래 도둑 팀 위치 즉시 재전송이
        // HTTP 응답을 기다리다 지연되지 않도록. 에러는 메서드 내부 try-catch에서 처리.
        unawaited(_syncGameStateOnReconnect());

        if (_gameMode == GameMode.wanted && !widget.isDummy) {
          // 주기를 새로 세야 재연결 직후 보낸 값이 곧바로 한 번 더 나가지 않는다
          _wantedUploadTimer?.cancel();
          _wantedUploadTimer = _newWantedUploadTimer();
          _sendWantedLocation();
          // 스트림이 죽어 있으면 멈춘 자리만 계속 보낸다. 권한을 끈 동안은 켜지 않는다
          if (_locationSubscription == null && !_isLocationPermissionDenied) {
            _startLocationStream();
          }
        } else if (_gameMode.uploadsLocationFor(
              isPolice: !GameTeam.isRobber(_team),
            ) &&
            !widget.isDummy) {
          if (_lastSentPosition != null) {
            _sendPositionNow();
          } else if (_locationSubscription == null) {
            _startLocationStream();
          }
        }
      }

      // 최초 연결 성공 추적 (초기 연결 실패 시엔 모달 미표시)
      if (next == StompConnectionState.connected) {
        _hasGameEventConnectedOnce = true;
      }

      if (!_hasGameEventConnectedOnce || widget.isDummy) return;

      final didDisconnect =
          next == StompConnectionState.disconnected ||
          next == StompConnectionState.error;
      if (didDisconnect) {
        _gameStateSyncRetryTimer?.cancel();
        _gameStateSyncGeneration++;
        _isGameStateSyncing = false;
        _isGameStateSynchronized = false;
      }

      // 모달이 이미 떠 있을 때: 상태 업데이트 → ReconnectModal이 스스로 닫힘
      if (_isReconnectModalShown) {
        _reconnectStateNotifier?.value = next;
        return;
      }

      // 끊김/에러 발생 → 모달 신규 표시 (게임 종료 후는 제외)
      if (didDisconnect) _showReconnectModalIfNeeded();
    });

    ref.listen(gameEventProvider.select((s) => s.robberLocations), (
      prev,
      next,
    ) {
      // 좀비 모드는 양 팀이 섞여 공개되므로 아래 시야 리스너가 걸러서 그린다
      if (_gameMode.revealsBothTeams) return;
      if (_gameMode != GameMode.wanted) {
        _updateRobberMarkers(next);
        return;
      }
      // 보안관 위치는 발자국이 아니라 보안관 마커다
      final teams = ref.read(gameEventProvider).revealedTeams;
      _updateRobberMarkers(splitRevealed(next, teams).runners);
      _drawChasers();
    });

    // 2초마다 바뀌므로 화면을 다시 빌드하지 않고 지도 마커만 갱신한다
    ref.listen(chaserPositionsProvider, (_, _) => _drawChasers());
    ref.listen(
      gameEventProvider.select((s) => s.leftParticipantIds),
      (_, _) => _drawChasers(),
    );

    // 좀비 모드: 공개 위치·팀(감염 반영)·시야 반경이 바뀌면 다시 거른다
    ref.listen(
      gameEventProvider.select(
        (s) => (
          s.robberLocations,
          s.revealedTeams,
          s.chaserVisionRadiusMeters,
          s.runnerVisionRadiusMeters,
        ),
      ),
      (_, _) => _refreshVision(),
    );

    // 게임 맵 영역 로드 완료 시 지도에 구역 경계·외부 딤 추가
    ref.listen(gameAreaProvider(_gameId), (prev, next) {
      next.whenData((area) {
        _googleMapKey.currentState?.updateMinZoom(
          area.playground.boundingRadiusInMeters,
        );
        // 카메라 이동을 플레이그라운드 주변(반경 비례 여유)으로 제한 (#486)
        final box = area.playground.boundingBox(
          marginRatio: GameConfig.cameraPanMarginRatio,
        );
        _googleMapKey.currentState?.updateCameraBounds(
          LatLngBounds(
            southwest: LatLng(box.southWest.latitude, box.southWest.longitude),
            northeast: LatLng(box.northEast.latitude, box.northEast.longitude),
          ),
        );
        _zoneGrid = ZoneGrid.forArea(area.playground);
        if (_showGrid) _googleMapKey.currentState?.updateGrid(_zoneGrid);
        _drawArea(area);
        unawaited(_setUpShrink(area));
      });
    });

    // 시작 시각을 늦게 받았거나 방장이 다시 시작하면 축소 시계를 새 시작 시각으로 다시 만든다.
    // 현상수배의 원은 판 번호로 정해진다 — 시작 시각이 그대로여도 판 번호를 알게 되면 다시 만든다
    ref.listen(
      gameEventProvider.select(
        (s) => (start: s.gameStartTime, round: s.wantedRound?.roundNumber),
      ),
      (prev, next) {
        final area = ref.read(gameAreaProvider(_gameId)).value;
        if (area == null) return;
        if (next.round != prev?.round ||
            (next.start != null && next.start != _round.shrinkStart)) {
          unawaited(_setUpShrink(area));
        }
      },
    );

    // 핑 provider 생존 유지(autoDispose) — 2.5초 타이머 도중 dispose 방지
    ref.watch(pingProvider);
    // 잠금 화면 현황 컨트롤러 생존 유지 — 게임 화면 수명 동안만 현황을 보낸다.
    // 더미 게임은 서버 게임이 아니라 보내지 않는다.
    if (!widget.isDummy) ref.watch(lockScreenStatusControllerProvider);
    ref.listen(pingProvider, (prev, next) {
      _googleMapKey.currentState?.updatePingMarkers(next, isDark: _isDarkMode);
    });

    // 위치 권한 미허용 → 다이얼로그가 표시되는 동안 빈 화면
    if (_isLocationPermissionDenied) {
      return Scaffold(
        backgroundColor: _isDarkMode ? AppColors.black800 : AppColors.white,
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final playgroundCenter = ref
        .watch(gameAreaProvider(_gameId))
        .value
        ?.playground
        .centroid;
    final bottomInset = MediaQuery.of(context).viewPadding.bottom;
    final actionButtonBottom = 38.h + bottomInset;
    final hasRadio = _hasRadio;
    final allowsChat = _allowsChat;
    // autoDispose — 화면이 지켜보는 동안만 무전 방에 머문다
    final radio = hasRadio
        ? ref.watch(radioSessionProvider(_gameId))
        : const RadioSessionState();
    final showsRadioPill = hasRadio && radio.speakerIdentity != null;
    // 알약이 뜰 때만 지켜보면 autoDispose라 화자가 바뀔 때마다 참가자 목록을 다시 받는다
    final policeNicknames = hasRadio
        ? _policeNicknames()
        : const <String, String>{};
    final menuEntries = gameMenuEntries(
      isPolice: GameTeam.isPolice(_team),
      isArrested: isArrestedNow,
      isZoneExitActive: _round.isZoneExitWarningActive,
      isEventGame: isEventGame,
      isMapVisible: sceneMode == null,
      hasRadioButton: hasRadio,
      allowsChat: allowsChat,
    );
    // 지도는 가운데 아래, 대기·설명 장면은 시안대로 오른쪽 아래에서 위로 펼친다.
    // 참가자 목록에서는 지도로 돌아갈 버튼이 필요해 오른쪽 버튼 열을 유지한다.
    final showsFloatingMenu =
        !_round.showParticipants && menuEntries.isNotEmpty;
    // 장면은 채팅을 메뉴에 넣어 채팅 전용 버튼을 숨기고, 공지는 위가 아니라 카드 줄에 끼운다.
    // 장면에서 채팅을 열어도 공지를 위로 옮기지 않는다 — 옮기면 새 배너가 앱바로 미끄러져
    // 내려와 뒤로 버튼을 덮고, 이미 사라진 공지가 다시 뜬다.
    final sceneShown = sceneMode != null;
    // 유예 안내는 다른 공지보다 먼저다
    final notice = _round.isGrace ? l10n.wantedGraceBanner : bannerMessage;
    final showsNotice =
        !_round.showParticipants &&
        notice != null &&
        !_round.isZoneExitWarningActive;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (_round.showChat ||
            _round.showParticipants ||
            _round.showArrestInfo) {
          setState(() {
            _round.showChat = false;
            _round.showParticipants = false;
            _round.showArrestInfo = false;
          });
          return;
        }
        // 도둑 설명 화면은 뒤로가기로도 닫힌다(위에 열린 채팅·목록을 먼저 닫는다)
        if (_round.intro?.showRobberExplainer ?? false) {
          _round.intro!.robberExplainerClosed();
          return;
        }
        _confirmLeaveGame();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        // 감염 지직거림이 본문을 좌우로 밀면 비는 자리에 이 배경이 보인다 — 기본 흰색이면 다크 화면 옆으로 흰 띠가 번쩍인다
        backgroundColor: _isDarkMode ? AppColors.black : null,
        // 감염 지직거림은 늘 감싸 두고 진행도만 움직인다. 도는 동안 한 겹이 끼므로 본문 Stack은 키로 고정한다.
        body: InfectionGlitch(
          progress: _infectionGlitch,
          child: Stack(
            key: _bodyKey,
            fit: StackFit.expand,
            children: [
              /// index 0: 지도 (항상 존재)
              Positioned.fill(
                child: TickerMode(
                  enabled: !_round.showChat && !_round.showParticipants,
                  child: ValueListenableBuilder<bool>(
                    valueListenable: satelliteMap,
                    builder: (_, isSatellite, _) => GoogleMapView(
                      key: _googleMapKey,
                      initialTarget: playgroundCenter == null
                          ? null
                          : LatLng(
                              playgroundCenter.latitude,
                              playgroundCenter.longitude,
                            ),
                      onCameraMoveStarted: _onMapCameraMoved,
                      onLongPress: _onMapLongPress,
                      isDarkMode: _isDarkMode,
                      isSatellite: isSatellite,
                      // 앱바 바로 아래. iOS 지도는 상태바 높이를 스스로 더한다
                      logoTop:
                          kToolbarHeight +
                          AppSpacing.vertical8 +
                          (Platform.isIOS
                              ? 0
                              : MediaQuery.viewPaddingOf(context).top),
                      isArrested: isArrestedNow,
                    ),
                  ),
                ),
              ),

              /// index 0b: 수감 중 전면 철창 — 지도 바로 위, 버튼·패널 아래 (if/else로 개수 고정)
              if (isArrestedNow && _gameMode.usesJail)
                const JailBarsOverlay()
              else
                const SizedBox.shrink(),

              /// index 1: 참가자 목록 오버레이 (if/else로 개수 고정)
              if (_round.showParticipants)
                Positioned.fill(
                  child: Container(
                    color: _isDarkMode ? AppColors.black900 : AppColors.white,
                    child: SafeArea(
                      bottom: false,
                      child: Column(
                        children: [
                          _buildAppBar(),
                          Expanded(
                            child: ParticipantOverlay(
                              onClose: () => setState(
                                () => _round.showParticipants = false,
                              ),
                              gameId: _gameId,
                              myTeam: _team,
                              myParticipantId: widget.participantId,
                              isDarkMode: _isDarkMode,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              else
                const SizedBox.shrink(),

              /// index 2: 상단 앱바 (if/else로 개수 고정, 지도 모드일 때만 표시)
              if (!_round.showParticipants)
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    color: _isDarkMode ? AppColors.black900 : AppColors.white,
                    child: SafeArea(bottom: false, child: _buildAppBar()),
                  ),
                )
              else
                const SizedBox.shrink(),

              /// index 2b: 경찰 대기 화면·도둑 설명 화면 (if/else로 개수 고정)
              /// 지도·앱바를 덮는다. 공지는 장면의 게임 안내 카드에 끼우고, 채팅은 장면 메뉴에 들어간다.
              /// 참가자 목록(index 1)·채팅을 열면 Offstage로 비켜 준다 — 덮으면 목록이 안 보이고
              /// 채팅을 닫는 앱바 뒤로 버튼(index 2)이 가려진다.
              /// Offstage 동안에도 남은 시간·진동은 계속 돈다(출동은 목록을 보는 중에도 온다).
              if (sceneMode != null)
                Positioned.fill(
                  child: Offstage(
                    offstage: _round.showParticipants || _round.showChat,
                    child: TickerMode(
                      enabled: !_round.showParticipants && !_round.showChat,
                      child: BandTransition(
                        key: ValueKey(sceneMode),
                        // 역할 띠가 빠지는 자리에서 펼쳐진다. 다시 켠 앱은 바로 화면 전체
                        revealFromBand: intro!.showRoleBanner,
                        child: ChaseScene(
                          mode: sceneMode,
                          gameMode: _gameMode,
                          isPolice: GameTeam.isPolice(_team),
                          gameStartTime: _round.introStartTime!,
                          policeWaitMinutes: _round.introWaitMinutes,
                          revealMinutes: _round.introRevealMinutes,
                          onClose: intro.robberExplainerClosed,
                          // 공지는 장면의 게임 안내에 넣는다(위쪽 공지 줄 없음). 구역 이탈 줄은
                          // 지도에서만 뜨므로 장면 공지는 구역 밖이어도 넘긴다
                          notice: bannerMessage,
                        ),
                      ),
                    ),
                  ),
                )
              else
                const SizedBox.shrink(),

              /// index 3: 도둑팀 경찰 시작 카운트다운 (if/else로 개수 고정)
              /// 도둑 설명 화면에 같은 카운트다운이 있어 그동안은 숨긴다.
              if (!_round.showParticipants &&
                  policeStartTime != null &&
                  sceneMode != ChaseSceneMode.robberExplainer)
                SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: EdgeInsets.only(top: kToolbarHeight + 24.h),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: PoliceStartCountdown(
                        policeStartTime: policeStartTime,
                        gameMode: _gameMode,
                      ),
                    ),
                  ),
                )
              else
                const SizedBox.shrink(),

              /// index 4: 알림 배너 (if/else로 개수 고정, 카운트다운보다 위에 표시)
              /// 구역 이탈 중에는 ZoneExitBanner가 같은 자리를 점유하므로 표시 차단.
              /// (어차피 가려지는 정보를 띄워봐야 손실되므로 표시 자체를 막는다)
              // 역할 배너 동안은 띄우지 않는다 — 가려진 채 먼저 흐르다 장면에서 처음부터 다시 나온다
              if (showsNotice &&
                  !sceneShown &&
                  !(intro?.showRoleBanner ?? false))
                SafeArea(
                  bottom: false,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: kToolbarHeight + 8.h),
                      MarqueeAlertBanner(
                        message: notice,
                        isDarkMode: _isDarkMode,
                        // 유예 10초 동안 남는다
                        displayDuration: _round.isGrace
                            ? _graceDuration
                            : const Duration(seconds: 8),
                      ),
                    ],
                  ),
                )
              else
                const SizedBox.shrink(),

              /// index 5: 우측 버튼 (if/else로 개수 고정)
              if (_round.showParticipants)
                Positioned(
                  right: 20.w,
                  bottom: actionButtonBottom,
                  child: Column(
                    // 지도로 돌아가기는 앱바 뒤로가기가 맡는다
                    children: [
                      _buildQrButton(isArrestedNow: isArrestedNow),
                      if (allowsChat) ...[
                        SizedBox(height: AppSpacing.vertical8),
                        _buildChatButton(),
                      ],
                      // 참가자 목록에서는 메뉴가 없어 채팅을 남기고, 엄지 자리(맨 아래)에 무전
                      if (hasRadio) ...[
                        SizedBox(height: AppSpacing.vertical8),
                        _buildRadioButton(radio),
                      ],
                    ],
                  ),
                )
              else if (!sceneShown)
                Positioned(
                  right: 20.w,
                  bottom: actionButtonBottom,
                  // 무전 켜진 경찰은 채팅 자리를 무전이 쓰고 채팅은 메뉴로 간다 (#697)
                  child: Column(
                    children: [
                      if (hasRadio)
                        _buildRadioButton(radio)
                      else if (allowsChat)
                        _buildChatButton(),
                    ],
                  ),
                )
              else
                const SizedBox.shrink(),

              /// index 5a: 다른 경찰이 무전 중 — 무전 버튼 바로 위 파란 알약 (if/else로 개수 고정)
              if (showsRadioPill && !sceneShown)
                Positioned(
                  right: 20.w,
                  bottom: actionButtonBottom + 56.w + AppSpacing.vertical8,
                  child: RadioSpeakerPill(
                    isDarkMode: _isDarkMode,
                    label: radioSpeakerLabel(
                      l10n,
                      radio.speakerIdentity!,
                      policeNicknames,
                      mode: _gameMode,
                    ),
                  ),
                )
              else
                const SizedBox.shrink(),

              /// index 5b: 좌측 하단 위성·내 위치 버튼 (지도 모드 한정, if/else로 개수 고정)
              ///
              /// 이탈 중에도 활성화 유지 — 복귀 경로 파악에 필수적이라 차단하면 UX 저해.
              /// 참가자 모드에서는 지도가 안 보이므로 의미 없음 → 숨김.
              /// 대기·설명 장면도 지도를 덮고 규칙 줄과 겹치므로 숨김.
              if (!_round.showParticipants && sceneMode == null)
                Positioned(
                  left: 20.w,
                  bottom: actionButtonBottom,
                  child: Column(
                    children: [
                      SatelliteToggleButton(
                        activeColor: _isDarkMode
                            ? AppColors.green
                            : AppColors.blue,
                        containerSize: 56,
                        iconSize: 32,
                        borderRadius: 16,
                        isDarkMode: _isDarkMode,
                      ),
                      SizedBox(height: AppSpacing.vertical8),
                      MyLocationButton(
                        onPressed: _moveToCurrentLocation,
                        isFocused: _isLocationFocused,
                        focusedColor: _isDarkMode
                            ? AppColors.green
                            : AppColors.blue,
                        unfocusedColor: _isDarkMode
                            ? AppColors.green500
                            : AppColors.blue500,
                        backgroundColor: _isDarkMode ? AppColors.black : null,
                        isDarkMode: _isDarkMode,
                      ),
                    ],
                  ),
                )
              else
                const SizedBox.shrink(),

              /// index 5c: 플로팅 메뉴 — 지도는 가운데 아래, 장면은 오른쪽 아래 (if/else로 개수 고정)
              if (showsFloatingMenu && sceneMode != null)
                // 장면 시안 자리 — 오른쪽 16, 홈 인디케이터 위 28
                Positioned(
                  right: AppSpacing.horizontal16,
                  bottom: AppSpacing.vertical28 + bottomInset,
                  child: GameFabMenu(
                    isDarkMode: _isDarkMode,
                    stacksUp: true,
                    items: [
                      for (final entry in menuEntries)
                        _buildMenuItem(entry, l10n),
                    ],
                  ),
                )
              else if (showsFloatingMenu)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: actionButtonBottom,
                  child: Center(
                    child: GameFabMenu(
                      isDarkMode: _isDarkMode,
                      items: [
                        for (final entry in menuEntries)
                          _buildMenuItem(entry, l10n),
                      ],
                    ),
                  ),
                )
              else
                const SizedBox.shrink(),

              /// index 6: 수감 안내는 버튼을 누를 때만 표시한다.
              if (isArrestedNow && _round.showArrestInfo)
                ArrestLockOverlay(
                  gameId: _gameId,
                  myParticipantId: widget.participantId,
                  gameMode: _gameMode,
                  onClose: () => setState(() => _round.showArrestInfo = false),
                )
              else
                const SizedBox.shrink(),

              /// index 6b: 핑 선택 카드 (if/else로 개수 고정 — ChatOverlay State 보존)
              if (_round.pingCardOffset != null)
                Positioned.fill(
                  child: Stack(
                    children: [
                      GestureDetector(
                        onTap: _closePingCard,
                        behavior: HitTestBehavior.opaque,
                        child: const SizedBox.expand(),
                      ),
                      Positioned(
                        left: _round.pingCardOffset!.dx,
                        top: _round.pingCardOffset!.dy,
                        child: FractionalTranslation(
                          translation: const Offset(-0.5, -1.0),
                          child: PingSelectionCard(
                            isDarkMode: _isDarkMode,
                            onFound: () => _onSelectPing(PingType.found),
                            onSuspect: () => _onSelectPing(PingType.suspect),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              else
                const SizedBox.shrink(),

              /// index 7: 하단 채팅 오버레이 (항상 마지막 고정)
              ///
              /// Stack children 개수가 변하면 ChatOverlay의 index가 바뀌어
              /// Flutter가 기존 State를 dispose하고 새로 생성해버린다.
              /// 위의 if/else 구조로 항상 index 7에 고정해 State를 보존한다.
              if (allowsChat)
                ChatOverlay(
                  gameId: _gameId,
                  myParticipantId: widget.participantId,
                  myTeam: _team,
                  isDarkMode: _isDarkMode,
                  gameMode: _gameMode,
                  teamOnly: _gameMode == GameMode.wanted,
                  visible: _round.showChat,
                  previewInsets: showsFloatingMenu
                      // 가운데 플로팅 버튼과 겹치지 않게 채팅 버튼 바로 위에 띄운다.
                      // 왼쪽은 위성 버튼 자리를 비운다.
                      ? EdgeInsets.only(
                          left:
                              AppSpacing.horizontal20 +
                              56.w +
                              AppSpacing.horizontal8,
                          right: AppSpacing.horizontal20,
                          bottom:
                              actionButtonBottom +
                              56.w +
                              AppSpacing.vertical8 +
                              // 무전 알약이 떠 있으면 그 위로 쌓는다
                              (showsRadioPill
                                  ? 36.h + AppSpacing.vertical8
                                  : 0),
                        )
                      // 양쪽 하단 버튼(56)과 버튼 사이 여백을 비우고, 바닥은 채팅
                      // 버튼 세로 중앙(반 칸 위)에 맞춰 화면 가장자리에서 띄운다.
                      : EdgeInsets.only(
                          left:
                              AppSpacing.horizontal20 +
                              56.w +
                              AppSpacing.horizontal8,
                          right:
                              AppSpacing.horizontal20 +
                              56.w +
                              AppSpacing.horizontal8,
                          bottom: actionButtonBottom + 28.w,
                        ),
                  onOpen: _openChat,
                )
              else
                const SizedBox.shrink(),

              /// index 8: [DEBUG] 개발자 도구 버튼 (if/else로 개수 고정)
              ///
              /// 홈 페이지 FloatingActionButton 패턴과 동일하게 단일 버그 아이콘으로 진입.
              /// release 빌드에서는 kDebugMode = false로 dead-code 제거됨.
              if (kDebugMode && !_round.showChat)
                Positioned(
                  right: 12.w,
                  top: 0,
                  child: SafeArea(
                    bottom: false,
                    // kToolbarHeight: 상단 AppTopBar 높이와 동일.
                    // HUD 아래로 살짝 띄워 디버그 버튼이 타이머/서브타이머와 겹치지 않게.
                    child: Padding(
                      padding: EdgeInsets.only(
                        top: kToolbarHeight + AppSpacing.vertical8,
                      ),
                      child: FloatingActionButton(
                        heroTag: 'game_debug',
                        mini: true,
                        backgroundColor: AppColors.black.withValues(alpha: 0.7),
                        foregroundColor: AppColors.white,
                        onPressed: widget.isDummy
                            ? null
                            : () => _showDebugMenu(),
                        child: const Icon(Icons.bug_report),
                      ),
                    ),
                  ),
                )
              else
                const SizedBox.shrink(),

              /// index 9: 구역 이탈 슬림 배너 (지도 모드 + 구역 밖)
              ///
              /// 화면 가시성 우선 정책: 큰 모달/dim 없이 상단 슬림 배너로만 알림.
              /// MarqueeAlertBanner와 동일 톤(빨강 + BR large + 외부 horizontal 20).
              /// 잠금/페널티 의미는 펄스 보더(index 11), 반복 진동(Timer),
              /// 우측 액션 버튼 IgnorePointer 가드(index 5)가 담당한다.
              ///
              /// AnimatedSwitcher + SlideTransition으로 enter/exit 모두 슬라이드 처리한다
              /// (자식 위젯이 unmount되며 펑 사라지는 잘림 현상 방지).
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    // kToolbarHeight: 상단 AppTopBar(타이머·서브타이머) 높이와 동일.
                    // HUD 아래에 배너가 겹쳐 들어가지 않도록 같은 값을 패딩으로 둔다.
                    padding: EdgeInsets.only(
                      top: kToolbarHeight + AppSpacing.vertical8,
                    ),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      reverseDuration: const Duration(milliseconds: 200),
                      switchInCurve: Curves.easeOut,
                      switchOutCurve: Curves.easeIn,
                      transitionBuilder: (child, anim) => SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0, -1),
                          end: Offset.zero,
                        ).animate(anim),
                        child: FadeTransition(opacity: anim, child: child),
                      ),
                      child:
                          (_round.isZoneExitWarningActive &&
                              !_round.showParticipants &&
                              !_round.showChat)
                          ? ZoneExitBanner(
                              key: const ValueKey('zone-exit-banner'),
                              isDarkMode: _isDarkMode,
                            )
                          : const SizedBox.shrink(
                              key: ValueKey('zone-exit-banner-empty'),
                            ),
                    ),
                  ),
                ),
              ),

              /// 구역 축소로 밀려난 내 위치의 빨간 링 (#668). 터치 차단 없음.
              if (_round.shrinkPulseAt case final at?)
                Positioned(
                  left: at.dx - 54,
                  top: at.dy - 54,
                  child: ShrinkPulseRings(key: _round.shrinkPulseKey),
                )
              else
                const SizedBox.shrink(),

              /// index 10: 구역 이탈 비네트 (가장 위, 터치 차단 없음)
              /// 화면 가장자리에 부드러운 빨강 그라데이션을 깔아 이탈 상태를 알린다.
              /// 중앙은 투명하게 유지되어 지도·플레이그라운드 원·내 위치를 가리지 않음.
              /// 팀 테마 분기는 위젯 내부에서 처리.
              if (_round.isZoneExitWarningActive)
                Positioned.fill(
                  child: ZoneExitVignette(isDarkMode: _isDarkMode),
                )
              else
                const SizedBox.shrink(),

              /// index 11: 역할 배너·출동 카운팅 (가장 위, if/else로 개수 고정)
              /// 카운팅은 장면·지도를 모두 덮는다. 뜰 때 위에 열린 다이얼로그는 닫는다([_clearForDispatch]).
              /// 판 전환 장면이 덮는 동안 배너는 기다린다 — 밑에서 지나가 버리지 않게
              if (intro != null &&
                  intro.showRoleBanner &&
                  !_round.showRoundScene &&
                  !(_round.roleBannerTimer?.isActive ?? false))
                Positioned.fill(
                  child: RoleBanner(
                    key: ObjectKey(_round), // 판이 바뀌면 처음부터 다시 센다
                    gameMode: _gameMode,
                    isPolice: GameTeam.isPolice(_team),
                    onRevealNext: intro.roleBannerLeaving,
                    onDone: intro.roleBannerDone,
                  ),
                )
              else if (intro != null &&
                  intro.showDispatchCountdown &&
                  _round.policeReleaseAt != null)
                Positioned.fill(
                  child: DispatchCountdown(
                    key: ObjectKey(_round), // 판이 바뀌면 처음부터 다시 센다
                    releaseAt: _round.policeReleaseAt!,
                    onDone: intro.dispatchCountdownDone,
                  ),
                )
              else
                const SizedBox.shrink(),

              /// index 11b: 현상수배 판 전환 장면 (if/else로 개수 고정)
              if (_round.showRoundScene)
                Positioned.fill(child: _buildRoundScene())
              else
                const SizedBox.shrink(),

              /// index 12: 게임 도중 감염되는 순간의 경보 (늘 있고 울릴 때만 그린다, 터치는 아래로 지나간다)
              Positioned.fill(
                child: InfectionAlarmOverlay(
                  progress: _infectionAlarm,
                  tapeTop: AppLocalizations.of(context).startAlarmTapeTopZombie,
                  tapeBottom: AppLocalizations.of(context)
                      .startAlarmTapeBottomZombie,
                  // 게임 화면은 한 장이라 스며드는 구간이 없다
                  seepNoise: false,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// [DEBUG 전용] 개발자 도구 메뉴 표시
  ///
  /// 홈 페이지 _showDevMenu와 동일한 패턴 — AppDialog + ListTile 구조.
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
            subtitle: Text('모달 잠깐 뜨다 닫힘', style: AppTextStyles.tag_12),
            onTap: () {
              Navigator.pop(context);
              debugPrint('[GamePage][DEBUG] 🔌 끊김 시뮬레이션 (자동 재연결)');
              ref.read(gameEventStompDatasourceProvider).disconnect();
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
              debugPrint('[GamePage][DEBUG] ❌ 재연결 실패 시뮬레이션 (error 상태)');
              ref
                  .read(gameEventProvider.notifier)
                  .debugForceReconnectExhausted();
            },
          ),
        ],
      ),
    );
  }

  void _openChat() {
    setState(() {
      _round.showChat = true;
      _round.showParticipants = false;
      _round.showArrestInfo = false;
    });
    _closePingCard();
  }

  Widget _buildRoundScene() {
    final people = ref.watch(fetchGameParticipantsProvider(_gameId)).value;
    return WantedRoundScene(
      key: ObjectKey(_round), // 판이 바뀌면 처음부터 다시 센다
      round: ref.read(gameEventProvider).wantedRound!,
      participants: [
        for (final p in [...?people?.police, ...?people?.robbers])
          (participantId: p.participantId, nickname: p.nickname),
      ],
      myParticipantId: widget.participantId,
      startedAt: _round.introStartTime!,
      onDone: () => setState(() => _round.showRoundScene = false),
    );
  }

  Widget _buildRadioButton(RadioSessionState radio) {
    final session = ref.read(radioSessionProvider(_gameId).notifier);
    return RadioPttButton(
      state: radio,
      isDarkMode: _isDarkMode,
      onPress: () async {
        final wasDenied = radio.status == RadioStatus.micDenied;
        await session.press();
        // 거부한 채 다시 눌렀는데 또 안 됐다 — OS가 팝업을 더 안 띄우니 설정으로 안내한다
        if (!mounted || !wasDenied) return;
        if (ref.read(radioSessionProvider(_gameId)).status ==
            RadioStatus.micDenied) {
          _showMicPermissionDialog();
        }
      },
      onRelease: session.release,
      onBlockedTap: () => _explainBlockedRadio(radio.status),
    );
  }

  /// 무전이 안 눌리는 이유(출동 대기·서버 혼잡) — 다른 경찰이 말하는 중이면 알약이 이미 보여서 따로 알리지 않는다
  void _explainBlockedRadio(RadioStatus status) {
    final l10n = AppLocalizations.of(context);
    final String message;
    if (status == RadioStatus.waitingPolice) {
      message = byMode(
        _gameMode,
        classic: l10n.errorCodeRadioPoliceWaitingTime,
        tag: l10n.errorCodeRadioPoliceWaitingTimeTag,
        zombie: l10n.errorCodeRadioPoliceWaitingTimeZombie,
        wanted: l10n.errorCodeRadioPoliceWaitingTimeWanted,
      );
    } else if (status == RadioStatus.serverBusy) {
      message = l10n.errorCodeRadioServerBusy;
    } else {
      return;
    }
    AppSnackbar.show(context, message: message, isDarkMode: _isDarkMode);
  }

  void _showMicPermissionDialog() {
    final l10n = AppLocalizations.of(context);
    AppDialog.show(
      context: context,
      title: l10n.dialogMicPermissionTitle,
      message: l10n.dialogMicPermissionMessage,
      confirmText: l10n.buttonGoToSettings,
      cancelText: l10n.buttonClose,
      onConfirm: () => AppSettings.openAppSettings(),
    );
  }

  /// 무전 identity(참가자 ID 문자열) → 닉네임. 목록을 못 받았으면 빈 맵(알약은 "경찰"로)
  Map<String, String> _policeNicknames() {
    final police =
        ref.watch(fetchGameParticipantsProvider(_gameId)).value?.police ??
        const [];
    return {
      for (final participant in police)
        participant.participantId.toString(): participant.nickname,
    };
  }

  Widget _buildChatButton() {
    final unreadCount = ref.watch(
      chatProvider.select(
        (state) => state.unreadAllCount + state.unreadTeamCount,
      ),
    );
    return Semantics(
      button: true,
      label: AppLocalizations.of(context).chatScopeTeamTitle,
      child: Badge.count(
        count: unreadCount,
        isLabelVisible: unreadCount > 0,
        backgroundColor: AppColors.red,
        textColor: AppColors.white,
        textStyle: AppTextStyles.tag_10,
        child: SvgIconButton(
          assetPath: AppIcons.comment,
          onPressed: _openChat,
          iconColor: _isDarkMode ? AppColors.green : AppColors.blue,
          backgroundColor: _isDarkMode ? AppColors.black : null,
          isDarkMode: _isDarkMode,
        ),
      ),
    );
  }

  String get _evidenceBoardIcon => characterAssetPath(
    team: GameTeam.toLowerKey(GameTeam.robber),
    state: 'home',
  );

  void _showEvidenceBoard() {
    final l10n = AppLocalizations.of(context);
    EventResultBoard.show(
      evidence: ref.read(eventEvidenceProvider),
      context: context,
      arrestCount: ref.read(gameEventProvider).myArrestedRobberIds.length,
      title: l10n.gameEventProgressTitle,
      buttonText: l10n.buttonClose,
      onGoHome: () => Navigator.of(context).pop(),
    );
  }

  GameFabMenuItem _buildMenuItem(GameMenuEntry entry, AppLocalizations l10n) {
    // 메뉴가 열린 사이 구역을 벗어나도 펼쳐진 항목은 그대로라 누르는 시점에 다시 막는다.
    VoidCallback unlessZoneExit(VoidCallback action) => () {
      if (!_round.isZoneExitWarningActive) action();
    };
    final accent = _isDarkMode ? AppColors.green : AppColors.blue;
    return switch (entry) {
      GameMenuEntry.grid => GameFabMenuItem(
        label: l10n.gameMenuGrid,
        icon: AppIcons.grid,
        toggled: _showGrid,
        // 다른 메뉴 아이콘과 같은 팀 색. 켜짐 여부는 지도 위 좌표선과 스크린리더(toggled)로 알 수 있다
        iconColor: accent,
        onTap: _toggleGrid,
      ),
      GameMenuEntry.participants => GameFabMenuItem(
        label: l10n.gameMenuParticipants,
        icon: AppIcons.headcount,
        iconColorMapper: _HeadcountColors(isDarkMode: _isDarkMode),
        onTap: unlessZoneExit(
          () => setState(() => _round.showParticipants = true),
        ),
      ),
      GameMenuEntry.arrest => GameFabMenuItem(
        label: byMode(
          _gameMode,
          classic: l10n.gameMenuArrest,
          tag: l10n.gameMenuArrestTag,
          zombie: l10n.gameMenuArrestZombie,
        ),
        icon: AppIcons.qrScan,
        iconColor: accent,
        onTap: unlessZoneExit(_openQrScanner),
      ),
      GameMenuEntry.myQr => GameFabMenuItem(
        label: l10n.gameMenuMyQr,
        icon: AppIcons.qrCode,
        iconColor: accent,
        onTap: unlessZoneExit(_showMyQrCode),
      ),
      GameMenuEntry.jailed => GameFabMenuItem(
        label: byMode(
          _gameMode,
          classic: l10n.statusJailed,
          tag: l10n.statusJailedTag,
          zombie: l10n.statusJailedTag, // 좀비 모드에서는 이 화면이 없다
        ),
        icon: caughtRobberAssetPath(usesJail: _gameMode.usesJail),
        onTap: unlessZoneExit(
          () => setState(() => _round.showArrestInfo = true),
        ),
      ),
      GameMenuEntry.evidenceBoard => GameFabMenuItem(
        label: l10n.gameMenuEvidence,
        icon: _evidenceBoardIcon,
        onTap: _showEvidenceBoard,
      ),
      // 장면 메뉴 전용 — 지도는 채팅 전용 버튼을 쓴다(DEC-0124·0133)
      GameMenuEntry.chat => GameFabMenuItem(
        label: l10n.gameChatTitle,
        icon: AppIcons.comment,
        iconColor: accent,
        onTap: _openChat,
      ),
    };
  }

  /// QR 버튼 자리 (경찰: 스캔, 도둑: QR 표시, 수감 중 도둑: 수감 안내)
  ///
  /// 수감 중에는 서버가 체포를 거부해 QR이 쓸모없다. 그 자리에 수감 안내 버튼을 둬
  /// 자동 탈옥이 안 됐을 때 수동 탈옥을 바로 찾게 한다.
  Widget _buildQrButton({required bool isArrestedNow}) {
    if (isArrestedNow) {
      return Semantics(
        button: true,
        label: _gameMode.usesJail
            ? AppLocalizations.of(context).gameArrestOverlayTitle
            : AppLocalizations.of(context).gameArrestOverlayTitleTag,
        child: SvgIconButton(
          assetPath: caughtRobberAssetPath(usesJail: _gameMode.usesJail),
          onPressed: () => setState(() => _round.showArrestInfo = true),
          backgroundColor: _isDarkMode ? AppColors.black : null,
          isDarkMode: _isDarkMode,
        ),
      );
    }
    return SvgIconButton(
      assetPath: GameTeam.isPolice(_team) ? AppIcons.qrScan : AppIcons.qrCode,
      onPressed: GameTeam.isPolice(_team) ? _openQrScanner : _showMyQrCode,
      // 다크 화면에서는 무전 버튼·메뉴와 같은 초록 — 아이콘 원본색(파랑)은 라이트 전용
      iconColor: _isDarkMode ? AppColors.green : null,
      backgroundColor: _isDarkMode ? AppColors.black : null,
      isDarkMode: _isDarkMode,
    );
  }

  /// 경찰: QR 스캐너를 열어 도둑을 체포
  Future<void> _openQrScanner() async {
    final gameEventState = ref.read(gameEventProvider);
    final participantInfo = ref.read(gameParticipantProvider);

    // 경찰 대기 시간 가드
    if (!gameEventState.canPoliceArrest(participantInfo: participantInfo)) {
      AppSnackbar.show(
        context,
        message: byMode(
          _gameMode,
          classic: AppLocalizations.of(context).errorCannotArrestDuringWait,
          tag: AppLocalizations.of(context).errorCannotArrestDuringWaitTag,
          zombie: AppLocalizations.of(context)
              .errorCannotArrestDuringWaitZombie,
          wanted: AppLocalizations.of(context)
              .errorCannotArrestDuringWaitWanted,
        ),
      );
      return;
    }

    // 스캐너는 파싱만 담당. 만료 여부는 호출측에서 검증하여 사용자에게 원인을 명확히 안내한다.
    _isQrOpen = true;
    final round = _round;
    final route = _scannerRoute = MaterialPageRoute<QrPayload>(
      builder: (_) => QrScannerPage<QrPayload>(
        title: byMode(
          _gameMode,
          classic: AppLocalizations.of(context).qrScannerWantedRobberTitle,
          tag: AppLocalizations.of(context).qrScannerWantedRobberTitleTag,
          zombie: AppLocalizations.of(context).qrScannerWantedRobberTitleZombie,
          wanted: AppLocalizations.of(context).qrScannerWantedRobberTitleWanted,
        ),
        onParse: QrPayload.tryParse,
      ),
    );
    final QrPayload? payload;
    try {
      payload = await Navigator.push<QrPayload>(context, route);
    } finally {
      _isQrOpen = false;
      _scannerRoute = null;
    }
    // 스캔하는 사이 판이 넘어갔으면 지난 판 수배범의 QR이다
    if (payload == null || !mounted || !identical(round, _round)) return;

    // 만료된 QR (스크린샷 저장 후 재사용 시나리오 등) 차단
    if (payload.isExpiredAt(DateTime.now())) {
      AppSnackbar.show(
        context,
        message: AppLocalizations.of(context).errorExpiredQr,
      );
      return;
    }

    final participantId = payload.participantId;

    final isEvent = ref.read(gameParticipantProvider)?.isEventGame ?? false;
    if (isEvent) {
      // 이벤트 모드: 내가 이미 검거한 운영진이면 차단
      if (ref
          .read(gameEventProvider)
          .myArrestedRobberIds
          .contains(participantId)) {
        AppSnackbar.show(
          context,
          message: byMode(
            _gameMode,
            classic: AppLocalizations.of(context).errorAlreadyArrested,
            tag: AppLocalizations.of(context).errorAlreadyArrestedTag,
            // 좀비 모드에서는 이 화면이 없다
            zombie: AppLocalizations.of(context).errorAlreadyArrestedTag,
            wanted: AppLocalizations.of(context).errorAlreadyArrestedWanted,
          ),
        );
        return;
      }
      // 체포 요청만 전송. 카운트·증거 다이얼로그는 STOMP ARREST 수신 시 처리(스펙 §3).
      final ok = await ref
          .read(gameEventProvider.notifier)
          .requestEventArrest(_gameId, participantId);
      if (!ok && mounted) {
        AppSnackbar.show(
          context,
          message: byMode(
            _gameMode,
            classic: AppLocalizations.of(context).errorEventArrestRequestFailed,
            tag: AppLocalizations.of(context).errorEventArrestRequestFailedTag,
            // 좀비 모드에서는 이 화면이 없다
            zombie: AppLocalizations.of(context)
                .errorEventArrestRequestFailedTag,
          ),
        );
      }
      return;
    }

    // --- 이하 기존 일반 모드 로직(전역 arrestedParticipantIds 기반) ---

    // 이미 체포된 도둑 체크
    final arrestedIds = ref.read(gameEventProvider).arrestedParticipantIds;
    final escapedIds = ref.read(gameEventProvider).escapedParticipantIds;
    if (arrestedIds.contains(participantId) &&
        !escapedIds.contains(participantId)) {
      AppSnackbar.show(
        context,
        message: byMode(
          _gameMode,
          classic: AppLocalizations.of(context).errorAlreadyArrested,
          tag: AppLocalizations.of(context).errorAlreadyArrestedTag,
          // 좀비 모드에서는 이 화면이 없다
          zombie: AppLocalizations.of(context).errorAlreadyArrestedTag,
          wanted: AppLocalizations.of(context).errorAlreadyArrestedWanted,
        ),
      );
      return;
    }

    // QR 스캔 = 대면 확인 완료 → 즉시 체포
    ref.read(gameEventProvider.notifier).arrestRobber(_gameId, participantId);
  }

  /// 도둑: 자신의 QR 코드 표시
  Future<void> _showMyQrCode() async {
    _isQrOpen = true;
    try {
      await QrDisplayDialog.show(
        context: context,
        participantId: widget.participantId,
        gameMode: _gameMode,
      );
    } finally {
      _isQrOpen = false;
    }
  }

  /// 상단 앱바 (흰색 배경, 높이 64px)
  ///
  /// 대기실 등 다른 페이지 앱바 스타일과 동일.
  Widget _buildAppBar() {
    final l10n = AppLocalizations.of(context);
    final notifications = ref.watch(chatNotificationEnabledProvider);
    // ref.watch는 항상 무조건 호출해야 Riverpod 구독이 올바르게 등록됨
    final stompGameStartTime = ref.watch(
      gameEventProvider.select((s) => s.gameStartTime),
    );
    final participantInfo = ref.watch(gameParticipantProvider);
    final participantStartTime = IsoTimestampParser.parse(
      participantInfo?.gameStartTime,
    );
    // 우선순위: 더미 시작 시각 → STOMP START 이벤트 시각 → 대기실 게임 시작 시각
    final gameStartTime =
        _dummyStartTime ?? stompGameStartTime ?? participantStartTime;

    return AppTopBar(
      isDarkMode: _isDarkMode,
      // 채팅·참가자 목록 위에선 뒤로가기로 지도에 돌아간다 — 나가기를 두면 잘못 눌러 게임을 나간다
      leading: _round.showChat || _round.showParticipants
          ? Tooltip(
              message: l10n.gameChatBackToMap,
              child: PreviousButton(
                onPressed: () {
                  if (_round.showChat) {
                    ref.read(chatProvider.notifier).updateSheetExpanded(false);
                  }
                  setState(() {
                    _round.showChat = false;
                    _round.showParticipants = false;
                  });
                },
                color: _isDarkMode ? AppColors.black200 : AppColors.black800,
              ),
            )
          // 경찰 대기 중엔 나갈 수 없어 나가기 버튼을 두지 않는다
          : _policeHeldBeforeDispatch
          ? null
          : _buildAppBarIcon(
              AppIcons.gameOut,
              tooltip: l10n.buttonLeave,
              onTap: _confirmLeaveGame,
              isDark: _isDarkMode,
            ),
      titleWidget: GameTimerText(
        startTime: gameStartTime,
        totalDuration: participantInfo?.roundLength,
        chaserWait: participantInfo?.chaserWait,
        revealInterval: participantInfo?.revealInterval,
        gameMode: _gameMode,
        nextShrinkAt: _round.shrinkAt == null
            ? null
            : (now) => _round.shrinkAt!(now).nextAt,
        zoneWarningAt: _round.warningFlow == null ? null : _zoneWarningAt,
        isDarkMode: _isDarkMode,
      ),
      actions: [
        if (_round.showChat)
          _buildAppBarIcon(
            notifications ? AppIcons.chatBellOn : AppIcons.chatBellOff,
            tooltip: notifications
                ? l10n.communityMenuNotificationOff
                : l10n.communityMenuNotificationOn,
            padding: EdgeInsets.only(left: AppSpacing.horizontal24),
            color: notifications
                ? (_isDarkMode ? AppColors.green : AppColors.blueVer2Basic)
                : AppColors.black400,
            onTap: () {
              ref.read(chatNotificationEnabledProvider.notifier).state =
                  !notifications;
              if (notifications) {
                ref.read(chatProvider.notifier).dismissPreview();
              }
            },
            isDark: _isDarkMode,
          )
        else
          _buildAppBarIcon(
            AppIcons.info,
            tooltip: l10n.titleGameRules,
            padding: EdgeInsets.only(left: AppSpacing.horizontal24),
            onTap: _showGameRulesDialog,
            isDark: _isDarkMode,
          ),
        SizedBox(width: AppSpacing.horizontal16),
      ],
    );
  }

  /// 커뮤니티 앱바와 같은 아이콘 버튼 — 왼쪽 여백 24 + 아이콘 24 = IconButton
  /// 최소 폭 48에 딱 맞아 아이콘 간격이 24가 되고, 뒤의 SizedBox(16)로 우측
  /// 여백이 16이 된다. leading은 padding 없이 기본 슬롯(56)에 두면 좌측 16.
  Widget _buildAppBarIcon(
    String assetPath, {
    required VoidCallback onTap,
    required bool isDark,
    EdgeInsetsGeometry? padding,
    String? tooltip,
    Color? color,
  }) {
    return IconButton(
      tooltip: tooltip,
      onPressed: () {
        VibrationService.instance().buttonTap();
        onTap();
      },
      padding: padding,
      icon: SvgPicture.asset(
        assetPath,
        width: 24.w,
        height: 24.h,
        colorFilter: ColorFilter.mode(
          color ?? (isDark ? AppColors.black200 : AppColors.black500),
          BlendMode.srcIn,
        ),
      ),
    );
  }
}

/// 참가자 메뉴의 두 사람 아이콘 색. 앞사람은 팀 색, 뒷사람은 옅은 팀 색.
class _HeadcountColors extends ColorMapper {
  const _HeadcountColors({required this.isDarkMode});

  final bool isDarkMode;

  // icon_headcount.svg 원본 색
  static const _front = Color(0xFF69B6FF);
  static const _back = Color(0xFF339DFF);

  @override
  Color substitute(
    String? id,
    String elementName,
    String attributeName,
    Color color,
  ) => switch (color) {
    _front => isDarkMode ? AppColors.green : AppColors.blue,
    _back => isDarkMode ? AppColors.green500 : AppColors.blueVer2Basic,
    _ => color,
  };
}
