import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:clock/clock.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:cops_and_robbers/core/network/connectivity_service.dart';
import 'package:cops_and_robbers/features/radio/data/datasources/radio_api_datasource.dart';
import 'package:cops_and_robbers/features/radio/data/datasources/radio_room_port.dart';
import 'package:cops_and_robbers/features/radio/data/models/radio_token_model.dart';
import 'package:cops_and_robbers/features/radio/presentation/providers/radio_session_provider.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/game_fab_menu.dart';
import 'package:cops_and_robbers/features/game/data/models/game_event_model.dart';
import 'package:cops_and_robbers/features/chat/data/datasources/chat_stomp_datasource.dart';
import 'package:cops_and_robbers/features/chat/data/models/chat_message_dto.dart';
import 'package:cops_and_robbers/features/chat/presentation/providers/chat_provider.dart';
import 'package:cops_and_robbers/features/game/data/datasources/game_event_stomp_datasource.dart';
import 'package:cops_and_robbers/features/game/data/datasources/game_system_api_datasource.dart';
import 'package:cops_and_robbers/features/game/data/models/arrest_request_model.dart';
import 'package:cops_and_robbers/features/game/data/models/arrest_response_model.dart';
import 'package:cops_and_robbers/features/game/data/models/game_area_model.dart';
import 'package:cops_and_robbers/features/game/presentation/pages/game_page.dart';
import 'package:cops_and_robbers/features/game/presentation/providers/game_event_provider.dart';
import 'package:cops_and_robbers/features/auth/presentation/providers/auth_provider.dart';
import 'package:cops_and_robbers/features/game/presentation/providers/player_game_record_provider.dart';
import 'package:cops_and_robbers/core/services/background/background_service_provider.dart';
import 'package:cops_and_robbers/core/services/background/method_channel_background_service.dart';
import 'package:cops_and_robbers/features/session/data/datasources/session_remote_datasource.dart';
import 'package:cops_and_robbers/features/session/data/models/in_game_participants_response.dart';
import 'package:cops_and_robbers/features/session/data/models/game_settings_response.dart';
import 'package:cops_and_robbers/features/session/data/models/leave_game_response.dart';
import 'package:cops_and_robbers/features/session/data/models/user_game_status_model.dart';
import 'package:cops_and_robbers/features/session/presentation/providers/game_participant_provider.dart';
import 'package:cops_and_robbers/features/session/presentation/providers/session_provider.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:cops_and_robbers/router/route_paths.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
// 지도 플러그인의 네이티브 경계만 교체한다 (앱 로직은 실제 객체 사용).
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_mapbox.dart';
import 'fake_stomp_socket.dart';

class FakeLocation extends GeolocatorPlatform {
  StreamController<Position> positions = StreamController.broadcast();
  bool inside = true;
  bool failCurrentPosition = false;
  LocationPermission permission = LocationPermission.always;
  @override
  Future<bool> isLocationServiceEnabled() async => true;
  @override
  Future<LocationPermission> checkPermission() async => permission;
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

  /// OS가 위치 스트림을 끝냈다. 다시 구독하면 새 스트림을 받는다
  Future<void> endStream() {
    final ended = positions;
    positions = StreamController.broadcast();
    return ended.close();
  }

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

class FakeGameSocket extends GameEventStompDatasource with FakeStompSocket {
  final events = StreamController<GameEventModel>.broadcast();
  @override
  Stream<GameEventModel> get onEvent => events.stream;
}

/// 연결 종류 플랫폼 채널 경계. 실제 플러그인처럼 구독하면 현재 종류를 먼저 흘려보낸다.
class FakeNetwork implements Connectivity {
  final changes = StreamController<List<ConnectivityResult>>.broadcast();

