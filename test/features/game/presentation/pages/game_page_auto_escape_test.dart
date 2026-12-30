import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:clock/clock.dart';
import 'package:cops_and_robbers/core/constants/ticket_policy.dart';
import 'package:cops_and_robbers/core/services/ads/ad_service.dart';
import 'package:cops_and_robbers/core/services/server_clock.dart';
import 'package:cops_and_robbers/features/purchase/data/datasources/purchase_remote_datasource.dart';
import 'package:cops_and_robbers/features/purchase/data/models/purchase_models.dart';
import 'package:cops_and_robbers/features/purchase/presentation/providers/purchase_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:cops_and_robbers/features/game/domain/start_flow.dart';
import 'package:cops_and_robbers/core/utils/iso_timestamp_parser.dart';
import 'package:cops_and_robbers/features/radio/data/datasources/radio_api_datasource.dart';
import 'package:cops_and_robbers/features/radio/data/datasources/radio_room_port.dart';
import 'package:cops_and_robbers/features/radio/data/models/radio_token_model.dart';
import 'package:cops_and_robbers/features/radio/presentation/providers/radio_session_provider.dart';
import 'package:cops_and_robbers/features/radio/presentation/widgets/radio_ptt_button.dart';
import 'package:cops_and_robbers/core/constants/app_colors.dart';
import 'package:cops_and_robbers/core/constants/app_icons.dart';
import 'package:cops_and_robbers/core/constants/map_styles.dart';
import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/core/constants/game_team.dart';
import 'package:cops_and_robbers/core/theme/role_theme_provider.dart';
import 'package:cops_and_robbers/core/widgets/navigation/app_top_bar.dart';
import 'package:cops_and_robbers/core/widgets/buttons/previous_button.dart';
import 'package:cops_and_robbers/features/chat/presentation/providers/chat_notification_provider.dart';
import 'package:cops_and_robbers/core/widgets/buttons/svg_icon_button.dart';
import 'package:cops_and_robbers/core/widgets/buttons/my_location_button.dart';
import 'package:cops_and_robbers/core/widgets/chat/community_message_input.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/participant_overlay.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/arrest_lock_overlay.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/game_fab_menu.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/google_map_view.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/game_timer_text.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/jail_bars_overlay.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/police_start_countdown.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/qr_display_dialog.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/marquee_alert_banner.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/start/chase_scene.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/start/chase_scene_rules.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/start/dispatch_countdown.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/start/start_banners.dart';
import 'package:cops_and_robbers/core/widgets/map/app_map.dart';
import 'package:cops_and_robbers/features/game/data/models/game_event_model.dart';
import 'package:cops_and_robbers/core/services/lifecycle/app_lifecycle_service.dart';
import 'package:cops_and_robbers/core/widgets/dialogs/reconnect_modal.dart';
import 'package:cops_and_robbers/features/chat/data/datasources/chat_stomp_datasource.dart';
import 'package:cops_and_robbers/features/chat/data/models/chat_message_dto.dart';
import 'package:cops_and_robbers/features/chat/presentation/widgets/chat_overlay.dart';
import 'package:cops_and_robbers/features/chat/presentation/widgets/chat_preview_card.dart';
import 'package:cops_and_robbers/features/chat/presentation/providers/chat_provider.dart';
import 'package:cops_and_robbers/features/game/data/datasources/game_event_stomp_datasource.dart';
import 'package:cops_and_robbers/features/game/data/datasources/game_system_api_datasource.dart';
import 'package:cops_and_robbers/features/game/data/models/game_area_model.dart';
import 'package:cops_and_robbers/features/game/presentation/pages/game_page.dart';
import 'package:cops_and_robbers/features/game/presentation/providers/game_event_provider.dart';
import 'package:cops_and_robbers/features/game/presentation/providers/player_game_record_provider.dart';
import 'package:cops_and_robbers/core/services/background/background_service_provider.dart';
import 'package:cops_and_robbers/core/services/background/method_channel_background_service.dart';
import 'package:cops_and_robbers/features/session/data/datasources/session_remote_datasource.dart';
import 'package:cops_and_robbers/features/session/data/models/in_game_participants_response.dart';
import 'package:cops_and_robbers/core/services/storage/game_rules_hint_prefs.dart';
import 'package:cops_and_robbers/features/session/data/models/game_settings_response.dart';
import 'package:cops_and_robbers/features/session/data/models/user_game_status_model.dart';
import 'package:cops_and_robbers/features/session/presentation/providers/game_participant_provider.dart';
import 'package:cops_and_robbers/features/session/presentation/providers/session_provider.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
// 지도 플러그인의 네이티브 경계만 교체한다 (앱 로직은 실제 객체 사용).
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../helpers/fake_mapbox.dart';

class _Location extends GeolocatorPlatform {
  final positions = StreamController<Position>.broadcast();
  bool inside = true;
  bool failCurrentPosition = false;
  @override
  Future<bool> isLocationServiceEnabled() async => true;
  @override
  Future<LocationPermission> checkPermission() async =>
      LocationPermission.always;
  @override
  Future<Position> getCurrentPosition({
    LocationSettings? locationSettings,
  }) async {
    if (failCurrentPosition) throw const LocationServiceDisabledException();
    return position(inside);
  }

  @override
  Future<Position?> getLastKnownPosition({
    bool forceLocationManager = false,
  }) async => null;
  @override
  Stream<Position> getPositionStream({LocationSettings? locationSettings}) =>
      positions.stream;

  Position position(bool inside) => Position(
    latitude: inside ? 37.5665 : 37.5668,
    longitude: 126.9780,
    timestamp: clock.now(),
    accuracy: 3,
    altitude: 0,
    altitudeAccuracy: 0,
    heading: 0,
    headingAccuracy: 0,
    speed: 0,
    speedAccuracy: 0,
  );
}

class _Socket extends GameEventStompDatasource {
  final events = StreamController<GameEventModel>.broadcast();
  @override
  Stream<GameEventModel> get onEvent => events.stream;
  final connections = StreamController<StompConnectionState>.broadcast();
  StompConnectionState connection = StompConnectionState.disconnected;
  @override
  StompConnectionState get currentState => connection;
  @override
  Stream<StompConnectionState> get onConnectionState => connections.stream;
  void emit(StompConnectionState value) {
    connection = value;
    connections.add(value);
  }

  /// false면 재연결 시도가 와도 연결하지 않는다 — 끊긴 상태를 유지하는 시나리오용.
  bool acceptConnect = true;

  @override
  void connect(String wsUrl, String accessToken) {
    if (acceptConnect) emit(StompConnectionState.connected);
  }

  @override
  void subscribeEvents(int gameId, {required String team}) {}
}

class _Chat extends ChatStompDatasource {
  final messages = StreamController<ChatMessageDto>.broadcast();
  @override
  Stream<ChatMessageDto> get onMessage => messages.stream;
  @override
  void connect(String wsUrl, String accessToken) {}

  /// 채팅 구독을 예약한 횟수 — 좀비 방은 채팅에 아예 붙지 않는다
  int subscribes = 0;
  @override
  void subscribeChat(int gameId, String team) {
    subscribes++;
    super.subscribeChat(gameId, team);
  }
}

class _GameApi implements GameSystemApi {
  int escapes = 0;
  Completer<void>? escapeGate;

  /// 남은 횟수만큼 탈옥 요청을 실패시킨다. 요청 수(escapes)는 그대로 센다.
  int failures = 0;

  @override
  Future<void> escape(int gameId) async {
    escapes++;
    final gate = escapeGate;
    if (gate != null) await gate.future;
    if (failures-- > 0) throw Exception('temporary HTTP failure');
  }

  Completer<GameAreaModel>? areaGate;
  GameAreaModel area = const GameAreaModel(
    areaType: GameAreaType.circle,
    circle: CircleAreaModel(
      playgroundCenter: LatLngModel(latitude: 37.5665, longitude: 126.9780),
      playgroundRadiusInMeters: 500,
      jailCenter: LatLngModel(latitude: 37.5665, longitude: 126.9780),
      jailRadiusInMeters: 20,
    ),
  );
  @override
  Future<GameAreaModel> getArea(int gameId) =>
      areaGate?.future ?? Future.value(area);
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _SessionApi implements SessionRemoteDataSource {
  int requests = 0;
  int failures = 0;
  late GameSettingsResponse settings;
  InGameParticipantsResponse participants = const InGameParticipantsResponse(
    police: [
      InGameParticipant(participantId: 101, nickname: '경찰1', status: 'ALIVE'),
      InGameParticipant(participantId: 102, nickname: '경찰2', status: 'ALIVE'),
    ],
    robbers: [
      InGameParticipant(participantId: 5, nickname: '도둑', status: 'JAILED'),
    ],
  );

  @override
  Future<GameSettingsResponse> fetchGameSettings(int gameId) async => settings;

  @override
  Future<InGameParticipantsResponse> fetchGameParticipants(int gameId) async {
    requests++;
    if (failures-- > 0) throw Exception('temporary HTTP failure');
    return participants;
  }

  /// 앱이 돌아올 때 확인하는 내 게임 상태. 끝난 판이면 GAME_OVER 유실 대비 결과 화면이 뜬다.
  UserGameStatusModel activeGame = const UserGameStatusModel(
    isParticipating: true,
    participationInfo: UserGameParticipationModel(
      gameId: 1,
      participantId: 5,
      gameStatus: 'IN_PROGRESS',
      team: 'ROBBER',
    ),
  );

  @override
  Future<UserGameStatusModel> getMyActiveGame() async => activeGame;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// 내 광고 티켓 장수를 답하는 서버. null이면 조회가 실패한다
class _TicketApi implements PurchaseRemoteDataSource {
  int? adCount;

  @override
  Future<TicketCountResponseModel> getTicketCount() async => adCount == null
      ? throw Exception('temporary HTTP failure')
      : TicketCountResponseModel(count: 0, adCount: adCount!);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// 게임이 끝난 뒤의 전면 광고 — 광고 SDK 경계
class _Interstitial implements LoadedInterstitial {
  int shown = 0;

  @override
  void show({required VoidCallback onComplete}) => shown++;
}

/// 무전 토큰 거절 응답 — 본문이 없으면(code == null) 코드 없는 실패다
DioException _radioRejected(int status, [String? code]) => DioException(
  requestOptions: RequestOptions(path: '/api/games/1/radio/token'),
  response: Response(
    requestOptions: RequestOptions(path: '/api/games/1/radio/token'),
    statusCode: status,
    data: code == null
        ? null
        : {'errorCode': code, 'title': '', 'status': status, 'detail': ''},
  ),
  type: DioExceptionType.badResponse,
);

/// 게임 서버의 무전 토큰 API 경계 (#722)
class _RadioApi implements RadioApi {
  /// null이면 토큰을 준다. 기본값은 이 가짜를 넣기 전 테스트 바인딩의 HTTP가 주던
  /// 본문 없는 400 — 다른 경찰 테스트의 무전은 그대로 "연결 중"에 머문다.
  DioException? rejectWith = _radioRejected(400);

  /// 무전 입장을 시도한 횟수
  int tokenRequests = 0;

  @override
  Future<RadioTokenModel> issueToken(int gameId) async {
    tokenRequests++;
    if (rejectWith != null) throw rejectWith!;
    String part(Object json) =>
        base64Url.encode(utf8.encode(jsonEncode(json))).replaceAll('=', '');
    return RadioTokenModel(
      url: 'wss://radio.test',
      room: 'game-1-police',
      identity: '5',
      token: '${part({'alg': 'HS256'})}.${part({'iat': 0, 'exp': 120})}.sig',
      expiresAt: '2026-11-10T21:30:00+09:00',
    );
  }
}

/// 음성 서버(LiveKit) 경계 — 들어가기만 하고 아무도 말하지 않는 방
class _RadioRoom implements RadioRoomPort {
  @override
  Stream<RadioRoomEvent> get events => const Stream.empty();
  @override
  Future<void> connect(String url, String token) async {}
  @override
  Future<void> publishMutedMic() async {}
  @override
  Future<void> setMicMuted(bool muted) async {}
  @override
  Future<void> disconnect() async {}
}

Future<void> openFloatingMenu(WidgetTester tester) async {
  await tester.tap(find.byType(GameFabMenu));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
}

Future<void> tapFloatingMenuItem(WidgetTester tester, String label) async {
  await openFloatingMenu(tester);
  await tester.tap(find.text(label));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
}

void main() {
  late _Location location;
  late _Socket socket;
  late _Chat chat;
  late _GameApi game;
  late _SessionApi session;
  late _RadioApi radio;
  late _TicketApi tickets;
  late _Interstitial interstitial;
  late AdService ads;
  late ProviderContainer container;
  late List<MethodCall> backgroundCalls;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    // 백그라운드 인프라 채널(Android FGS / iOS Live Activity) 경계 — 호출만 기록한다.
    backgroundCalls = [];
    const backgroundChannel = MethodChannel(
      MethodChannelBackgroundService.channelName,
    );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(backgroundChannel, (call) async {
          backgroundCalls.add(call);
          return null;
        });
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(backgroundChannel, null),
    );
    FlutterSecureStorage.setMockInitialValues({'access_token': 'test'});
    dotenv.loadFromString(envString: 'API_BASE_URL=http://localhost:8080');
    location = _Location();
    socket = _Socket();
    chat = _Chat();
    game = _GameApi();
    session = _SessionApi();
    radio = _RadioApi();
    tickets = _TicketApi();
    interstitial = _Interstitial();
    // initialize()를 부르는 테스트에서만 광고가 나온다
    ads = AdService(
      isAdsEnabled: () => true,
      sdkInitializer: () async => true,
      loader: (_) async => interstitial,
    );
    final oldLocation = GeolocatorPlatform.instance;
    GeolocatorPlatform.instance = location;
    // 지도 조작 없이 넘겨받은 값만 보는 테스트라 네이티브 지도는 만들지 않는다
    useFakeMapbox().creationGate = Completer<void>();
    addTearDown(() {
      GeolocatorPlatform.instance = oldLocation;
      location.positions.close();
      socket.connections.close();
      socket.events.close();
      chat.messages.close();
      socket.dispose();
    });
    final recordDir = Directory.systemTemp.createTempSync('game_page_test');
    addTearDown(() => recordDir.deleteSync(recursive: true));
    container = ProviderContainer(
      overrides: [
        gameEventStompDatasourceProvider.overrideWithValue(socket),
        chatStompDatasourceProvider.overrideWithValue(chat),
        gameSystemApiProvider.overrideWithValue(game),
        sessionRemoteDataSourceProvider.overrideWithValue(session),
        radioApiProvider.overrideWithValue(radio),
        purchaseRemoteDataSourceProvider.overrideWithValue(tickets),
        adServiceProvider.overrideWithValue(ads),
        radioRoomFactoryProvider.overrideWithValue(_RadioRoom.new),
        // 실제 채널 구현으로 잠금 화면 현황 전송까지 연결한다(호스트 플랫폼 기본값은 no-op).
        backgroundServiceProvider.overrideWithValue(
          MethodChannelBackgroundService(),
        ),
        // 내 기록 파일은 실제 임시 디렉터리에 쓴다 (path_provider 채널은 테스트에 없다).
        gameRecordDirProvider.overrideWith((ref) async => recordDir),
      ],
    );
    container.read(gameParticipantProvider.notifier)
      ..setGameInfo(gameId: 1, participantId: 5, nickname: '도둑', team: 'ROBBER')
      // 방장이 무전을 켠 방 — 경찰 화면에 무전 버튼이 있는 테스트들의 전제다 (#723)
      ..initFromLobby(
        participantId: 5,
        roundTimeMinutes: 30,
        radioEnabled: true,
      )
      // 서버 시각 문자열은 시간대를 명시한다 — 시간대가 없으면 IsoTimestampParser가
      // KST로 해석하므로, 단말 시간대가 KST가 아닌 CI(UTC)에서 9시간 어긋난다.
      ..setGameStartTime(
        DateTime.now()
            .subtract(const Duration(minutes: 1))
            .toUtc()
            .toIso8601String(),
      );
    addTearDown(container.dispose);
  });