  @override
  Stream<List<ConnectivityResult>> get onConnectivityChanged =>
      Stream.multi((listener) {
        listener.add([ConnectivityResult.wifi]);
        final sub = changes.stream.listen(listener.add);
        listener.onCancel = sub.cancel;
      });

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// 기본은 연결되지 않은 채로 둔다. 채팅 구독을 보는 테스트가 `acceptConnect`를 켠다.
class FakeChatSocket extends ChatStompDatasource with FakeStompSocket {
  FakeChatSocket() {
    acceptConnect = false;
  }

  final messages = StreamController<ChatMessageDto>.broadcast();
  @override
  Stream<ChatMessageDto> get onMessage => messages.stream;

  /// 채팅 구독을 예약한 횟수 — 좀비 방은 채팅에 아예 붙지 않는다
  int subscribes = 0;
  @override
  void subscribeChat(int gameId, String? team, {int? round}) {
    subscribes++;
    super.subscribeChat(gameId, team, round: round);
  }
}

class FakeGameApi implements GameSystemApi {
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

  /// 상태 조회(GET /state) 응답. 정해 두지 않으면 조회가 실패한다.
  GameStateModel? state;

  /// 있으면 상태 조회가 이 완료를 기다린다 — 늦게 오는 응답
  Completer<GameStateModel>? stateGate;

  /// [stateGate]가 있어도 바로 답할 횟수. 게임 기록을 시작할 때의 조회만 먼저 끝낼 때 쓴다.
  int promptStateRequests = 0;

  @override
  Future<GameStateModel> getGameState(int gameId) async {
    final gate = stateGate;
    if (gate != null && promptStateRequests-- <= 0) return gate.future;
    return state ?? (throw Exception('state not available'));
  }

  /// 서버에 체포를 요청한 참가자들
  final arrestRequests = <int>[];

  @override
  Future<ArrestResponseModel> arrest(
    int gameId,
    ArrestRequestModel body,
  ) async {
    arrestRequests.add(body.robberParticipantId);
    return const ArrestResponseModel(robberNickname: '', remainingThieves: 0);
  }

  /// 서버에 강제 체포를 요청한 횟수. [forceArrestGate]가 있으면 그때까지 응답이 늦는다
  int forceArrests = 0;
  Completer<void>? forceArrestGate;