  Future<void> mount(
    WidgetTester tester, {
    Size size = const Size(393, 1200),
    String team = 'ROBBER',
    Locale locale = const Locale('ko'),
    double textScale = 1,
    GoRouter? router,
  }) async {
    addTearDown(() async {
      if (tester.binding.lifecycleState == AppLifecycleState.paused) {
        for (final state in [
          AppLifecycleState.hidden,
          AppLifecycleState.inactive,
          AppLifecycleState.resumed,
        ]) {
          tester.binding.handleAppLifecycleStateChanged(state);
        }
      }
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
    });
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: ScreenUtilInit(
          designSize: const Size(393, 852),
          builder: (_, _) {
            Widget scaled(BuildContext context, Widget? child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.linear(textScale)),
              child: child!,
            );
            if (router != null) {
              return MaterialApp.router(
                routerConfig: router,
                locale: locale,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                builder: scaled,
              );
            }
            return MaterialApp(
              locale: locale,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              builder: scaled,
              home: GamePage(sessionId: '1', team: team, participantId: 5),
            );
          },
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
  }

  /// 펌프에 맞춰 흐르는 시계. tester.binding.clock은 2015년에서 시작해 하네스의
  /// 서버 시작 시각(실제 지금 기준)과 11년 어긋난다 — 그대로 쓰면 게임이 미래에
  /// 시작한 셈이 되어 시작 장면이 뜬다. 지금으로 옮겨 두 시각을 맞춘다.
  Clock gameClock(WidgetTester tester) {
    final offset = DateTime.now().difference(tester.binding.clock.now());
    return Clock(() => tester.binding.clock.now().add(offset));
  }

  /// 위치 하나를 보내고 위치 콜백까지 처리한다.
  Future<void> sendPosition(WidgetTester tester, {required bool inside}) async {
    location.inside = inside;
    location.positions.add(location.position(inside));
    await tester.pump();
  }

  // 맛보기 5분 게임인데 바뀐 설정이 늦게 와 대기방에서 게임 시간을 비운 채 넘어왔다 (#818)
  testWidgets('trial_game_uses_five_minutes_when_lobby_settings_came_late', (
    tester,
  ) async {
    final startedAt = DateTime.now()
        .subtract(const Duration(minutes: 2))
        .toUtc()
        .toIso8601String();
    container.read(gameParticipantProvider.notifier)
      ..setGameInfo(gameId: 1, participantId: 5, nickname: '도둑', team: 'ROBBER')
      ..initFromLobby(
        participantId: 5,
        policeWaitMinutes: 5,
        locationRevealIntervalMinutes: 5,
      )
      ..setGameStartTime(startedAt);
    session.settings = GameSettingsResponse(
      roundDurationMinutes: 5,
      locationRevealIntervalMinutes: 2,
      policeWaitMinutes: 1,
      maxParticipants: 10,
      // 시작 직전에 만들어진 응답이라 지난 판의 시작 시각이 들어 있다
      gameStartTime: DateTime.now()
          .subtract(const Duration(hours: 1))
          .toUtc()
          .toIso8601String(),
    );

    await mount(tester);

    final timer = tester.widget<GameTimerText>(find.byType(GameTimerText));
    expect(timer.policeWaitMinutes, 1);
    expect(timer.locationRevealIntervalMinutes, 2);
    expect(timer.totalDuration, const Duration(minutes: 5));
    expect(timer.startTime, IsoTimestampParser.parse(startedAt));
  });

  for (final dragAfterFailure in [false, true]) {
    testWidgets('failed_location_clears_focus_drag_$dragAfterFailure', (
      tester,
    ) async {
      await mount(tester);
      location.failCurrentPosition = true;
      await tester.tap(find.byType(MyLocationButton));
      await tester.pump();
      if (dragAfterFailure) {
        tester.widget<AppMap>(find.byType(AppMap)).onCameraMoveStarted!();
        await tester.pump();
      }
      expect(
        tester
            .widget<MyLocationButton>(find.byType(MyLocationButton))
            .isFocused,
        isFalse,
      );
    });
  }

  for (final dragAfterCreation in [false, true]) {
    testWidgets('manual_location_creates_map_drag_$dragAfterCreation', (
      tester,
    ) async {
      location.failCurrentPosition = true;
      game.areaGate = Completer<GameAreaModel>();
      await mount(tester);
      expect(find.byType(AppMap), findsNothing);
      location.failCurrentPosition = false;
      await tester.tap(find.byType(MyLocationButton));
      await tester.pump();
      await tester.pump();
      final map = tester.widget<AppMap>(find.byType(AppMap));
      expect(map.initialCameraPosition.target, const LatLng(37.5665, 126.9780));
      if (dragAfterCreation) {
        map.onCameraMoveStarted!();
        await tester.pump();
      }
      expect(
        tester
            .widget<MyLocationButton>(find.byType(MyLocationButton))
            .isFocused,
        !dragAfterCreation,
      );
    });
  }

  testWidgets('manual_camera_move_keeps_focus_until_the_next_user_drag', (
    tester,
  ) async {
    await mount(tester);
    await tester.tap(find.byType(MyLocationButton));
    await tester.pump();
    final map = tester.widget<AppMap>(find.byType(AppMap));
    map.onCameraMoveStarted!();
    await tester.pump();
    expect(
      tester.widget<MyLocationButton>(find.byType(MyLocationButton)).isFocused,
      isTrue,
    );
    map.onCameraMoveStarted!();
    await tester.pump();
    expect(
      tester.widget<MyLocationButton>(find.byType(MyLocationButton)).isFocused,
      isFalse,
    );
  });

  for (final isPolygon in [false, true]) {
    testWidgets(
      'initial_map_uses_delayed_game_area_with_bounds_when_gps_fails_polygon_$isPolygon',
      (tester) async {
        location.failCurrentPosition = true;
        game.areaGate = Completer<GameAreaModel>();
        if (isPolygon) {
          game.area = const GameAreaModel(
            areaType: GameAreaType.polygon,
            polygon: PolygonAreaModel(
              playgroundPolygon: [
                LatLngModel(latitude: 37.56, longitude: 126.97),
                LatLngModel(latitude: 37.57, longitude: 126.97),
                LatLngModel(latitude: 37.57, longitude: 126.98),
                LatLngModel(latitude: 37.56, longitude: 126.98),
              ],
              jailPolygon: [
                LatLngModel(latitude: 37.565, longitude: 126.975),
                LatLngModel(latitude: 37.566, longitude: 126.975),
                LatLngModel(latitude: 37.566, longitude: 126.976),
              ],
            ),
          );
        }
        await mount(tester);
        final mapState = tester.state<GoogleMapViewState>(
          find.byType(GoogleMapView),
        );
        expect(find.byType(AppMap), findsNothing);
        expect(
          tester
              .widget<MyLocationButton>(find.byType(MyLocationButton))
              .isFocused,
          isFalse,
        );

        game.areaGate!.complete(game.area);
        await tester.pump();
        await tester.pump();
        expect(
          tester.state<GoogleMapViewState>(find.byType(GoogleMapView)),
          same(mapState),
        );
        final map = tester.widget<AppMap>(find.byType(AppMap));
        final target = map.initialCameraPosition.target;
        expect(target.latitude, closeTo(isPolygon ? 37.565 : 37.5665, 1e-9));
        expect(target.longitude, closeTo(isPolygon ? 126.975 : 126.9780, 1e-9));
        expect(map.cameraTargetBounds.bounds!.contains(target), isTrue);
        expect(
          map.cameraTargetBounds.bounds!.contains(
            const LatLng(35.1796, 129.0756),
          ),
          isFalse,
        );
        expect(map.minMaxZoomPreference.minZoom, isPolygon ? 13 : 14);
        expect(map.myLocationEnabled, isTrue);
        expect(
          map.polygons.any((p) => p.polygonId.value == 'outside_overlay'),
          isTrue,
        );
        if (isPolygon) {
          expect(map.circles, isEmpty);
          expect(
            map.polygons
                .singleWhere((p) => p.polygonId.value == 'playground_border')
                .points,
            [
              const LatLng(37.56, 126.97),
              const LatLng(37.57, 126.97),
              const LatLng(37.57, 126.98),
              const LatLng(37.56, 126.98),
            ],
          );
        } else {
          expect(map.circles.map((c) => c.circleId.value).toSet(), {
            'playground',
            'jail',
          });
        }
        expect(tester.takeException(), isNull);
      },
    );
  }

  /// 애니메이션이 프레임마다 진행하도록 100ms씩 흘린다.
  Future<void> advance(WidgetTester tester, Duration d) async {
    for (var i = 0; i < d.inMilliseconds ~/ 100; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  /// 방금 시작한 게임 — 설정은 재접속처럼 서버에서 불러온다.
  /// 기본은 역할 배너가 바로 뜨는 시점([roleBannerLead])만큼 지난 상태다.
  void setFreshGame({
    Duration startedAgo = roleBannerLead,
    required String team,
    required int policeWaitMinutes,
    bool isEventGame = false,
    bool radioEnabled = false,
  }) {
    container
        .read(gameParticipantProvider.notifier)
        .setGameInfo(gameId: 1, participantId: 5, nickname: '참가자', team: team);
    session.settings = GameSettingsResponse(
      roundDurationMinutes: 30,
      locationRevealIntervalMinutes: 3,
      policeWaitMinutes: policeWaitMinutes,
      maxParticipants: 10,
      isEventGame: isEventGame,
      radioEnabled: radioEnabled,
      gameStartTime: DateTime.now()
          .subtract(startedAgo)
          .toUtc()
          .toIso8601String(),
    );
  }

  // 시작 공지("제한 시간은 N분")는 역할 배너에 가려진 위쪽에서 먼저 흐르지 않고,
  // 장면이 열리면 게임 안내의 첫 장으로 먼저 보인다. 장면에는 위쪽 공지 줄이 없다
  testWidgets('start_notice_shows_first_in_scene_guide_card_when_game_starts', (
    tester,
  ) async {
    await withClock(gameClock(tester), () async {
      setFreshGame(team: 'POLICE', policeWaitMinutes: 5);
      session.participants = const InGameParticipantsResponse(
        police: [
          InGameParticipant(
            participantId: 5,
            nickname: '경찰',
            status: 'POLICE_WAITING',
          ),
        ],
        robbers: [],
      );
      await mount(tester, team: 'POLICE');
      // 역할 배너 중 — 위쪽에 공지 배너가 먼저 떠서는 안 된다
      expect(find.byType(RoleBanner), findsOneWidget);
      expect(find.byType(MarqueeAlertBanner), findsNothing);

      await advance(tester, const Duration(seconds: 5)); // 장면이 떠 있다
      expect(find.byType(ChaseScene), findsOneWidget);
      final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));
      expect(
        find.descendant(
          of: find.byType(ChaseScene),
          matching: find.text(l10n.gameEventStartTime(30)),
        ),
        findsOneWidget,
      );
      expect(find.byType(MarqueeAlertBanner), findsNothing);
      await tester.pump(const Duration(seconds: 40));
    });
  });

  // 경찰 폰 시계가 서버보다 3초 느리다 — 장면·카운팅은 보정한 시작 시각으로 센다
  testWidgets('start_time_is_moved_to_device_clock_when_device_is_behind', (
    tester,
  ) async {
    addTearDown(ServerClock.instance.reset);
    await withClock(gameClock(tester), () async {
      setFreshGame(team: 'POLICE', policeWaitMinutes: 5);
      ServerClock.instance.observeEvent(
        clock.now().add(const Duration(seconds: 3)),
      );
      await mount(tester, team: 'POLICE');
      await advance(tester, const Duration(seconds: 6));

      final server = IsoTimestampParser.parse(session.settings.gameStartTime)!;
      expect(
        tester.widget<ChaseScene>(find.byType(ChaseScene)).gameStartTime,
        server.subtract(ServerClock.instance.offset),
      );
      expect(
        ServerClock.instance.offset,
        greaterThan(const Duration(seconds: 2)),
      );
      await tester.pump(const Duration(seconds: 40));
    });
  });

  // 방금 시작 — 폰마다 준비 시간이 달라도 배너는 시작 1.5초 뒤에 함께 뜬다
  testWidgets(
    'role_banner_waits_for_the_shared_moment_when_game_just_started',
    (tester) async {
      await withClock(gameClock(tester), () async {
        setFreshGame(
          team: 'ROBBER',
          policeWaitMinutes: 5,
          startedAgo: Duration.zero,
        );
        await mount(tester);
        expect(find.byType(RoleBanner), findsNothing);

        await advance(tester, const Duration(milliseconds: 1200));
        expect(find.byType(RoleBanner), findsOneWidget);
        await tester.pump(const Duration(seconds: 40));
      });
    },
  );

  // 시작하자마자 규칙이 궁금해 ⓘ를 누른 도둑
  testWidgets('role_banner_stays_visible_when_info_is_tapped_while_waiting', (
    tester,
  ) async {
    await withClock(gameClock(tester), () async {
      setFreshGame(
        team: 'ROBBER',
        policeWaitMinutes: 5,
        startedAgo: Duration.zero,
      );
      await mount(tester);
      final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));

      await tester.tap(find.byTooltip(l10n.titleGameRules));
      await advance(tester, const Duration(milliseconds: 1500));

      expect(find.byType(ChaseScene), findsNothing);
      expect(find.byType(RoleBanner), findsOneWidget);
      await tester.pump(const Duration(seconds: 40));
    });
  });

  // 일반 게임도 시작 10초 "잠시 후 게임이 시작돼요"·30초 "게임 시작!"을 공지 배너로 띄운다
  // (DEC-0096을 대체 — 대기 장면에서는 카드 줄 공지 칸에 보인다)
  testWidgets('normal_game_shows_start_ready_and_go_notices_when_game_starts', (
    tester,
  ) async {
    await withClock(gameClock(tester), () async {
      setFreshGame(team: 'POLICE', policeWaitMinutes: 5);
      session.participants = const InGameParticipantsResponse(
        police: [
          InGameParticipant(
            participantId: 5,
            nickname: '경찰',
            status: 'POLICE_WAITING',
          ),
        ],
        robbers: [],
      );
      await mount(tester, team: 'POLICE');
      final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));
      // 대기 장면이 떠 있어 공지는 게임 안내 카드에 보인다
      Finder notice(String text) => find.descendant(
        of: find.byType(ChaseScene),
        matching: find.text(text),
      );

      await advance(tester, const Duration(seconds: 11));
      expect(notice(l10n.gameEventStartReady), findsOneWidget);
      await advance(tester, const Duration(seconds: 20));
      expect(notice(l10n.gameEventStartGo), findsOneWidget);
      await tester.pump(const Duration(seconds: 40));
    });
  });

  // 출동 5초 전 대기 화면 위로 카운팅이 뜨고 5부터 센다
  testWidgets(
    'police_sees_screen_close_in_then_five_over_wait_screen_when_dispatch_nears',
    (tester) async {
      await withClock(gameClock(tester), () async {
        setFreshGame(
          team: 'POLICE',
          policeWaitMinutes: 1,
          startedAgo: Duration.zero,
        );
        session.participants = const InGameParticipantsResponse(
          police: [
            InGameParticipant(
              participantId: 5,
              nickname: '경찰',
              status: 'POLICE_WAITING',
            ),
          ],
          robbers: [],
        );
        await mount(tester, team: 'POLICE');
        await advance(tester, const Duration(seconds: 5));
        await tester.pump(const Duration(seconds: 48));
        expect(find.byType(DispatchCountdown), findsNothing); // 아직 7초 남음

        for (
          var i = 0;
          i < 30 && find.byType(DispatchCountdown).evaluate().isEmpty;
          i++
        ) {
          await tester.pump(const Duration(milliseconds: 100));
        }
        await tester.pump(const Duration(milliseconds: 100));
        expect(find.byType(DispatchCountdown), findsOneWidget); // 6초 전부터 덮는다
        expect(find.text('5'), findsNothing); // 덮는 동안은 숫자 없음
        await advance(tester, const Duration(seconds: 1));
        expect(find.text('5'), findsOneWidget);
        expect(find.byType(ChaseScene), findsOneWidget); // 대기 화면은 아래 그대로
        await advance(tester, const Duration(seconds: 8));
        // 시작 시스템 메시지(10초 간격)·공지 배너 타이머를 끝내 종료 시 남는 타이머를 없앤다.
        await tester.pump(const Duration(seconds: 40));
      });
    },
  );

  // 출동 시각에 카운팅 아래 대기 화면이 닫히고, "출동!"·원형 열기가 끝나면 카운팅도 닫혀 지도가 남는다
  testWidgets(
    'police_wait_closes_under_countdown_and_map_remains_when_dispatch_ends',
    (tester) async {
      await withClock(gameClock(tester), () async {
        setFreshGame(team: 'POLICE', policeWaitMinutes: 1);
        session.participants = const InGameParticipantsResponse(
          police: [
            InGameParticipant(
              participantId: 5,
              nickname: '경찰',
              status: 'POLICE_WAITING',
            ),
          ],
          robbers: [],
        );
        await mount(tester, team: 'POLICE');
        await advance(tester, const Duration(seconds: 5));
        await tester.pump(const Duration(seconds: 50));
        for (var i = 0; i < 100 && find.text('출동!').evaluate().isEmpty; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
        await tester.pump(const Duration(milliseconds: 100));
        expect(find.text('출동!'), findsOneWidget);
        expect(find.byType(ChaseScene), findsNothing);
        await advance(tester, const Duration(milliseconds: 2400));
        expect(find.byType(DispatchCountdown), findsNothing);
        expect(tester.takeException(), isNull);
        // 시작 시스템 메시지(10초 간격)·공지 배너 타이머를 끝내 종료 시 남는 타이머를 없앤다.
        await tester.pump(const Duration(seconds: 40));
      });
    },
  );

  testWidgets(
    'police_wait_screen_then_dispatch_countdown_replace_popup_when_normal_game_starts',
    (tester) async {
      // 출동 2초 여유 판정이 펌프로 흐르는 시계를 보도록 한다
      await withClock(gameClock(tester), () async {
        setFreshGame(team: 'POLICE', policeWaitMinutes: 1);
        session.participants = const InGameParticipantsResponse(
          police: [
            InGameParticipant(
              participantId: 5,
              nickname: '경찰',
              status: 'POLICE_WAITING',
            ),
          ],
          robbers: [],
        );
        await mount(tester, team: 'POLICE');
        expect(find.byType(RoleBanner), findsOneWidget);
        await advance(tester, const Duration(seconds: 5));
        expect(find.byType(RoleBanner), findsNothing);
        expect(find.byType(ChaseScene), findsOneWidget);
        // 대기 중엔 지금 대기 팝업처럼 나갈 수 없다 — 뒤로가기를 눌러도 나가기 확인창이 뜨지 않는다
        final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));
        await tester.binding.handlePopRoute();
        await tester.pump();
        expect(find.text(l10n.gameLeaveConfirmTitle), findsNothing);
        expect(find.byType(ChaseScene), findsOneWidget);

        // 출동 시각(시작 후 60초)을 지나도록 — 시작은 [roleBannerLead]만큼 앞서 있다
        await tester.pump(const Duration(seconds: 55) - roleBannerLead);
        await advance(tester, const Duration(seconds: 1));
        expect(find.byType(ChaseScene), findsNothing);
        expect(find.byType(DispatchCountdown), findsOneWidget);
        await advance(tester, const Duration(seconds: 4));
        expect(find.byType(DispatchCountdown), findsNothing);
        expect(tester.takeException(), isNull);
        // 시작 시스템 메시지(10초 간격)·공지 배너 타이머를 끝내 종료 시 남는 타이머를 없앤다.
        await tester.pump(const Duration(seconds: 40));
      });
    },
  );

  testWidgets(
    'police_cannot_leave_while_role_banner_shows_before_wait_screen',
    (tester) async {
      setFreshGame(team: 'POLICE', policeWaitMinutes: 1);
      await mount(tester, team: 'POLICE', size: const Size(393, 852));
      expect(find.byType(RoleBanner), findsOneWidget);
      // 대기 화면이 뜨기 전 역할 배너(3.37초)도 출동 전이다 — 나가기 버튼도, 뒤로가기 확인창도 없다
      final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));
      expect(find.byTooltip(l10n.buttonLeave), findsNothing);
      await tester.binding.handlePopRoute();
      await tester.pump();
      expect(find.text(l10n.gameLeaveConfirmTitle), findsNothing);
      expect(tester.takeException(), isNull);
      // 시작 시스템 메시지(10초 간격)·공지 배너 타이머를 끝내 종료 시 남는 타이머를 없앤다.
      await tester.pump(const Duration(seconds: 40));
    },
  );

  // 이벤트 게임 경찰도 일반 게임과 같은 시작 연출을 본다 — 역할 배너 → 대기 장면 → 출동 카운팅 (#713)
  testWidgets(
    'event_game_police_sees_role_banner_wait_scene_and_dispatch_countdown',
    (tester) async {
      await withClock(gameClock(tester), () async {
        setFreshGame(team: 'POLICE', policeWaitMinutes: 1, isEventGame: true);
        session.participants = const InGameParticipantsResponse(
          police: [
            InGameParticipant(
              participantId: 5,
              nickname: '경찰',
              status: 'POLICE_WAITING',
            ),
          ],
          robbers: [],
        );
        await mount(tester, team: 'POLICE');
        expect(find.byType(RoleBanner), findsOneWidget);
        await advance(tester, const Duration(seconds: 5));
        expect(find.byType(RoleBanner), findsNothing);
        expect(find.byType(ChaseScene), findsOneWidget);

        // 출동 시각(시작 후 60초)을 지나도록 — 시작은 [roleBannerLead]만큼 앞서 있다
        await tester.pump(const Duration(seconds: 55) - roleBannerLead);
        await advance(tester, const Duration(seconds: 1));
        expect(find.byType(ChaseScene), findsNothing);
        expect(find.byType(DispatchCountdown), findsOneWidget);
        await advance(tester, const Duration(seconds: 4));
        expect(find.byType(DispatchCountdown), findsNothing);
        expect(tester.takeException(), isNull);
        // 시작 시스템 메시지(10초 간격)·공지 배너 타이머를 끝내 종료 시 남는 타이머를 없앤다.
        await tester.pump(const Duration(seconds: 40));
      });
    },
  );

  testWidgets('robber_explainer_hides_police_countdown_until_robber_taps_it', (
    tester,
  ) async {
    setFreshGame(team: 'ROBBER', policeWaitMinutes: 5);
    await mount(tester, size: const Size(393, 852));
    await advance(tester, const Duration(seconds: 5));
    expect(find.byType(ChaseScene), findsOneWidget);
    expect(find.byType(PoliceStartCountdown), findsNothing);

    // 카드 바깥 빈 곳(경찰 출동까지 숫자 옆)을 누른다 — 카드는 긴 문구를 펼치는 자리다
    await tester.tapAt(const Offset(30, 260));
    await tester.pump();
    expect(find.byType(ChaseScene), findsNothing);
    expect(find.byType(PoliceStartCountdown), findsOneWidget);
    expect(tester.takeException(), isNull);
    // 시작 시스템 메시지(10초 간격)·공지 배너 타이머를 끝내 종료 시 남는 타이머를 없앤다.
    // 설명 화면을 닫으면 ⓘ 안내가 마지막 시작 공지(30초) 배너 뒤인 38.8초에 떠 8.8초 남는다.
    await tester.pump(const Duration(seconds: 50));
  });

  testWidgets('police_participant_list_shows_over_wait_screen_when_opened', (
    tester,
  ) async {
    setFreshGame(team: 'POLICE', policeWaitMinutes: 5);
    await mount(tester, team: 'POLICE', size: const Size(393, 852));
    await advance(tester, const Duration(seconds: 5));
    expect(find.byType(ChaseScene), findsOneWidget);

    // 장면 위에서도 지도와 같은 플로팅 메뉴로 연다
    final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));
    await openFloatingMenu(tester);
    // 지도가 안 보여 좌표 항목은 없다
    expect(find.text(l10n.gameMenuGrid), findsNothing);
    await tester.tap(find.text(l10n.gameMenuParticipants));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(ChaseScene), findsNothing); // Offstage — 목록을 덮지 않는다
    expect(find.byType(ChaseScene, skipOffstage: false), findsOneWidget);
    // 목록 위 앱바에도 나가기 버튼이 없다 — 대기 중엔 나갈 수 없다
    expect(find.byTooltip(l10n.buttonLeave), findsNothing);
    expect(tester.takeException(), isNull);
    // 시작 시스템 메시지(10초 간격)·공지 배너 타이머를 끝내 종료 시 남는 타이머를 없앤다.
    await tester.pump(const Duration(seconds: 40));
  });

  testWidgets('police_wait_screen_steps_aside_for_chat_until_chat_closes', (
    tester,
  ) async {
    setFreshGame(team: 'POLICE', policeWaitMinutes: 5);
    await mount(tester, team: 'POLICE', size: const Size(393, 852));
    await advance(tester, const Duration(seconds: 5));
    final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));

    // 기다리는 동안 장면 메뉴에서 채팅을 연다(DEC-0133) — 채팅을 닫는 앱바 뒤로 버튼이 장면에 가리면 안 된다
    await tester.tap(find.byType(GameFabMenu));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.tap(find.text(l10n.gameChatTitle));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.byType(ChaseScene), findsNothing);

    await tester.tap(find.byTooltip(l10n.gameChatBackToMap));
    await tester.pump();
    expect(find.byType(ChaseScene), findsOneWidget);
    expect(tester.takeException(), isNull);
    // 시작 시스템 메시지(10초 간격)·공지 배너 타이머를 끝내 종료 시 남는 타이머를 없앤다.
    await tester.pump(const Duration(seconds: 40));
  });

  testWidgets(
    'police_wait_closes_without_countdown_when_app_returns_after_release',
    (tester) async {
      // iOS는 백그라운드 앱을 멈춘다 — 그동안 시계만 흐르고 Dart 타이머는 돌지 않는다
      var suspended = Duration.zero;
      final running = gameClock(tester);
      await withClock(Clock(() => running.now().add(suspended)), () async {
        setFreshGame(team: 'POLICE', policeWaitMinutes: 1);
        await mount(tester, team: 'POLICE', size: const Size(393, 852));
        await advance(tester, const Duration(seconds: 5));
        expect(find.byType(ChaseScene), findsOneWidget);

        for (final state in [
          AppLifecycleState.inactive,
          AppLifecycleState.hidden,
          AppLifecycleState.paused,
        ]) {
          tester.binding.handleAppLifecycleStateChanged(state);
        }
        suspended = const Duration(minutes: 2); // 출동 시각을 지난 뒤에 돌아온다
        for (final state in [
          AppLifecycleState.hidden,
          AppLifecycleState.inactive,
          AppLifecycleState.resumed,
        ]) {
          tester.binding.handleAppLifecycleStateChanged(state);
        }
        await tester.pump();
        expect(find.byType(ChaseScene), findsNothing);
        expect(find.byType(DispatchCountdown), findsNothing);
        expect(tester.takeException(), isNull);
        // 시작 시스템 메시지(10초 간격)·공지 배너 타이머를 끝내 종료 시 남는 타이머를 없앤다.
        await tester.pump(const Duration(seconds: 40));
      });
    },
  );

  /// [d] 동안 100ms씩 흘리며 공지 배너에 [text]가 한 번이라도 떴는지.
  Future<bool> bannerShows(WidgetTester tester, String text, Duration d) async {
    var shown = false;
    for (var i = 0; i < d.inMilliseconds ~/ 100; i++) {
      await tester.pump(const Duration(milliseconds: 100));
      shown = shown || find.text(text).evaluate().isNotEmpty;
    }
    return shown;
  }

  testWidgets(
    'rules_hint_shows_and_is_remembered_when_first_game_on_this_phone',
    (tester) async {
      // 대기 없는 방 — 역할 배너가 끝나면 안내할 때가 된다
      setFreshGame(team: 'ROBBER', policeWaitMinutes: 0);
      await mount(tester, size: const Size(393, 852));
      final hint = AppLocalizations.of(tester.element(find.byType(GamePage)))
          .startRulesHint;
      expect(
        await bannerShows(tester, hint, const Duration(seconds: 50)),
        isTrue,
      );
      expect(await GameRulesHintPrefs.seen(), isTrue);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'rules_hint_stays_hidden_when_this_phone_saw_it_in_an_earlier_game',
    (tester) async {
      await GameRulesHintPrefs.markSeen(); // 지난 게임에서 이미 봤다
      setFreshGame(team: 'ROBBER', policeWaitMinutes: 0);
      await mount(tester, size: const Size(393, 852));
      final hint = AppLocalizations.of(tester.element(find.byType(GamePage)))
          .startRulesHint;
      expect(
        await bannerShows(tester, hint, const Duration(seconds: 40)),
        isFalse,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'rules_hint_waits_for_start_notices_when_robber_explainer_closes_first',
    (tester) async {
      setFreshGame(team: 'ROBBER', policeWaitMinutes: 5);
      await mount(tester, size: const Size(393, 852));
      final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));
      // 설명 화면은 저절로 닫히지 않는다 — 도둑이 5초쯤 눌러 닫는다. 20초엔 신고 안내가 공지 배너에 뜬다
      await advance(tester, const Duration(seconds: 5));
      await tester.tapAt(const Offset(30, 260));
      await advance(tester, const Duration(seconds: 16));
      expect(find.text(l10n.gameEventStartReportTip), findsWidgets);
      expect(find.text(l10n.startRulesHint), findsNothing);
      // 30초엔 "게임 시작!" 공지가 이어진다(DEC-0138) — 그 배너도 덮지 않고 기다린다
      await advance(tester, const Duration(seconds: 10));
      expect(find.text(l10n.gameEventStartGo), findsWidgets);
      expect(find.text(l10n.startRulesHint), findsNothing);
      // 마지막 시작 공지가 내려간 뒤(30초 + 8.8초) 뜬다
      await advance(tester, const Duration(seconds: 9));
      expect(find.text(l10n.startRulesHint), findsOneWidget);
      expect(await GameRulesHintPrefs.seen(), isTrue);
      expect(tester.takeException(), isNull);
      await tester.pump(const Duration(seconds: 10));
    },
  );

  testWidgets(
    'rules_hint_stays_unseen_when_game_screen_closes_before_it_appears',
    (tester) async {
      setFreshGame(team: 'ROBBER', policeWaitMinutes: 5);
      await mount(tester, size: const Size(393, 852));
      // 도둑이 설명 화면을 닫고 안내가 시작 공지 배너를 기다리는 동안 게임 화면이 닫힌다
      await advance(tester, const Duration(seconds: 5));
      await tester.tapAt(const Offset(30, 260));
      await advance(tester, const Duration(seconds: 20));
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
      // 못 본 안내는 다음 게임에서 다시 뜰 수 있어야 한다
      expect(await GameRulesHintPrefs.seen(), isFalse);
    },
  );

  // 시작 직후 경찰이 모두 나가 바로 끝난 게임 — 안내가 결과 화면 밑에서 뜨고 본 것으로 저장되면 안 된다
  testWidgets('rules_hint_stays_unseen_when_game_ends_before_it_appears', (
    tester,
  ) async {
    setFreshGame(team: 'ROBBER', policeWaitMinutes: 5);
    await mount(tester, size: const Size(393, 852));
    final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));
    // 도둑이 설명 화면을 닫고 안내가 시작 공지 배너(38.8초까지)를 기다리는 중
    await advance(tester, const Duration(seconds: 5));
    await tester.tapAt(const Offset(30, 260));
    await advance(tester, const Duration(seconds: 20));
    socket.events.add(
      const GameEventModel(
        type: GameEventType.gameOver,
        data: {'winnerTeam': 'ROBBER', 'reason': 'ALL_POLICE_LEFT'},
      ),
    );
    await advance(tester, const Duration(seconds: 6));
    expect(find.text(l10n.startRulesHint), findsNothing);
    expect(await GameRulesHintPrefs.seen(), isFalse);
    await tester.pump(const Duration(seconds: 10));
  });

  // 출동이면 경찰·도둑 상관없이 인게임(지도)으로 간다 — ⓘ 규칙 다시 보기를 열어 둬도 카운팅이 닫는다
  testWidgets(
    'rules_replay_closes_and_map_remains_when_countdown_runs_while_it_is_open',
    (tester) async {
      await withClock(gameClock(tester), () async {
        // ⓘ 위치 안내는 지난 게임에서 이미 봤다 — 안내가 ⓘ를 가리면 누를 수 없다
        await GameRulesHintPrefs.markSeen();
        setFreshGame(team: 'ROBBER', policeWaitMinutes: 1);
        await mount(tester, size: const Size(393, 852));
        await advance(tester, const Duration(seconds: 5));
        await tester.tapAt(const Offset(30, 260)); // 도둑이 설명 화면을 닫는다
        await tester.pump(const Duration(seconds: 40)); // 지도
        final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));
        await tester.tap(find.byTooltip(l10n.titleGameRules));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.byType(ChaseScene), findsOneWidget); // ⓘ 화면

        for (
          var i = 0;
          i < 150 && find.byType(DispatchCountdown).evaluate().isEmpty;
          i++
        ) {
          await tester.pump(const Duration(milliseconds: 100));
        }
        await advance(tester, const Duration(milliseconds: 500)); // 닫힘 애니메이션
        expect(find.byType(DispatchCountdown), findsOneWidget);
        expect(find.byType(ChaseScene), findsNothing); // 카운팅이 ⓘ를 닫았다
        await advance(tester, const Duration(seconds: 9));
        expect(find.byType(DispatchCountdown), findsNothing);
        expect(find.byType(ChaseScene), findsNothing); // 끝나면 지도
        await tester.pump(const Duration(seconds: 40));
      });
    },
  );

  // 도둑이 설명 화면을 열어 둔 채 출동하면 카운팅이 끝난 뒤 지도다(설명 화면이 다시 뜨지 않는다)
  testWidgets('robber_explainer_ends_in_map_when_countdown_finishes', (
    tester,
  ) async {
    await withClock(gameClock(tester), () async {
      setFreshGame(team: 'ROBBER', policeWaitMinutes: 1);
      await mount(tester, size: const Size(393, 852));
      await advance(tester, const Duration(seconds: 5));
      expect(find.byType(ChaseScene), findsOneWidget); // 설명 화면을 열어 둔다
      await tester.pump(const Duration(seconds: 50));
      await advance(tester, const Duration(seconds: 10)); // 출동 + "출동!" + 원형 열기
      expect(find.byType(DispatchCountdown), findsNothing);
      expect(find.byType(ChaseScene), findsNothing);
      await tester.pump(const Duration(seconds: 40));
    });
  });

  // 이벤트 게임에서도 ⓘ는 시작 때 본 장면을 다시 띄운다 (#713)
  testWidgets('info_button_opens_rules_scene_when_event_game', (tester) async {
    setFreshGame(team: 'POLICE', policeWaitMinutes: 0, isEventGame: true);
    await mount(tester, team: 'POLICE', size: const Size(393, 852));
    await advance(tester, const Duration(seconds: 5)); // 역할 배너가 지나간 뒤
    final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));
    await tester.tap(find.byTooltip(l10n.titleGameRules));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    final scene = tester.widget<ChaseScene>(find.byType(ChaseScene));
    expect(scene.mode, ChaseSceneMode.rulesReplay);

    await tester.tapAt(const Offset(150, 700)); // 카드 아래 빈 배경
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(ChaseScene), findsNothing);
    expect(tester.takeException(), isNull);
    // 시작 시스템 메시지·공지 배너·ⓘ 안내 배너 타이머를 끝내 종료 시 남는 타이머를 없앤다.
    await advance(tester, const Duration(seconds: 60));
  });

  testWidgets('info_button_opens_rules_scene_when_normal_game', (tester) async {
    // 기본 하네스: 1분 전에 시작한 도둑, 대기 없음 → 시작 장면 없이 지도
    await mount(tester, size: const Size(393, 852));
    final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));
    await tester.tap(find.byTooltip(l10n.titleGameRules));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    final scene = tester.widget<ChaseScene>(find.byType(ChaseScene));
    expect(scene.mode, ChaseSceneMode.rulesReplay);

    await tester.tapAt(const Offset(150, 700)); // 카드 아래 빈 배경 — 카드는 누르면 펼쳐진다
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(ChaseScene), findsNothing);
    expect(tester.takeException(), isNull);
  });

  final chatButtonFinder = find.byWidgetPredicate(
    (w) => w is SvgIconButton && w.assetPath == AppIcons.comment,
  );

  // 방장이 방을 만들 때 무전을 켰다 — 대기방을 거쳐 들어온 경찰
  testWidgets(
    'police_sees_radio_button_when_host_turned_radio_on_at_creation',
    (tester) async {
      await mount(tester, team: 'POLICE');

      expect(find.byType(RadioPttButton), findsOneWidget);
      expect(chatButtonFinder, findsNothing);
    },
  );

  // 방장이 무전을 켜지 않은 방 — 경찰도 도둑처럼 채팅 버튼을 본다
  testWidgets(
    'police_sees_chat_button_instead_of_radio_when_host_left_radio_off',
    (tester) async {
      container
          .read(gameParticipantProvider.notifier)
          .initFromLobby(participantId: 5, radioEnabled: false);
      await mount(tester, team: 'POLICE');

      expect(find.byType(RadioPttButton), findsNothing);
      expect(chatButtonFinder, findsOneWidget);
    },
  );

  // 방장이 무전을 켠 방이어도 도둑에게는 무전 버튼이 없다
  testWidgets('robber_sees_chat_button_when_host_turned_radio_on', (
    tester,
  ) async {
    await mount(tester);

    expect(find.byType(RadioPttButton), findsNothing);
    expect(chatButtonFinder, findsOneWidget);
  });

  // 무전 켠 게임 도중 경찰이 앱을 껐다 켰다 — 참가자 상태가 비어 서버 조회로 복원한다
  testWidgets('police_keeps_radio_button_when_app_restarts_mid_game', (
    tester,
  ) async {
    setFreshGame(team: 'POLICE', policeWaitMinutes: 0, radioEnabled: true);
    await mount(tester, team: 'POLICE');
    await advance(tester, const Duration(seconds: 5)); // 역할 배너가 지나간 뒤

    expect(find.byType(RadioPttButton), findsOneWidget);
    // 시작 시스템 메시지·공지 배너 타이머를 끝내 종료 시 남는 타이머를 없앤다.
    await advance(tester, const Duration(seconds: 60));
  });

  // 무전 설정이 없는 구버전 서버(응답에 키 없음)로 재접속한 경찰 — 버튼이 없어야 한다
  testWidgets('police_has_no_radio_button_when_restarting_against_old_server', (
    tester,
  ) async {
    setFreshGame(team: 'POLICE', policeWaitMinutes: 0);
    await mount(tester, team: 'POLICE');
    await advance(tester, const Duration(seconds: 5)); // 역할 배너가 지나간 뒤

    expect(find.byType(RadioPttButton), findsNothing);
    expect(chatButtonFinder, findsOneWidget);
    await advance(tester, const Duration(seconds: 60));
  });

  for (final variant in [
    (team: 'POLICE', locale: 'ko', width: 393.0, scale: 1.0),
    (team: 'ROBBER', locale: 'ko', width: 393.0, scale: 1.0),
    (team: 'POLICE', locale: 'en', width: 320.0, scale: 1.5),
    (team: 'ROBBER', locale: 'ja', width: 320.0, scale: 1.5),
    (team: 'POLICE', locale: 'es', width: 320.0, scale: 1.5),
  ]) {
    testWidgets(
      'chat_preview_sits_above_chat_button_and_opens_channel_$variant',
      (tester) async {
        tester.view.padding = const FakeViewPadding(bottom: 34);
        tester.view.viewPadding = const FakeViewPadding(bottom: 34);
        addTearDown(tester.view.resetPadding);
        addTearDown(tester.view.resetViewPadding);
        await mount(
          tester,
          size: Size(variant.width, 852),
          team: variant.team,
          locale: Locale(variant.locale),
          textScale: variant.scale,
        );
        final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));
        // 무전 켜진 경찰은 채팅 버튼 자리를 무전 버튼이 쓴다 — 미리보기는 그 버튼 위에 뜬다 (#697)
        final chatButton = variant.team == 'POLICE'
            ? find.byType(RadioPttButton)
            : find.byWidgetPredicate(
                (w) => w is SvgIconButton && w.assetPath == AppIcons.comment,
              );
        final message = ChatMessageDto(
          id: 'preview-1',
          gameId: 1,
          sender: const ChatSenderDto(
            participantId: 11,
            nickname: '아주 긴 닉네임의 참가자',
            team: 'POLICE',
          ),
          message: '정문 앞에서 만나서 같이 이동해요. 긴 메시지도 한 줄로 보여요.',
          timestamp: DateTime.now().toUtc().toIso8601String(),
          scope: 'ALL',
        );
        chat.messages.add(message);
        await tester.pump();
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 350));
        await tester.pump(const Duration(milliseconds: 350));
        final preview = find.byType(ChatPreviewCard);
        expect(
          tester
              .widget<FadeTransition>(
                find.descendant(
                  of: preview,
                  matching: find.byType(FadeTransition),
                ),
              )
              .opacity
              .value,
          1,
        );
        // 말풍선 본체가 채팅 버튼 바로 위에 뜨고 가운데 플로팅 버튼을 가리지 않는다.
        final bubble = find.byKey(ChatPreviewCard.bubbleKey);
        final cardRect = tester.getRect(bubble);
        final buttonRect = tester.getRect(chatButton);
        expect(cardRect.bottom, lessThan(buttonRect.top));
        expect(buttonRect.top - cardRect.bottom, lessThanOrEqualTo(8.5));
        expect(cardRect.right, closeTo(buttonRect.right, 0.5));
        expect(cardRect.left, greaterThanOrEqualTo(0));
        expect(
          cardRect.overlaps(tester.getRect(find.byType(GameFabMenu))),
          isFalse,
        );
        expect(cardRect.height, greaterThanOrEqualTo(44));
        expect(
          find.descendant(of: preview, matching: find.text(message.message)),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: preview,
            matching: find.text(message.sender.nickname),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(of: preview, matching: find.text('+1')),
          findsNothing,
        );
        expect(container.read(chatProvider).unreadAllCount, 1);
        expect(tester.takeException(), isNull);

        await tester.pump(const Duration(seconds: 3));
        await tester.pump(const Duration(milliseconds: 250));
        await tester.pump();
        expect(preview, findsNothing);
        expect(container.read(chatProvider).unreadAllCount, 1);

        chat.messages.add(message.copyWith(id: 'preview-2'));
        await tester.pump();
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 350));
        await tester.tap(preview);
        await tester.pump();
        expect(
          find.byWidgetPredicate(
            (w) =>
                w is Semantics &&
                w.properties.label == l10n.chatScopeAllTitle &&
                w.properties.selected == true,
          ),
          findsOneWidget,
        );
        expect(find.byType(CommunityMessageInput), findsOneWidget);
        expect(container.read(chatProvider).unreadAllCount, 0);
        expect(preview, findsNothing);
        await tester.tap(find.byTooltip(l10n.gameChatBackToMap));
        await tester.pump();

        chat.messages.add(message.copyWith(id: 'preview-3', scope: 'TEAM'));
        await tester.pump();
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 350));
        await tester.tap(preview);
        await tester.pump();
        expect(container.read(chatProvider).unreadTeamCount, 0);
        expect(
          find.byWidgetPredicate(
            (w) =>
                w is Semantics &&
                w.properties.label == l10n.chatScopeTeamTitle &&
                w.properties.selected == true,
          ),
          findsOneWidget,
        );
        await tester.tap(find.byTooltip(l10n.communityMenuNotificationOff));
        await tester.pump();
        await tester.tap(find.byTooltip(l10n.gameChatBackToMap));
        await tester.pump();
        chat.messages.add(message.copyWith(id: 'preview-muted'));
        await tester.pump();
        expect(preview, findsNothing);
        expect(container.read(chatProvider).unreadAllCount, 1);
        expect(tester.takeException(), isNull);
      },
    );
  }

  // 참가자 목록 앱바 왼쪽은 나가기가 아니라 뒤로가기 — 잘못 눌러 게임을 나가지 않게
  testWidgets('participant_list_back_button_returns_to_map_when_tapped', (
    tester,
  ) async {
    final start = DateTime.now().subtract(const Duration(seconds: 64));
    container.read(gameParticipantProvider.notifier)
      ..setGameStartTime(start.toUtc().toIso8601String())
      ..updateSettings(policeWaitMinutes: 1, locationRevealIntervalMinutes: 3);
    await mount(tester, size: const Size(393, 852));
    final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));

    await tapFloatingMenuItem(tester, l10n.gameMenuParticipants);
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(ParticipantOverlay), findsOneWidget);
    expect(find.byTooltip(l10n.buttonLeave), findsNothing);

    await tester.tap(
      find.descendant(
        of: find.byType(AppTopBar),
        matching: find.byType(PreviousButton),
      ),
    );
    await tester.pump();
    expect(find.byType(ParticipantOverlay), findsNothing);
    expect(find.byTooltip(l10n.buttonLeave), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('chat_app_bar_restores_game_controls_when_returning_to_map', (
    tester,
  ) async {
    var now = DateTime.now();
    final start = now.subtract(const Duration(seconds: 64, milliseconds: 500));
    container.read(gameParticipantProvider.notifier)
      ..setGameStartTime(start.toUtc().toIso8601String())
      ..updateSettings(policeWaitMinutes: 1, locationRevealIntervalMinutes: 3);
    await withClock(Clock(() => now), () async {
      await mount(tester, size: const Size(393, 852));
      final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));
      void expectCountdowns(String game, String reveal) {
        expect(find.text(game), findsOneWidget);
        expect(
          find.text(l10n.gameLocationRevealCountdown(reveal)),
          findsOneWidget,
        );
      }

      expectCountdowns('28:55', '02:55');
      final chatButton = find.byWidgetPredicate(
        (w) => w is SvgIconButton && w.assetPath == AppIcons.comment,
      );
      expect(find.byTooltip(l10n.buttonLeave), findsOneWidget);
      expect(find.byTooltip(l10n.titleGameRules), findsOneWidget);

      now = now.add(const Duration(seconds: 1));
      await tester.tap(chatButton);
      container
          .read(chatProvider.notifier)
          .enableDummyMode(participantId: 5, team: 'ROBBER');
      await tester.pump();
      expect(find.byTooltip(l10n.buttonLeave), findsNothing);
      expect(find.byTooltip(l10n.titleGameRules), findsNothing);
      expect(find.text(l10n.gameChatTitle), findsNothing);
      expect(
        find.descendant(
          of: find.byType(AppTopBar),
          matching: find.byType(PreviousButton),
        ),
        findsOneWidget,
      );
      for (final label in [
        l10n.gameChatBackToMap,
        l10n.communityMenuNotificationOff,
      ]) {
        expect(
          find.descendant(
            of: find.byType(AppTopBar),
            matching: find.byTooltip(label),
          ),
          findsOneWidget,
        );
      }
      expectCountdowns('28:54', '02:54');

      await tester.tap(find.byTooltip(l10n.communityMenuNotificationOff));
      await tester.pump();
      expect(container.read(chatNotificationEnabledProvider), isFalse);
      expect(container.read(chatProvider).lastPreviewMessage, isNull);
      expect(find.byTooltip(l10n.communityMenuNotificationOn), findsOneWidget);

      await tester.enterText(find.byType(TextField), '작성 중인 초안');
      final inputFocus = tester
          .widget<TextField>(find.byType(TextField))
          .focusNode!;
      expect(inputFocus.hasFocus, isTrue);
      now = now.add(const Duration(seconds: 1));
      await tester.tap(find.byTooltip(l10n.gameChatBackToMap));
      await tester.pump();
      expect(inputFocus.hasFocus, isFalse);
      expect(find.byType(CommunityMessageInput), findsNothing);
      expect(find.byTooltip(l10n.buttonLeave), findsOneWidget);
      expect(find.byTooltip(l10n.titleGameRules), findsOneWidget);
      expectCountdowns('28:53', '02:53');

      await tester.tap(chatButton);
      await tester.pump();
      expect(find.text('작성 중인 초안'), findsOneWidget);
      expect(find.byTooltip(l10n.communityMenuNotificationOn), findsOneWidget);
      await tester.tap(find.byTooltip(l10n.communityMenuNotificationOn));
      await tester.pump();
      expect(container.read(chatNotificationEnabledProvider), isTrue);
      expect(find.byTooltip(l10n.communityMenuNotificationOff), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pump();
      expect(find.byType(CommunityMessageInput), findsNothing);
      expect(find.byTooltip(l10n.buttonLeave), findsOneWidget);
      socket.events.add(
        GameEventModel(
          type: GameEventType.policeMoveStart,
          timestamp: start
              .add(const Duration(minutes: 1, milliseconds: 800))
              .toUtc()
              .toIso8601String(),
        ),
      );
      await tester.pump();
      expectCountdowns('28:53', '02:53');
      now = now.add(const Duration(milliseconds: 8800));
      await tester.pump(const Duration(milliseconds: 8800));
      expectCountdowns('28:44', '02:44');
      expect(tester.takeException(), isNull);
    });
  });

  testWidgets('chat_channels_preserve_drafts_and_send_to_the_selected_scope', (
    tester,
  ) async {
    await mount(tester);
    final chatButton = find.byWidgetPredicate(
      (w) => w is SvgIconButton && w.assetPath == AppIcons.comment,
    );
    await tester.tap(chatButton);
    container
        .read(chatProvider.notifier)
        .enableDummyMode(participantId: 5, team: 'ROBBER');
    await tester.pump();
    final l10n = AppLocalizations.of(
      tester.element(find.byType(CommunityMessageInput)),
    );
    await tester.enterText(find.byType(TextField), '팀 초안');
    expect(find.text(l10n.gameChatTeamInputHint), findsOneWidget);
    await tester.tap(find.textContaining(l10n.chatScopeAllTitle));
    await tester.pump(const Duration(milliseconds: 350));
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      isEmpty,
    );
    expect(find.text(l10n.gameChatAllInputHint), findsOneWidget);
    await tester.enterText(find.byType(TextField), '전체 초안');
    await tester.drag(find.byType(PageView), const Offset(350, 0));
    await tester.pump(const Duration(milliseconds: 350));
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      '팀 초안',
    );
    expect(
      tester.widget<TextField>(find.byType(TextField)).focusNode!.hasFocus,
      isTrue,
    );
    await tester.tap(
      find.byWidgetPredicate(
        (w) =>
            w is SvgPicture &&
            w.bytesLoader is SvgAssetLoader &&
            (w.bytesLoader as SvgAssetLoader).assetName == AppIcons.sending,
      ),
    );
    await tester.pump();
    expect(container.read(chatProvider).teamScopeMessages.last.message, '팀 초안');
    await tester.drag(find.byType(PageView), const Offset(-350, 0));
    await tester.pump(const Duration(milliseconds: 350));
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      '전체 초안',
    );
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.byTooltip(l10n.gameChatBackToMap));
    await tester.pump();
    await tester.tap(chatButton);
    await tester.pump();
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      '전체 초안',
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('chat_channels_restore_independent_scroll_positions', (
    tester,
  ) async {
    await mount(tester);
    await tester.tap(
      find.byWidgetPredicate(
        (w) => w is SvgIconButton && w.assetPath == AppIcons.comment,
      ),
    );
    final notifier = container.read(chatProvider.notifier);
    notifier.enableDummyMode(participantId: 5, team: 'ROBBER');
    for (final scope in ['TEAM', 'ALL']) {
      for (var i = 0; i < 60; i++) {
        notifier.sendMessage(
          gameId: 1,
          message: '$scope message $i',
          scope: scope,
        );
      }
    }
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    final l10n = AppLocalizations.of(
      tester.element(find.byType(CommunityMessageInput)),
    );
    double offset(int page) => tester
        .widget<ListView>(
          find.descendant(
            of: find.byKey(PageStorageKey('game-chat-1-$page')),
            matching: find.byType(ListView),
          ),
        )
        .controller!
        .offset;
    await tester.drag(find.byType(PageView), const Offset(0, 400));
    await tester.pump(const Duration(seconds: 1));
    final teamOffset = offset(1);
    expect(teamOffset, greaterThan(200));
    await tester.tap(find.textContaining(l10n.chatScopeAllTitle));
    await tester.pump(const Duration(milliseconds: 350));
    expect(offset(0), 0);
    await tester.drag(find.byType(PageView), const Offset(0, 700));
    await tester.pump(const Duration(seconds: 1));
    final allOffset = offset(0);
    expect(allOffset, greaterThan(200));
    await tester.drag(find.byType(PageView), const Offset(350, 0));
    // 스크롤 위치 복원에 따른 레이아웃과 페이지 스냅을 프레임별로 진행한다.
    for (var frame = 0; frame < 60; frame++) {
      await tester.pump(const Duration(milliseconds: 16));
    }
    expect(
      tester.widget<PageView>(find.byType(PageView)).controller!.page,
      closeTo(0, 0.001),
    );
    expect(offset(1), closeTo(teamOffset, 1));
    await tester.tap(find.textContaining(l10n.chatScopeAllTitle));
    await tester.pump(const Duration(milliseconds: 350));
    expect(offset(0), closeTo(allOffset, 1));
    expect(tester.takeException(), isNull);
  });

  for (final variant in [
    (team: 'ROBBER', locale: 'ko', width: 393.0, scale: 1.0),
    (team: 'POLICE', locale: 'ko', width: 393.0, scale: 1.0),
    (team: 'ROBBER', locale: 'en', width: 320.0, scale: 1.5),
    (team: 'POLICE', locale: 'ja', width: 320.0, scale: 1.5),
    (team: 'ROBBER', locale: 'es', width: 320.0, scale: 1.5),
  ]) {
    testWidgets('chat_stays_readable_and_sends_in_selected_scope_$variant', (
      tester,
    ) async {
      await mount(
        tester,
        size: Size(variant.width, 852),
        team: variant.team,
        locale: Locale(variant.locale),
        textScale: variant.scale,
      );
      if (variant.team == 'POLICE') {
        // 무전 켜진 경찰은 채팅이 + 메뉴 맨 끝에 있다 (#697)
        await tapFloatingMenuItem(
          tester,
          AppLocalizations.of(tester.element(find.byType(GamePage)))
              .gameChatTitle,
        );
      } else {
        await tester.tap(
          find.byWidgetPredicate(
            (w) => w is SvgIconButton && w.assetPath == AppIcons.comment,
          ),
        );
      }
      await tester.pump();
      final l10n = AppLocalizations.of(
        tester.element(find.byType(CommunityMessageInput)),
      );
      expect(find.text(l10n.gameChatTeamHint), findsOneWidget);
      await tester.tap(find.text(l10n.chatScopeAllTitle));
      await tester.pump(const Duration(milliseconds: 350));
      expect(find.text(l10n.gameChatAllHint), findsOneWidget);
      container
          .read(chatProvider.notifier)
          .enableDummyMode(participantId: 5, team: variant.team);
      await tester.pump();
      await tester.enterText(find.byType(TextField), '여기서 만나요');
      await tester.pump();
      await tester.tap(
        find.byWidgetPredicate(
          (w) =>
              w is SvgPicture &&
              w.bytesLoader is SvgAssetLoader &&
              (w.bytesLoader as SvgAssetLoader).assetName == AppIcons.sending,
        ),
      );
      await tester.pump();
      expect(
        container.read(chatProvider).allScopeMessages.last.message,
        '여기서 만나요',
      );
      expect(
        tester.widget<TextField>(find.byType(TextField)).controller!.text,
        isEmpty,
      );
      await tester.pump(const Duration(milliseconds: 350));
      tester.view.viewInsets = const FakeViewPadding(bottom: 300);
      addTearDown(tester.view.resetViewInsets);
      await tester.pump();
      expect(
        tester.getBottomLeft(find.byType(TextField)).dy,
        lessThanOrEqualTo(552),
      );
      expect(tester.takeException(), isNull);
      // 기존 더미 전송은 1초 뒤 상대 응답을 만든다.
      await tester.pump(const Duration(seconds: 1));
      await tester.tap(find.byTooltip(l10n.gameChatBackToMap));
      await tester.pump();
      expect(find.byType(CommunityMessageInput), findsNothing);
    });
  }

  for (final size in [const Size(393, 852), const Size(320, 640)]) {
    testWidgets(
      'jailed_map_stays_visible_and_buttons_open_close_info_and_chat_$size',
      (tester) async {
        await mount(tester, size: size);
        expect(find.byType(ArrestLockOverlay), findsNothing);
        final map = tester.widget<AppMap>(find.byType(AppMap));
        expect(map.style, MapStyles.dark);
        expect(map.scrollGesturesEnabled, isTrue);
        expect(map.zoomGesturesEnabled, isTrue);
        final jail = map.circles.singleWhere((c) => c.circleId.value == 'jail');
        expect(jail.fillColor, AppColors.yellowAlpha20);
        expect(jail.radius, 20);
        final chatButton = find.byWidgetPredicate(
          (w) => w is SvgIconButton && w.assetPath == AppIcons.comment,
        );
        // 내 위치, 플로팅 버튼, 채팅이 같은 높이에 한 줄로 놓인다.
        final menuCenter = tester.getCenter(find.byType(GameFabMenu));
        expect(menuCenter.dx, closeTo(size.width / 2, 0.1));
        expect(menuCenter.dy, closeTo(tester.getCenter(chatButton).dy, 0.5));
        expect(
          menuCenter.dy,
          closeTo(tester.getCenter(find.byType(MyLocationButton)).dy, 0.5),
        );
        await tapFloatingMenuItem(tester, '수감');
        expect(find.byType(ArrestLockOverlay), findsOneWidget);
        expect(find.widgetWithText(TextButton, '닫기'), findsNothing);
        expect(
          tester.getCenter(find.text('체포되었어요!')).dx,
          closeTo(size.width / 2, 0.1),
        );
        await tester.tapAt(const Offset(16, 100));
        await tester.pump();
        expect(find.byType(ArrestLockOverlay), findsNothing);

        await tester.tap(
          find.byWidgetPredicate(
            (w) => w is SvgIconButton && w.assetPath == AppIcons.comment,
          ),
        );
        await tester.pump();
        expect(find.text('팀원에게만 메시지가 보여요'), findsOneWidget);
        expect(find.byTooltip('지도 보기'), findsOneWidget);
        await tester.tap(find.byTooltip('지도 보기'));
        await tester.pump();

        container
            .read(chatProvider.notifier)
            .enableDummyMode(participantId: 5, team: 'ROBBER');
        await tester.pump();
        await tester.tap(
          find.byWidgetPredicate(
            (w) => w is SvgIconButton && w.assetPath == AppIcons.comment,
          ),
        );
        await tester.pump();
        expect(find.byType(CommunityMessageInput), findsOneWidget);
        await tester.enterText(find.byType(TextField), '작성 중인 메시지');
        await tester.tap(find.byTooltip('지도 보기'));
        await tester.pump();
        expect(find.byType(CommunityMessageInput), findsNothing);
        // 닫힌 동안 미리보기가 추가·제거되어도 작성 중 입력은 보존한다.
        container
            .read(chatProvider.notifier)
            .enableDummyMode(participantId: 5, team: 'ROBBER');
        await tester.pump();
        await tester.tap(
          find.byWidgetPredicate(
            (w) => w is SvgIconButton && w.assetPath == AppIcons.comment,
          ),
        );
        await tester.pump();
        expect(find.text('작성 중인 메시지'), findsOneWidget);
        await tester.tap(find.textContaining('전체 채팅').first);
        await tester.pump();
        expect(container.read(chatProvider).unreadAllCount, 0);
        tester.view.viewInsets = const FakeViewPadding(bottom: 260);
        addTearDown(tester.view.resetViewInsets);
        await tester.pump();
        expect(
          tester.getBottomLeft(find.byType(TextField)).dy,
          lessThanOrEqualTo(size.height - 260),
        );
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets('jailed_button_replaces_robber_qr_button_until_escape', (
    tester,
  ) async {
    await mount(tester, size: const Size(393, 852));
    final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));
    final jailButton = find.byWidgetPredicate(
      (w) => w is SvgIconButton && w.assetPath.endsWith('/jailed.svg'),
    );
    final qrButton = find.byWidgetPredicate(
      (w) => w is SvgIconButton && w.assetPath == AppIcons.qrCode,
    );
    await openFloatingMenu(tester);
    expect(find.text(l10n.statusJailed), findsOneWidget);
    expect(find.text(l10n.gameMenuMyQr), findsNothing);

    // 참가자 화면의 오른쪽 버튼 줄에서도 QR 대신 수감 버튼이 보인다.
    await tester.tap(find.text(l10n.gameMenuParticipants));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(jailButton, findsOneWidget);
    expect(qrButton, findsNothing);
    await tester.tap(
      find.descendant(
        of: find.byType(AppTopBar),
        matching: find.byType(PreviousButton),
      ),
    );
    await tester.pump();

    // 누르면 기존 수감 안내 → "탈옥하기" → 확인
    await tapFloatingMenuItem(tester, l10n.statusJailed);
    expect(find.byType(ArrestLockOverlay), findsOneWidget);
    await tester.tap(find.text(l10n.gameArrestOverlayEscapeCompleteButton));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text(l10n.buttonEscape).last);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(game.escapes, 1);

    // 풀리면 QR 항목이 돌아온다.
    await openFloatingMenu(tester);
    expect(find.text(l10n.gameMenuMyQr), findsOneWidget);
    expect(find.text(l10n.statusJailed), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('police_keeps_qr_scanner_button_when_a_robber_is_jailed', (
    tester,
  ) async {
    container.read(gameParticipantProvider.notifier)
      ..setGameInfo(gameId: 1, participantId: 5, nickname: '경찰', team: 'POLICE')
      ..initFromLobby(participantId: 5, roundTimeMinutes: 30)
      ..setGameStartTime(
        DateTime.now()
            .subtract(const Duration(minutes: 1))
            .toUtc()
            .toIso8601String(),
      );
    session.settings = GameSettingsResponse(
      roundDurationMinutes: 30,
      locationRevealIntervalMinutes: 3,
      policeWaitMinutes: 0,
      maxParticipants: 10,
      gameStartTime: DateTime.now()
          .subtract(const Duration(minutes: 1))
          .toUtc()
          .toIso8601String(),
    );
    session.participants = const InGameParticipantsResponse(
      police: [
        InGameParticipant(participantId: 5, nickname: '경찰', status: 'ALIVE'),
      ],
      robbers: [
        InGameParticipant(participantId: 7, nickname: '도둑', status: 'JAILED'),
      ],
    );
    await mount(tester, team: 'POLICE');
    await openFloatingMenu(tester);
    expect(find.text('체포'), findsOneWidget);
    expect(find.text('수감'), findsNothing);
  });

  testWidgets(
    'jailed_button_stays_after_reconnect_when_robber_was_arrested_outside_playground',
    (tester) async {
      await withClock(gameClock(tester), () async {
        session.participants = const InGameParticipantsResponse(
          police: [],
          robbers: [
            InGameParticipant(
              participantId: 5,
              nickname: '도둑',
              status: 'ALIVE',
            ),
          ],
        );
        await mount(tester);
        // 플레이그라운드(반경 500m) 밖 600m에서 체포된다.
        location.positions.add(
          Position(
            latitude: 37.5665 + 600 / 111320,
            longitude: 126.9780,
            timestamp: clock.now(),
            accuracy: 3,
            altitude: 0,
            altitudeAccuracy: 0,
            heading: 0,
            headingAccuracy: 0,
            speed: 0,
            speedAccuracy: 0,
          ),
        );
        await tester.pump();
        session.participants = const InGameParticipantsResponse(
          police: [],
          robbers: [
            InGameParticipant(
              participantId: 5,
              nickname: '도둑',
              status: 'JAILED',
            ),
          ],
        );
        socket.events.add(
          GameEventModel(
            type: GameEventType.arrest,
            data: {
              'police': {
                'participantId': 2,
                'nickname': '경찰',
                'status': 'ALIVE',
              },
              'robber': {
                'participantId': 5,
                'nickname': '도둑',
                'status': 'JAILED',
              },
              'remainingThieves': 0,
            },
          ),
        );
        await tester.pump();
        await sendPosition(tester, inside: true);

        // 수감 중 재연결 — 체포 전의 구역 이탈 상태가 경고로 되살아나면
        // 플로팅 메뉴의 수감 항목까지 사라진다.
        socket.emit(StompConnectionState.disconnected);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        socket.emit(StompConnectionState.connected);
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));

        expect(find.byType(JailBarsOverlay), findsOneWidget);
        // 재연결 안내가 아직 화면을 덮고 있어 메뉴를 열지 않고 항목만 확인한다.
        expect(
          tester
              .widget<GameFabMenu>(find.byType(GameFabMenu))
              .items
              .map((item) => item.label),
          contains('수감'),
        );
        // 체포 알림 배너 타이머를 끝내 종료 시 남는 타이머를 없앤다.
        await tester.pump(const Duration(seconds: 9));
      });
    },
  );

  testWidgets(
    'escape_confirmation_left_open_is_harmless_when_auto_escape_wins',
    (tester) async {
      await withClock(gameClock(tester), () async {
        await mount(tester);
        final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));
        await sendPosition(tester, inside: true);
        // 수동 탈옥 확인창을 열어 둔다.
        await tapFloatingMenuItem(tester, l10n.statusJailed);
        await tester.tap(find.text(l10n.gameArrestOverlayEscapeCompleteButton));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        // 그 사이 감옥 밖으로 나가 자동 탈옥이 먼저 끝난다.
        await sendPosition(tester, inside: false);
        await tester.pump(const Duration(seconds: 3));
        await sendPosition(tester, inside: false);
        await tester.pump(const Duration(milliseconds: 300));
        expect(game.escapes, 1);
        expect(find.byType(ArrestLockOverlay), findsNothing);

        // 남아 있던 확인창을 눌러도 예외 없이 무시된다.
        await tester.tap(find.text(l10n.buttonEscape).last);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        expect(tester.takeException(), isNull);
        expect(game.escapes, 1);
      });
    },
  );

  testWidgets(
    'jailed_map_keeps_robber_style_and_is_covered_by_jail_bars_below_app_bar',
    (tester) async {
      await mount(tester, size: const Size(393, 852));
      // 지도 스타일은 교체하지 않는다 — 창살 오버레이가 수감 상태를 표현한다.
      expect(tester.widget<AppMap>(find.byType(AppMap)).style, MapStyles.dark);
      expect(find.byType(JailBarsOverlay), findsOneWidget);
      final bars = find.descendant(
        of: find.byType(JailBarsOverlay),
        matching: find.byType(CustomPaint),
      );
      // 앱바(타이머) 바로 아래부터 화면 바닥까지 끊김 없이 덮는다.
      expect(
        tester.getTopLeft(bars).dy,
        closeTo(tester.getBottomLeft(find.byType(AppTopBar)).dy, 0.1),
      );
      expect(tester.getBottomLeft(bars).dy, closeTo(852, 0.1));
    },
  );

  testWidgets('jail_bars_disappear_when_robber_escapes', (tester) async {
    await mount(tester, size: const Size(393, 852));
    expect(find.byType(JailBarsOverlay), findsOneWidget);
    await container.read(gameEventProvider.notifier).escape(1, 5);
    await tester.pump();
    expect(find.byType(JailBarsOverlay), findsNothing);
  });

  testWidgets(
    'jail_highlight_pulses_and_restores_circle_and_polygon_geometry',
    (tester) async {
      await mount(tester);
      final mapState = tester.state<GoogleMapViewState>(
        find.byType(GoogleMapView),
      );
      const polygon = Polygon(
        polygonId: PolygonId('jail_border'),
        points: [
          LatLng(37.56, 126.97),
          LatLng(37.57, 126.97),
          LatLng(37.57, 126.98),
        ],
        strokeColor: AppColors.red500,
        strokeWidth: 2,
      );
      mapState.updateAreaPolygons({polygon});
      await tester.pump();
      final before = tester.widget<AppMap>(find.byType(AppMap));
      await tester.pump(const Duration(milliseconds: 1200));
      final after = tester.widget<AppMap>(find.byType(AppMap));
      expect(after.polygons.single.points, polygon.points);
      expect(
        after.polygons.single.strokeWidth,
        isNot(before.polygons.single.strokeWidth),
      );
      expect(
        after.circles.singleWhere((c) => c.circleId.value == 'jail').center,
        before.circles.singleWhere((c) => c.circleId.value == 'jail').center,
      );
      await container.read(gameEventProvider.notifier).escape(1, 5);
      await tester.pump();
      final restored = tester.widget<AppMap>(find.byType(AppMap));
      expect(restored.style, MapStyles.dark);
      expect(restored.polygons.single, polygon);
      expect(
        restored.circles
            .singleWhere((c) => c.circleId.value == 'jail')
            .strokeWidth,
        2,
      );
      expect(
        find.byWidgetPredicate(
          (w) => w is SvgIconButton && w.assetPath.endsWith('/jailed.svg'),
        ),
        findsNothing,
      );
    },
  );

  testWidgets(
    'jailed_robber_escapes_automatically_when_leaving_jail_after_entry',
    (tester) async {
      await withClock(gameClock(tester), () async {
        await mount(tester);
        await sendPosition(tester, inside: true);
        await tester.pump(const Duration(seconds: 1));
        await sendPosition(tester, inside: false);
        await tester.pump(const Duration(seconds: 3));
        // 타이머 없이 다음 위치에서 판단한다 — 새 위치가 오기 전에는 요청하지 않는다.
        expect(game.escapes, 0);

        await sendPosition(tester, inside: false);
        await tester.pump(const Duration(milliseconds: 300));
        expect(game.escapes, 1);
        expect(container.read(gameEventProvider).escapedParticipantIds, {5});
        expect(find.byType(JailBarsOverlay), findsNothing);

        // 풀린 뒤에는 밖 위치가 계속 와도 다시 요청하지 않는다.
        await tester.pump(const Duration(seconds: 6));
        await sendPosition(tester, inside: false);
        expect(game.escapes, 1);
        expect(tester.takeException(), isNull);
      });
    },
  );

  testWidgets(
    'auto_escape_keeps_entry_when_socket_reconnects_before_leaving_jail',
    (tester) async {
      await withClock(gameClock(tester), () async {
        await mount(tester);
        await sendPosition(tester, inside: true);
        socket.emit(StompConnectionState.disconnected);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        socket.emit(StompConnectionState.connected);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        await sendPosition(tester, inside: false);
        await tester.pump(const Duration(seconds: 3));
        await sendPosition(tester, inside: false);
        await tester.pump(const Duration(milliseconds: 300));
        expect(game.escapes, 1);
      });
    },
  );

  testWidgets('auto_escape_requests_when_socket_stays_disconnected', (
    tester,
  ) async {
    await withClock(gameClock(tester), () async {
      await mount(tester);
      await sendPosition(tester, inside: true);
      socket.acceptConnect = false;
      socket.emit(StompConnectionState.disconnected);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      await sendPosition(tester, inside: false);
      await tester.pump(const Duration(seconds: 3));
      await sendPosition(tester, inside: false);
      await tester.pump(const Duration(milliseconds: 300));
      expect(socket.connection, StompConnectionState.disconnected);
      expect(game.escapes, 1);
      expect(container.read(gameEventProvider).escapedParticipantIds, {5});
    });
  });

  testWidgets('auto_escape_retries_after_5s_when_escape_request_fails', (
    tester,
  ) async {
    await withClock(gameClock(tester), () async {
      game.failures = 1;
      await mount(tester);
      await sendPosition(tester, inside: true);
      await sendPosition(tester, inside: false);
      await tester.pump(const Duration(seconds: 3));
      final syncsBefore = session.requests;

      await sendPosition(tester, inside: false); // 요청 1 — 실패
      await tester.pump(const Duration(milliseconds: 300));
      expect(game.escapes, 1);
      expect(container.read(gameEventProvider).arrestedParticipantIds, {5});
      expect(session.requests, syncsBefore + 1); // 실패 뒤 상태 동기화

      await tester.pump(const Duration(seconds: 2));
      await sendPosition(tester, inside: false); // 요청 후 약 2초 — 보내지 않음
      expect(game.escapes, 1);

      await tester.pump(const Duration(seconds: 3));
      await sendPosition(tester, inside: false); // 요청 후 5초 이상 — 다시 요청
      await tester.pump(const Duration(milliseconds: 300));
      expect(game.escapes, 2);
      expect(container.read(gameEventProvider).escapedParticipantIds, {5});
    });
  });

  testWidgets(
    'auto_escape_retries_when_socket_disconnects_during_escape_request',
    (tester) async {
      await withClock(gameClock(tester), () async {
        final pendingEscape = Completer<void>();
        game.escapeGate = pendingEscape;
        await mount(tester);
        await sendPosition(tester, inside: true);
        await sendPosition(tester, inside: false);
        await tester.pump(const Duration(seconds: 3));
        await sendPosition(tester, inside: false);
        expect(game.escapes, 1);
        expect(container.read(gameEventProvider).isEscapeInFlight, isTrue);
        expect(find.byType(JailBarsOverlay), findsOneWidget);

        // 요청 중 연결 단절로 이전 성공 응답은 stale이 된다.
        socket.acceptConnect = false;
        socket.emit(StompConnectionState.disconnected);
        await tester.pump();
        pendingEscape.complete();
        await tester.pump();
        expect(container.read(gameEventProvider).arrestedParticipantIds, {5});
        expect(
          container.read(gameEventProvider).escapedParticipantIds,
          isEmpty,
        );
        expect(find.byType(JailBarsOverlay), findsOneWidget);

        // 다시 들어가지 않아도 입장 기록으로 재시도한다. 소켓은 계속 끊겨 있다.
        game.escapeGate = null;
        await tester.pump(const Duration(seconds: 4));
        await sendPosition(tester, inside: false);
        expect(game.escapes, 1);
        await tester.pump(const Duration(seconds: 1));
        await sendPosition(tester, inside: false);
        await tester.pump(const Duration(milliseconds: 300));
        expect(socket.connection, StompConnectionState.disconnected);
        expect(game.escapes, 2);
        expect(container.read(gameEventProvider).escapedParticipantIds, {5});
        expect(find.byType(JailBarsOverlay), findsNothing);
        expect(tester.takeException(), isNull);
      });
    },
  );

  testWidgets('auto_escape_requires_new_entry_when_robber_is_rearrested', (
    tester,
  ) async {
    await withClock(gameClock(tester), () async {
      await mount(tester);
      await sendPosition(tester, inside: true);
      await sendPosition(tester, inside: false);
      await tester.pump(const Duration(seconds: 3));
      await sendPosition(tester, inside: false);
      await tester.pump(const Duration(milliseconds: 300));
      expect(game.escapes, 1);

      socket.events.add(
        GameEventModel(
          type: GameEventType.arrest,
          data: {
            'police': {'participantId': 2, 'nickname': '경찰', 'status': 'ALIVE'},
            'robber': {
              'participantId': 5,
              'nickname': '도둑',
              'status': 'JAILED',
            },
            'remainingThieves': 1,
          },
        ),
      );
      await tester.pump();
      expect(container.read(gameEventProvider).arrestedParticipantIds, {5});

      // 이전 수감의 "들어감"은 이어지지 않는다 — 밖에 계속 있어도 요청하지 않는다.
      await sendPosition(tester, inside: false);
      await tester.pump(const Duration(seconds: 6));
      await sendPosition(tester, inside: false);
      await tester.pump(const Duration(milliseconds: 300));
      expect(game.escapes, 1);
      expect(find.byType(JailBarsOverlay), findsOneWidget);

      // 새 수감에서도 다시 들어갔다 나오면 두 번째 자동 탈옥이 가능해야 한다.
      await sendPosition(tester, inside: true);
      await sendPosition(tester, inside: false);
      await tester.pump(const Duration(seconds: 3));
      await sendPosition(tester, inside: false);
      await tester.pump(const Duration(milliseconds: 300));
      expect(game.escapes, 2);
      expect(container.read(gameEventProvider).escapedParticipantIds, {5});
      expect(find.byType(JailBarsOverlay), findsNothing);
      expect(tester.takeException(), isNull);
      // 체포 이벤트가 켠 알림 배너 타이머(8.8초)를 끝내 종료 시 남는 타이머를 없앤다.
      await tester.pump(const Duration(seconds: 9));
    });
  });

  testWidgets('auto_escape_requests_without_a_frame_when_app_is_paused', (
    tester,
  ) async {
    await withClock(gameClock(tester), () async {
      await mount(tester);
      await sendPosition(tester, inside: true);
      for (final state in [
        AppLifecycleState.inactive,
        AppLifecycleState.hidden,
        AppLifecycleState.paused,
      ]) {
        tester.binding.handleAppLifecycleStateChanged(state);
      }
      // pause 직전에 예약된 마지막 프레임을 소비한 뒤 실제 프레임 수를 센다.
      await tester.pump();
      var frames = 0;
      tester.binding.addPersistentFrameCallback((_) {
        frames++;
      });
      expect(tester.binding.framesEnabled, isFalse);

      location.inside = false;
      location.positions.add(location.position(false));
      await tester.idle();
      await tester.pump(const Duration(seconds: 3));
      location.positions.add(location.position(false));
      await tester.idle();
      await tester.pump(const Duration(milliseconds: 300));

      expect(frames, 0);
      expect(game.escapes, 1);
      expect(container.read(gameEventProvider).escapedParticipantIds, {5});
    });
  });

  for (final variant in [
    (team: 'POLICE', isEventGame: false),
    (team: 'ROBBER', isEventGame: true),
  ]) {
    testWidgets(
      'auto_escape_never_requests_when_player_is_not_a_jailed_robber_$variant',
      (tester) async {
        await withClock(gameClock(tester), () async {
          container.read(gameParticipantProvider.notifier)
            ..setGameInfo(
              gameId: 1,
              participantId: 5,
              nickname: '참가자',
              team: variant.team,
              isEventGame: variant.isEventGame,
            )
            ..initFromLobby(participantId: 5, roundTimeMinutes: 30)
            ..setGameStartTime(
              DateTime.now()
                  .subtract(const Duration(minutes: 1))
                  .toUtc()
                  .toIso8601String(),
            );
          session.settings = GameSettingsResponse(
            roundDurationMinutes: 30,
            locationRevealIntervalMinutes: 3,
            policeWaitMinutes: 0,
            maxParticipants: 10,
            gameStartTime: DateTime.now()
                .subtract(const Duration(minutes: 1))
                .toUtc()
                .toIso8601String(),
          );
          await mount(tester, team: variant.team);
          await sendPosition(tester, inside: true);
          await tester.pump(const Duration(seconds: 1));
          await sendPosition(tester, inside: false);
          await tester.pump(const Duration(seconds: 3));
          await sendPosition(tester, inside: false);
          await tester.pump(const Duration(milliseconds: 300));
          expect(game.escapes, 0);
        });
      },
    );
  }

  testWidgets(
    'auto_escape_never_requests_when_caught_hider_leaves_area_without_jail',
    (tester) async {
      await withClock(gameClock(tester), () async {
        // 술래잡기 방: 잡힘(JAILED) 상태지만 감옥 구역이 없다
        container.read(gameParticipantProvider.notifier)
          ..setGameInfo(
            gameId: 1,
            participantId: 5,
            nickname: '도둑',
            team: 'ROBBER',
            gameMode: GameMode.hideAndSeek,
          )
          ..initFromLobby(participantId: 5, roundTimeMinutes: 30)
          ..setGameStartTime(
            DateTime.now()
                .subtract(const Duration(minutes: 1))
                .toUtc()
                .toIso8601String(),
          );
        game.area = const GameAreaModel(
          areaType: GameAreaType.circle,
          circle: CircleAreaModel(
            playgroundCenter: LatLngModel(
              latitude: 37.5665,
              longitude: 126.9780,
            ),
            playgroundRadiusInMeters: 500,
          ),
        );
        await mount(tester);
        await sendPosition(tester, inside: true);
        await tester.pump(const Duration(seconds: 1));
        await sendPosition(tester, inside: false);
        await tester.pump(const Duration(seconds: 3));
        await sendPosition(tester, inside: false);
        await tester.pump(const Duration(milliseconds: 300));
        expect(game.escapes, 0);
      });
    },
  );

  testWidgets(
    'jailed_state_is_restored_when_paused_reconnect_retries_without_a_frame',
    (tester) async {
      await mount(tester);
      expect(session.requests, 1);
      socket.emit(StompConnectionState.disconnected);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byType(ReconnectModal), findsOneWidget);
      for (final state in [
        AppLifecycleState.inactive,
        AppLifecycleState.hidden,
        AppLifecycleState.paused,
      ]) {
        tester.binding.handleAppLifecycleStateChanged(state);
      }
      // pause 직전에 예약된 마지막 프레임을 소비한 뒤, 실제 프레임 수를 감시한다.
      await tester.pump();
      var frames = 0;
      tester.binding.addPersistentFrameCallback((_) {
        frames++;
      });
      expect(tester.binding.framesEnabled, isFalse);
      session.failures = 1;
      socket.emit(StompConnectionState.connected);
      await tester.idle();
      // 프레임 예약이 없는 paused 상태: 가상 시계/마이크로태스크만 진행한다.
      expect(tester.binding.hasScheduledFrame, isFalse);
      await tester.pump(const Duration(seconds: 2));
      expect(session.requests, 3); // 초기 1 + 재연결 실패 1 + 자동 재시도 1
      for (final inside in [true, false]) {
        location.inside = inside;
        location.positions.add(location.position(inside));
        await tester.idle();
        await tester.pump(const Duration(milliseconds: 2100));
      }
      expect(frames, 0);
      expect(game.escapes, 0);
      expect(container.read(gameEventProvider).arrestedParticipantIds, {5});
      expect(container.read(gameEventProvider).escapedParticipantIds, isEmpty);
    },
  );

  testWidgets('sync_retries_are_bounded_and_resume_recovers', (tester) async {
    session.failures = 3;
    await mount(tester);
    expect(session.requests, 1);
    await tester.pump(const Duration(seconds: 2));
    expect(session.requests, 2);
    await tester.pump(const Duration(seconds: 4));
    expect(session.requests, 3);
    await tester.pump(const Duration(seconds: 20));
    expect(session.requests, 3);
    AppLifecycleService.instance().didChangeAppLifecycleState(
      AppLifecycleState.paused,
    );
    await tester.pump();
    AppLifecycleService.instance().didChangeAppLifecycleState(
      AppLifecycleState.resumed,
    );
    await tester.pump();
    expect(session.requests, 4);
    expect(container.read(gameEventProvider).arrestedParticipantIds, {5});
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  });

  testWidgets('connection_revision_does_not_dismiss_reconnect_modal', (
    tester,
  ) async {
    await mount(tester);
    socket.emit(StompConnectionState.error);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(ReconnectModal), findsOneWidget);
    socket.emit(StompConnectionState.disconnected);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(ReconnectModal), findsOneWidget);
    container.read(gameEventProvider.notifier).disconnect();
  });

  testWidgets('pending_sync_retry_stops_on_disconnect_and_dispose', (
    tester,
  ) async {
    session.failures = 10;
    await mount(tester);
    expect(session.requests, 1);
    final notifier = container.read(gameEventProvider.notifier);
    notifier.disconnect();
    await tester.pump();
    await tester.pump(const Duration(seconds: 10));
    expect(session.requests, 1);

    socket.connection = StompConnectionState.disconnected;
    await notifier.connectAndSubscribe(1, team: 'robber');
    await tester.pump();
    expect(session.requests, 2);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
    expect(session.requests, 2);
  });

  testWidgets(
    'lock_screen_counts_robbers_from_game_sync_when_game_screen_opens',
    (tester) async {
      // 실제 게임 화면 + 실제 컨트롤러: 소켓 연결 시 동기화가 받은 명단(도둑 5번, JAILED)으로
      // 잠금 화면 현황이 채워지고, 컨트롤러는 참가자 API를 따로 부르지 않는다.
      await withClock(gameClock(tester), () async {
        await mount(tester);
        await tester.pump(const Duration(milliseconds: 300));

        final updates = [
          for (final c in backgroundCalls)
            if (c.method == 'update') c.arguments as Map<Object?, Object?>,
        ];
        expect(
          (
            updates.last['aliveRobbers'],
            updates.last['totalRobbers'],
            session.requests,
          ),
          (0, 1, 1),
        );
      });
    },
  );

  // 잔디밭·건물 사이에 숨은 곳을 실제 모습으로 보려고 위성을 켰다가 원래 지도로 돌아온다 (#813)
  testWidgets(
    'map_shows_satellite_then_returns_to_team_style_when_player_taps_satellite_twice',
    (tester) async {
      final mapbox = useFakeMapbox();
      await mount(tester);
      String style() => mapbox.single.styleUri;
      final teamStyle = style();
      expect(teamStyle, isNot(MapStyles.satellite));

      await tester.tap(find.bySemanticsLabel('위성'));
      await tester.pump();
      expect(style(), MapStyles.satellite);

      await tester.tap(find.bySemanticsLabel('위성'));
      await tester.pump();
      expect(style(), teamStyle);
    },
  );

  group('좌표 격자 (#636)', () {
    AppMap map(WidgetTester tester) =>
        tester.widget<AppMap>(find.byType(AppMap));

    Iterable<Marker> gridLabels(WidgetTester tester) =>
        map(tester).markers.where((m) => m.markerId.value.startsWith('grid_'));

    testWidgets(
      'grid_lines_appear_then_disappear_when_player_taps_grid_item_twice',
      (tester) async {
        await mount(tester);
        expect(map(tester).polylines, isEmpty); // 게임마다 꺼진 상태로 시작

        await tapFloatingMenuItem(tester, '좌표');
        expect(map(tester).polylines, isNotEmpty);

        await tapFloatingMenuItem(tester, '좌표');
        expect(map(tester).polylines, isEmpty);
      },
    );

    testWidgets(
      'grid_labels_hide_when_player_zooms_out_to_see_whole_playground',
      (tester) async {
        await mount(tester);
        await tapFloatingMenuItem(tester, '좌표');
        // 라벨 비트맵은 실제 이미지 인코딩이라 가짜 시계 밖에서 기다린다
        await tester.runAsync(() async {
          for (var i = 0; i < 500 && gridLabels(tester).isEmpty; i++) {
            await Future<void>.delayed(const Duration(milliseconds: 20));
            await tester.pump();
          }
        });
        expect(gridLabels(tester), isNotEmpty); // 시작 줌 16에서는 50m 칸 라벨이 읽힌다

        map(tester).onCameraMove!(
          const CameraPosition(target: LatLng(37.5665, 126.978), zoom: 13),
        );
        await tester.pump();
        expect(gridLabels(tester), isEmpty);
        expect(map(tester).polylines, isNotEmpty); // 선은 남는다
      },
    );
  });

  // 한 판이 끝나고 "한 번 더"를 누른다. 대기방에서 티켓 광고를 봐야 하는 사람에게
  // 전면 광고까지 이어 보여 주지 않는다 (#816)
  for (final (name, policy, adCount, shown) in [
    ('no_ad_is_shown_when_player_needs_a_ticket_ad', TicketPolicy.ad, 0, 0),
    ('ad_is_shown_when_player_has_a_ticket_left', TicketPolicy.ad, 2, 1),
    ('ad_is_shown_when_ticket_count_is_unknown', TicketPolicy.ad, null, 1),
    ('ad_is_shown_when_room_uses_no_tickets', TicketPolicy.none, 0, 1),
  ]) {
    testWidgets('rematch_$name', (tester) async {
      await ads.initialize();
      tickets.adCount = adCount;
      container.read(gameParticipantProvider.notifier).setTicketPolicy(policy);
      // 앱에서는 최상단 GameChatPushListener가 채팅을 계속 구독한다
      container.listen(chatProvider, (_, _) {});
      final router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (_, _) => const GamePage(
              sessionId: '1',
              team: 'ROBBER',
              participantId: 5,
            ),
          ),
          GoRoute(
            path: '/waiting-room/:id',
            builder: (_, _) => const Text('대기방'),
          ),
        ],
      );
      addTearDown(router.dispose);
      await withClock(gameClock(tester), () async {
        await mount(tester, router: router);
        session.activeGame = const UserGameStatusModel(isParticipating: false);
        for (final state in [
          AppLifecycleState.inactive,
          AppLifecycleState.hidden,
          AppLifecycleState.paused,
          AppLifecycleState.hidden,
          AppLifecycleState.inactive,
          AppLifecycleState.resumed,
        ]) {
          tester.binding.handleAppLifecycleStateChanged(state);
        }
        await advance(tester, const Duration(seconds: 1));
        await tester.tap(find.text('한 번 더'));
        await advance(tester, const Duration(seconds: 1));

        expect(find.text('대기방'), findsOneWidget);
        expect(interstitial.shown, shown);
        await advance(tester, const Duration(seconds: 40));
      });
    });
  }

  // 게임 시작 1분 뒤 화면에 들어온 경찰 — 무전 서버가 혼잡해 못 들어가다가, 풀리자 연결된다 (#722)
  // 경찰 무전이 아직 붙지 못하고 재시도하던 중에 GAME_OVER 이벤트를 놓쳐, 앱이 돌아왔을 때
  // 끝난 판으로 확인돼 결과 화면이 떴다. 그 뒤 도착한 혼잡 거절이 결과 화면 위에
  // 무전 안내를 띄우면 안 된다.
  testWidgets(
    'police_sees_no_radio_congestion_notice_over_result_when_game_ended_while_radio_was_retrying',
    (tester) async {
      await withClock(gameClock(tester), () async {
        await mount(tester, team: 'POLICE', size: const Size(393, 852));
        final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));
        await advance(
          tester,
          const Duration(seconds: 2),
        ); // 무전은 코드 없는 실패로 "연결 중" 재시도

        session.activeGame = const UserGameStatusModel(isParticipating: false);
        for (final state in [
          AppLifecycleState.inactive,
          AppLifecycleState.hidden,
          AppLifecycleState.paused,
          AppLifecycleState.hidden,
          AppLifecycleState.inactive,
          AppLifecycleState.resumed,
        ]) {
          tester.binding.handleAppLifecycleStateChanged(state);
        }
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 500));

        radio.rejectWith = _radioRejected(503, 'RADIO_SERVER_BUSY');
        // 다음 재시도(10초 안)가 혼잡으로 거절된다 — 3초짜리 안내가 한 번이라도 떴는지 본다
        var shown = false;
        for (var i = 0; i < 120; i++) {
          await tester.pump(const Duration(milliseconds: 100));
          shown =
              shown ||
              find.text(l10n.errorCodeRadioServerBusy).evaluate().isNotEmpty;
        }
        expect(shown, isFalse);
        expect(tester.takeException(), isNull);
        await advance(tester, const Duration(seconds: 40));
      });
    },
  );

  testWidgets(
    'police_sees_congestion_notice_once_then_connected_notice_when_radio_server_was_busy',
    (tester) async {
      await withClock(gameClock(tester), () async {
        radio.rejectWith = _radioRejected(503, 'RADIO_SERVER_BUSY');
        await mount(tester, team: 'POLICE', size: const Size(393, 852));
        final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));

        // 막힌 순간 한 번
        expect(find.text(l10n.errorCodeRadioServerBusy), findsOneWidget);
        // 스낵바(3초)가 내려간 뒤 10초 재시도가 두 번 더 거절돼도 다시 뜨지 않는다
        await advance(tester, const Duration(seconds: 25));
        expect(find.text(l10n.errorCodeRadioServerBusy), findsNothing);

        // 회색 버튼을 누르면 다시 알려 준다
        await tester.tap(find.byType(RadioPttButton));
        await tester.pump();
        expect(find.text(l10n.errorCodeRadioServerBusy), findsOneWidget);

        // 혼잡이 풀려 다음 시도(진입 30초째)에서 연결된다 — 안내가 내려가기 전에 본다
        radio.rejectWith = null;
        await advance(tester, const Duration(seconds: 6));
        expect(find.text(l10n.radioConnected), findsOneWidget);
        expect(tester.takeException(), isNull);
        // 연결 안내가 내려갈 때까지 흘려 종료 시 남는 스낵바 타이머를 없앤다
        await advance(tester, const Duration(seconds: 4));
      });
    },
  );

  /// 대기방에서 막 넘어온 참가 정보 — [team]은 참가 정보에 남은 팀(로비 팀)이다.
  /// 내 참가자(5번)는 서버 명단에서 [rosterTeam](기본 [team]) 쪽 ALIVE로 둔다(잡힌 상태면 메뉴가 바뀐다).
  /// 좀비 방은 재연결 명단의 팀을 따르므로, 로비 팀과 서버 팀이 다르면 [rosterTeam]에 서버 팀을 준다.
  void seedParticipant({
    required String team,
    required GameMode mode,
    String? rosterTeam,
    Duration startedAgo = const Duration(minutes: 1),
    int? policeWaitMinutes,
    bool radioEnabled = false,
  }) {
    container.read(gameParticipantProvider.notifier)
      ..setGameInfo(
        gameId: 1,
        participantId: 5,
        nickname: '참가자',
        team: team,
        gameMode: mode,
      )
      ..initFromLobby(
        participantId: 5,
        roundTimeMinutes: 30,
        policeWaitMinutes: policeWaitMinutes,
        radioEnabled: radioEnabled,
      )
      ..setGameStartTime(
        DateTime.now().subtract(startedAgo).toUtc().toIso8601String(),
      );
    const me = InGameParticipant(
      participantId: 5,
      nickname: '참가자',
      status: 'ALIVE',
    );
    // 쫓는 쪽에는 늘 민수(11)가 있다 — 혼자인 경찰은 무전이 없어(#741) 따로 명단을 짠다
    const chaser = InGameParticipant(
      participantId: 11,
      nickname: '민수',
      status: 'ALIVE',
    );
    session.participants = (rosterTeam ?? team) == 'POLICE'
        ? const InGameParticipantsResponse(police: [chaser, me], robbers: [])
        : const InGameParticipantsResponse(police: [chaser], robbers: [me]);
  }

  // 좀비 방. 참가 정보에는 로비 팀 POLICE가 남아 있지만 서버는 나를 생존자로 뽑았다(라우트 team=ROBBER).
  testWidgets(
    'game_page_treats_me_as_survivor_when_participant_info_still_holds_lobby_team',
    (tester) async {
      seedParticipant(
        team: 'POLICE',
        mode: GameMode.zombie,
        rosterTeam: 'ROBBER',
      );
      await mount(tester, team: 'ROBBER', size: const Size(393, 852));
      await tester.pump();
      final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));
      expect(container.read(gameParticipantProvider)!.team, GameTeam.robber);
      await openFloatingMenu(tester);
      expect(find.text(l10n.gameMenuMyQr), findsOneWidget); // 생존자는 내 QR
      expect(find.text(l10n.gameMenuParticipants), findsOneWidget);
    },
  );

  testWidgets(
    'game_page_keeps_robber_dark_and_my_qr_when_classic_room_enters_from_waiting_room',
    (tester) async {
      seedParticipant(team: 'ROBBER', mode: GameMode.copsAndRobbers);
      await mount(tester, team: 'ROBBER', size: const Size(393, 852));
      await tester.pump();
      final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));
      expect(container.read(roleThemeProvider), isTrue);
      await openFloatingMenu(tester);
      expect(find.text(l10n.gameMenuMyQr), findsOneWidget);
    },
  );

  testWidgets(
    'game_page_gives_seeker_the_catch_menu_when_hide_and_seek_room_starts',
    (tester) async {
      seedParticipant(team: 'POLICE', mode: GameMode.hideAndSeek);
      await mount(tester, team: 'POLICE', size: const Size(393, 852));
      await tester.pump();
      final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));
      expect(container.read(roleThemeProvider), isFalse);
      await openFloatingMenu(tester);
      expect(find.text(l10n.gameMenuArrestTag), findsOneWidget);
    },
  );

  InGameParticipant member(int id, String status) =>
      InGameParticipant(participantId: id, nickname: '참가자$id', status: status);

  // 10명 좀비 방. 생존자로 시작했는데 소켓이 끊긴 사이 감염됐다 —
  // 재연결 때 /participants의 좀비 칸(police)에 내가 있다.
  testWidgets(
    'game_page_offers_infect_menu_when_reconnect_roster_lists_me_under_chasers',
    (tester) async {
      seedParticipant(team: 'ROBBER', mode: GameMode.zombie);
      await mount(tester, team: 'ROBBER', size: const Size(393, 852));
      await tester.pump();
      final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));
      session.participants = InGameParticipantsResponse(
        police: [member(11, 'ALIVE'), member(5, 'ALIVE')],
        robbers: [member(33, 'ALIVE')],
      );
      socket.emit(StompConnectionState.disconnected);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      socket.emit(StompConnectionState.connected);
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));

      expect(container.read(gameParticipantProvider)!.team, GameTeam.police);
      // 재연결 안내가 아직 화면을 덮고 있을 수 있어 메뉴 항목만 확인한다
      final labels = tester
          .widget<GameFabMenu>(find.byType(GameFabMenu))
          .items
          .map((item) => item.label);
      expect(labels, contains(l10n.gameMenuArrestZombie));
      expect(labels, isNot(contains(l10n.gameMenuMyQr)));
    },
  );

  // 좀비 출발 3분 대기 중 1분째. 생존자인 내가 구역 밖에 오래 있어 강제로 감염됐다(잡은 좀비 없음).
  // 다른 좀비처럼 출발 대기 장면이 떠야 하고, 역할 공개는 다시 나오지 않는다.
  testWidgets(
    'wait_scene_appears_when_i_am_infected_outside_the_zone_while_zombies_still_wait',
    (tester) async {
      seedParticipant(
        team: 'ROBBER',
        mode: GameMode.zombie,
        startedAgo: const Duration(minutes: 1),
        policeWaitMinutes: 3,
      );
      await mount(tester, team: 'ROBBER', size: const Size(393, 852));
      await tester.pump();
      expect(find.byType(ChaseScene), findsNothing); // 생존자는 지도를 보고 있다

      socket.events.add(
        const GameEventModel(
          type: GameEventType.arrest,
          data: {
            'police': null,
            'robber': {'participantId': 5, 'nickname': '지우', 'status': 'ALIVE'},
            'remainingThieves': 7,
          },
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 700)); // 0.6초 지직거림이 끝난다

      expect(find.text('생존자가 달아나는 중이에요!'), findsOneWidget);
      expect(find.textContaining('이번 판은', findRichText: true), findsNothing);
      // 체포 알림 배너 타이머를 끝내 종료 시 남는 타이머를 없앤다
      await tester.pump(const Duration(seconds: 9));
    },
  );

  // 방금 시작한 좀비 방. 로비에서 생존자 칸에 있던 내가 시작 좀비로 뽑혔다(라우트 team=POLICE).
  // 들어올 때 참가 정보를 좀비로 맞추는 것은 감염이 아니다 — 역할 공개가 그대로 나와야 한다.
  testWidgets(
    'role_reveal_still_plays_when_drawn_zombie_enters_with_survivor_lobby_team',
    (tester) async {
      seedParticipant(
        team: 'ROBBER',
        mode: GameMode.zombie,
        startedAgo: roleBannerLead,
        rosterTeam: 'POLICE',
      );
      await mount(tester, team: 'POLICE', size: const Size(393, 852));
      await tester.pump();

      expect(container.read(gameParticipantProvider)!.team, GameTeam.police);
      expect(find.byType(RoleBanner), findsOneWidget);
      // 역할 배너·시작 시스템 메시지(10초 간격)·공지 배너 타이머를 끝내 종료 시 남는 타이머를 없앤다
      await advance(tester, const Duration(seconds: 6));
      await tester.pump(const Duration(seconds: 60));
    },
  );

  // 감염된 내가 결과 화면에서 홈으로 나간다 — 참가 정보가 비워진 뒤 화면이 내려가는 동안
  // 라우트 팀(생존자)의 밝은 지도로 뒤집히지 않는다.
  testWidgets(
    'infected_player_keeps_zombie_dark_map_when_participant_info_is_cleared_on_leave',
    (tester) async {
      seedParticipant(team: 'ROBBER', mode: GameMode.zombie);
      await mount(tester, team: 'ROBBER', size: const Size(393, 852));
      await tester.pump();
      socket.events.add(
        const GameEventModel(
          type: GameEventType.arrest,
          data: {
            'police': {
              'participantId': 11,
              'nickname': '좀비',
              'status': 'ALIVE',
            },
            'robber': {'participantId': 5, 'nickname': '지우', 'status': 'ALIVE'},
            'remainingThieves': 7,
          },
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 700));
      expect(
        tester.widget<GoogleMapView>(find.byType(GoogleMapView)).isDarkMode,
        isTrue,
      );

      container.read(gameParticipantProvider.notifier).clear();
      await tester.pump();

      expect(
        tester.widget<GoogleMapView>(find.byType(GoogleMapView)).isDarkMode,
        isTrue,
      );
      // 체포 알림 배너 타이머를 끝내 종료 시 남는 타이머를 없앤다
      await tester.pump(const Duration(seconds: 9));
    },
  );

  // 좀비 방: 서버가 채팅을 막으므로 채팅 연결·버튼·오버레이가 모두 없다. 공지 배너만 남는다.
  testWidgets(
    'survivor_has_no_chat_connection_button_or_overlay_in_zombie_room',
    (tester) async {
      seedParticipant(
        team: 'ROBBER',
        mode: GameMode.zombie,
        radioEnabled: true,
      );
      await mount(tester, team: 'ROBBER', size: const Size(393, 852));
      await tester.pump();
      final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));

      expect(chat.subscribes, 0);
      expect(find.byType(ChatOverlay), findsNothing);
      expect(chatButtonFinder, findsNothing);
      expect(find.byType(RadioPttButton), findsNothing); // 생존자는 무전도 없다
      await openFloatingMenu(tester);
      expect(find.text(l10n.gameChatTitle), findsNothing);
      await advance(tester, const Duration(seconds: 60));
    },
  );

  // 좀비가 된 사람은 무전 버튼을 쓰고, 채팅은 메뉴에도 없다
  testWidgets('zombie_has_radio_button_but_no_chat_in_menu_in_zombie_room', (
    tester,
  ) async {
    seedParticipant(team: 'POLICE', mode: GameMode.zombie, radioEnabled: true);
    await mount(tester, team: 'POLICE', size: const Size(393, 852));
    await tester.pump();
    final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));

    expect(find.byType(RadioPttButton), findsOneWidget);
    expect(chat.subscribes, 0);
    expect(chatButtonFinder, findsNothing);
    await openFloatingMenu(tester);
    expect(find.text(l10n.gameChatTitle), findsNothing);
    await advance(tester, const Duration(seconds: 60));
  });

  // 무전 켠 좀비 방에서 생존자였던 내가 감염 — 그 순간 무전 버튼이 생기고 무전 입장은 한 번만 시도한다
  testWidgets('infected_survivor_gets_radio_button_and_joins_radio_once', (
    tester,
  ) async {
    radio.rejectWith = null;
    seedParticipant(team: 'ROBBER', mode: GameMode.zombie, radioEnabled: true);
    await mount(tester, team: 'ROBBER', size: const Size(393, 852));
    await tester.pump();
    expect(find.byType(RadioPttButton), findsNothing);
    expect(radio.tokenRequests, 0);

    socket.events.add(
      const GameEventModel(
        type: GameEventType.arrest,
        data: {
          'police': {'participantId': 11, 'nickname': '좀비', 'status': 'ALIVE'},
          'robber': {'participantId': 5, 'nickname': '지우', 'status': 'ALIVE'},
          'remainingThieves': 7,
        },
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 700)); // 지직거림이 끝난다

    expect(find.byType(RadioPttButton), findsOneWidget);
    expect(radio.tokenRequests, 1);
    expect(chat.subscribes, 0); // 감염돼도 채팅에는 붙지 않는다
    // 토큰만 받고 화면의 무전이 꺼진 채면 아이콘만 뜨고 말이 안 통한다 — 화면에 붙은 무전이 연결됐다
    expect(
      tester.widget<RadioPttButton>(find.byType(RadioPttButton)).state.status,
      RadioStatus.ready,
    );
    expect(chatButtonFinder, findsNothing);
    await advance(tester, const Duration(seconds: 60));
  });

  // 4명 방, 무전 켠 판인데 경찰은 나 혼자다 — 들을 동료가 없어 채팅 버튼이 그 자리에 있다 (#741)
  testWidgets('lone_police_gets_chat_button_instead_of_radio', (tester) async {
    seedParticipant(
      team: 'POLICE',
      mode: GameMode.copsAndRobbers,
      radioEnabled: true,
    );
    session.participants = InGameParticipantsResponse(
      police: [member(5, 'ALIVE')],
      robbers: [member(22, 'ALIVE'), member(33, 'ALIVE'), member(44, 'ALIVE')],
    );
    await mount(tester, team: 'POLICE', size: const Size(393, 852));
    await tester.pump();

    expect(find.byType(RadioPttButton), findsNothing);
    expect(chatButtonFinder, findsOneWidget);
    await advance(tester, const Duration(seconds: 60));
  });

  // 경찰 둘이 무전을 쓰던 판에서 동료 민수(11)가 게임을 나갔다 — 혼자 남아 무전이 채팅 버튼으로 바뀐다
  testWidgets('radio_turns_into_chat_button_when_the_other_officer_leaves', (
    tester,
  ) async {
    radio.rejectWith = null;
    seedParticipant(
      team: 'POLICE',
      mode: GameMode.copsAndRobbers,
      radioEnabled: true,
    );
    await mount(tester, team: 'POLICE', size: const Size(393, 852));
    await tester.pump();
    expect(find.byType(RadioPttButton), findsOneWidget);

    socket.events.add(
      const GameEventModel(
        type: GameEventType.playerLeft,
        data: {'participantId': 11, 'nickname': '민수', 'team': 'POLICE'},
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 700));

    expect(find.byType(RadioPttButton), findsNothing);
    expect(chatButtonFinder, findsOneWidget);
    await advance(tester, const Duration(seconds: 60));
  });

  // 4명 좀비 방, 시작 좀비는 나 혼자라 무전이 없다. 첫 생존자 지우(22)를 잡아 좀비가 둘이 되면 무전이 열린다
  testWidgets('lone_zombie_gets_radio_when_the_first_survivor_is_infected', (
    tester,
  ) async {
    radio.rejectWith = null;
    seedParticipant(team: 'POLICE', mode: GameMode.zombie, radioEnabled: true);
    session.participants = InGameParticipantsResponse(
      police: [member(5, 'ALIVE')],
      robbers: [member(22, 'ALIVE'), member(33, 'ALIVE'), member(44, 'ALIVE')],
    );
    await mount(tester, team: 'POLICE', size: const Size(393, 852));
    await tester.pump();
    expect(find.byType(RadioPttButton), findsNothing);
    final requestsWhileAlone = radio.tokenRequests;

    socket.events.add(
      const GameEventModel(
        type: GameEventType.arrest,
        data: {
          'police': {'participantId': 5, 'nickname': '참가자', 'status': 'ALIVE'},
          'robber': {'participantId': 22, 'nickname': '지우', 'status': 'ALIVE'},
          'remainingThieves': 2,
        },
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 700));

    expect(find.byType(RadioPttButton), findsOneWidget);
    // 버튼만 뜨고 방에 안 들어가면 말이 안 나간다 — 둘이 된 뒤 무전 방에 들어갔다
    expect(radio.tokenRequests, requestsWhileAlone + 1);
    // 토큰만 받고 화면의 무전이 꺼진 채면 아이콘만 뜨고 말이 안 통한다 — 화면에 붙은 무전이 연결됐다
    expect(
      tester.widget<RadioPttButton>(find.byType(RadioPttButton)).state.status,
      RadioStatus.ready,
    );
    await advance(tester, const Duration(seconds: 60));
  });

  // 기존 모드 회귀 — 경찰과 도둑: 채팅은 연결되고 버튼·오버레이가 있으며 경찰은 무전에 한 번 들어간다
  testWidgets(
    'police_keeps_chat_connection_overlay_and_radio_in_classic_room',
    (tester) async {
      radio.rejectWith = null;
      seedParticipant(
        team: 'POLICE',
        mode: GameMode.copsAndRobbers,
        radioEnabled: true,
      );
      await mount(tester, team: 'POLICE', size: const Size(393, 852));
      await tester.pump();
      final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));

      expect(chat.subscribes, 1);
      expect(find.byType(ChatOverlay), findsOneWidget);
      expect(find.byType(RadioPttButton), findsOneWidget);
      expect(radio.tokenRequests, 1);
      await openFloatingMenu(tester);
      expect(
        find.text(l10n.gameChatTitle),
        findsOneWidget,
      ); // 무전이 채팅 자리를 쓰니 메뉴 끝에 있다
      await advance(tester, const Duration(seconds: 60));
    },
  );

  testWidgets(
    'robber_keeps_chat_connection_button_and_overlay_in_classic_room',
    (tester) async {
      seedParticipant(
        team: 'ROBBER',
        mode: GameMode.copsAndRobbers,
        radioEnabled: true,
      );
      await mount(tester, team: 'ROBBER', size: const Size(393, 852));
      await tester.pump();

      expect(chat.subscribes, 1);
      expect(find.byType(ChatOverlay), findsOneWidget);
      expect(chatButtonFinder, findsOneWidget);
      expect(find.byType(RadioPttButton), findsNothing);
      await advance(tester, const Duration(seconds: 60));
    },
  );

  // 좀비 방 생존자가 좀비에게 보여 주려고 내 QR을 열어 둔 채 감염됐다 — 이제 스캔하는 쪽이라 QR 창이 닫힌다
  testWidgets(
    'my_qr_dialog_closes_when_survivor_is_infected_while_showing_it',
    (tester) async {
      seedParticipant(team: 'ROBBER', mode: GameMode.zombie);
      await mount(tester, team: 'ROBBER', size: const Size(393, 852));
      await tester.pump();
      final l10n = AppLocalizations.of(tester.element(find.byType(GamePage)));
      await tapFloatingMenuItem(tester, l10n.gameMenuMyQr);
      expect(find.byType(QrDisplayDialog), findsOneWidget);

      socket.events.add(
        const GameEventModel(
          type: GameEventType.arrest,
          data: {
            'police': {
              'participantId': 11,
              'nickname': '좀비',
              'status': 'ALIVE',
            },
            'robber': {'participantId': 5, 'nickname': '지우', 'status': 'ALIVE'},
            'remainingThieves': 7,
          },
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 700)); // 지직거림이 끝난다

      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byType(QrDisplayDialog), findsNothing);
      // 체포 알림 배너 타이머를 끝내 종료 시 남는 타이머를 없앤다
      await tester.pump(const Duration(seconds: 9));
    },
  );

  // 좀비 방 생존자(시야 100m). 위치 공개로 구역 가운데의 좀비 11번 위치를 받았다.
  // 330m 떨어져 있으면 안 보이고, 30m까지 다가가면 보인다 — 소켓이 끊겨 위치를 못 올리는 중에도.
  // 같은 자리 GPS 틱이 또 와도 마커를 다시 깜빡이지 않는다.
  testWidgets(
    'zombie_marker_appears_without_reblinking_when_survivor_walks_into_sight_while_socket_is_down',
    (tester) async {
      // 앞선 테스트의 가짜 시계 안에서 시작돼 끝나지 못한 발자국 SVG 읽기가 번들 캐시에 남아 있으면
      // 아이콘이 영영 준비되지 않는다 — 이 테스트에서 새로 읽게 한다
      rootBundle.evict(AppIcons.shoeprint);
      seedParticipant(team: 'ROBBER', mode: GameMode.zombie);
      await mount(tester, team: 'ROBBER', size: const Size(393, 852));
      await tester.pump();
      AppMap map() => tester.widget<AppMap>(find.byType(AppMap));
      Marker? zombieMarker() => map().markers
          .where((m) => m.markerId.value == 'robber_11')
          .firstOrNull;
      Future<void> walkTo(double latitude) async {
        location.positions.add(
          Position(
            latitude: latitude,
            longitude: 126.9780,
            timestamp: clock.now(),
            accuracy: 3,
            altitude: 0,
            altitudeAccuracy: 0,
            heading: 0,
            headingAccuracy: 0,
            speed: 0,
            speedAccuracy: 0,
          ),
        );
        await tester.pump();
      }

      // 발자국 아이콘은 실제 이미지 인코딩이라 가짜 시계 밖에서 [tries]번까지 기다린다
      Future<void> waitForMarker({int tries = 500}) =>
          tester.runAsync(() async {
            for (var i = 0; i < tries && zombieMarker() == null; i++) {
              await Future<void>.delayed(const Duration(milliseconds: 20));
              await tester.pump();
            }
          });

      socket.events.add(
        const GameEventModel(
          type: GameEventType.locationReveal,
          data: {
            'locations': [
              {
                'participantId': 11,
                'latitude': 37.5665,
                'longitude': 126.9780,
                'team': 'POLICE',
              },
            ],
            'chaserVisionRadiusInMeters': 100,
            'runnerVisionRadiusInMeters': 100,
          },
        ),
      );
      await tester.pump();
      await walkTo(37.5695); // 약 330m — 시야 밖
      await waitForMarker(tries: 10);
      expect(zombieMarker(), isNull);

      socket.acceptConnect = false;
      socket.emit(StompConnectionState.disconnected);
      await tester.pump();
      await walkTo(37.5668); // 약 33m — 시야 안
      await waitForMarker();
      expect(zombieMarker(), isNotNull);

      // 첫 등장 깜빡임(3회 × 1.4초)이 끝나 완전히 보인다
      await tester.pump(const Duration(seconds: 5));
      expect(zombieMarker()!.alpha, 1.0);
      await walkTo(37.5668); // 같은 자리 틱
      await tester.pump(const Duration(milliseconds: 300));
      expect(zombieMarker()!.alpha, 1.0); // 다시 그렸다면 페이드 아웃(0.6 → 0.2) 중이다

      // 아이콘이 준비된 뒤 다시 멀어지면(여전히 끊긴 상태) 마커가 빠진다
      await walkTo(37.5695);
      expect(zombieMarker(), isNull);
      await tester.pump(const Duration(seconds: 60));
    },
  );
}