  @override
  Future<ArrestResponseModel> forceArrest(int gameId) async {
    forceArrests++;
    await forceArrestGate?.future;
    return const ArrestResponseModel(robberNickname: '', remainingThieves: 0);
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

class FakeSessionApi implements SessionRemoteDataSource {
  int requests = 0;
  int failures = 0;
  int settingsRequests = 0;
  late GameSettingsResponse settings;

  /// 방 설정 조회가 실패하는 서버
  bool settingsFail = false;

  /// 있으면 방 설정 응답이 이 완료를 기다린다
  Completer<void>? settingsGate;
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
  Future<GameSettingsResponse> fetchGameSettings(int gameId) async {
    settingsRequests++;
    await settingsGate?.future;
    if (settingsFail) throw Exception('settings not available');
    return settings;
  }

  /// 나가기 요청의 응답
  Completer<LeaveGameResponse>? leaveGate;

  @override
  Future<LeaveGameResponse> leaveGame(int gameId) => leaveGate!.future;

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

/// 무전 토큰 거절 응답 — 본문이 없으면(code == null) 코드 없는 실패다
DioException radioRejected(int status, [String? code]) => DioException(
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
class FakeRadioApi implements RadioApi {
  /// null이면 토큰을 준다. 기본값은 이 가짜를 넣기 전 테스트 바인딩의 HTTP가 주던
  /// 본문 없는 400 — 다른 경찰 테스트의 무전은 그대로 "연결 중"에 머문다.
  DioException? rejectWith = radioRejected(400);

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
class FakeRadioRoom implements RadioRoomPort {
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

/// 게임 화면 페이지 테스트의 준비물 — 시스템 경계 가짜와 [ProviderContainer].
/// setUp에서 만든다(정리는 스스로 등록한다). 내 참가자 id는 5다.
class GamePageHarness {
  final location = FakeLocation();
  final socket = FakeGameSocket();
  final network = FakeNetwork();
  final chat = FakeChatSocket();
  final game = FakeGameApi();
  final session = FakeSessionApi();
  final radio = FakeRadioApi();
  final backgroundCalls = <MethodCall>[];

  /// 지도 조작 없이 넘겨받은 값만 보는 테스트가 많아 네이티브 지도 생성을 막아 둔다.
  /// 지도 응답이 필요한 테스트는 `creationGate`를 null로 바꾼다.
  final mapbox = useFakeMapbox()..creationGate = Completer<void>();
  late final ProviderContainer container;

  GamePageHarness() {
    SharedPreferences.setMockInitialValues({});
    // 백그라운드 인프라 채널(Android FGS / iOS Live Activity) 경계 — 호출만 기록한다.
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
    final oldLocation = GeolocatorPlatform.instance;
    GeolocatorPlatform.instance = location;
    addTearDown(() {
      GeolocatorPlatform.instance = oldLocation;
      location.positions.close();
      socket.connections.close();
      socket.events.close();
      chat.messages.close();
      chat.connections.close();
      network.changes.close();
      socket.dispose();
    });
    final recordDir = Directory.systemTemp.createTempSync('game_page_test');
    addTearDown(() => recordDir.deleteSync(recursive: true));
    container = ProviderContainer(
      // main.dart와 같다 — 실패한 조회를 스스로 다시 보내지 않는다
      retry: (_, _) => null,
      overrides: [
        gameEventStompDatasourceProvider.overrideWithValue(socket),
        // 참가 번호(5)와 다른 값이어야 둘을 바꿔 쓰는 실수가 드러난다
        currentUserIdProvider.overrideWithValue(77),
        connectivityServiceProvider.overrideWithValue(
          ConnectivityService(network),
        ),
        chatStompDatasourceProvider.overrideWithValue(chat),
        gameSystemApiProvider.overrideWithValue(game),
        sessionRemoteDataSourceProvider.overrideWithValue(session),
        radioApiProvider.overrideWithValue(radio),
        radioRoomFactoryProvider.overrideWithValue(FakeRadioRoom.new),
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
  }

  Future<void> mount(
    WidgetTester tester, {
    Size size = const Size(393, 1200),
    String team = 'ROBBER',
    Locale locale = const Locale('ko'),
    double textScale = 1,
    bool canLeave = false,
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
    final page = GamePage(sessionId: '1', team: team, participantId: 5);
    Widget scaled(BuildContext context, Widget? child) => MediaQuery(
      data: MediaQuery.of(context)
          .copyWith(textScaler: TextScaler.linear(textScale)),
      child: child!,
    );
    final router = canLeave ? _routerFrom(page) : null;
    if (router != null) addTearDown(router.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: ScreenUtilInit(
          designSize: const Size(393, 852),
          builder: (_, _) => router == null
              ? MaterialApp(
                  locale: locale,
                  localizationsDelegates:
                      AppLocalizations.localizationsDelegates,
                  supportedLocales: AppLocalizations.supportedLocales,
                  builder: scaled,
                  home: page,
                )
              : MaterialApp.router(
                  locale: locale,
                  localizationsDelegates:
                      AppLocalizations.localizationsDelegates,
                  supportedLocales: AppLocalizations.supportedLocales,
                  builder: scaled,
                  routerConfig: router,
                ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
  }

  /// 게임을 나간 뒤 도착한 화면은 그 경로만 글자로 보여 준다
  GoRouter _routerFrom(Widget page) {
    Widget path(BuildContext _, GoRouterState state) => Text(state.uri.path);
    return GoRouter(
      initialLocation: '/game',
      routes: [
        GoRoute(path: '/game', builder: (_, _) => page),
        GoRoute(path: RoutePaths.home, builder: path),
        GoRoute(path: RoutePaths.waitingRoom, builder: path),
      ],
    );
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
}
