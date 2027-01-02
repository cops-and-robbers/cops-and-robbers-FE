// 스토어 이미지 촬영용 진입점. 앱의 실제 화면을 서버 없이 띄운다.
//
// 가짜는 서버 경계(HTTP·STOMP·토큰)와 잠금 화면 표시뿐이고 화면·상태·지도는 앱 코드 그대로다.
// 그래서 UI가 바뀌면 다시 찍기만 하면 된다. 실행은 capture.sh가 한다.
//
// iOS에서는 Dart가 환경 변수를 못 읽어, 앱 임시 폴더의 store_job.json으로 장면·언어·문구를 받는다.
// 화면이 준비되면 store_ready에 ok를, 실패하면 이유를 적는다.
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:cops_and_robbers/core/config/env_config.dart';
import 'package:cops_and_robbers/core/constants/app_icons.dart';
import 'package:cops_and_robbers/core/constants/text_styles.dart';
import 'package:cops_and_robbers/core/i18n/locale_provider.dart';
import 'package:cops_and_robbers/core/network/connectivity_service.dart';
import 'package:cops_and_robbers/core/network/dio_client.dart';
import 'package:cops_and_robbers/core/network/websocket/base_stomp_datasource.dart';
import 'package:cops_and_robbers/core/services/background/background_service_provider.dart';
import 'package:cops_and_robbers/core/services/background/noop_background_service.dart';
import 'package:cops_and_robbers/core/services/storage/game_rules_hint_prefs.dart';
import 'package:cops_and_robbers/core/services/storage/session_draft_storage_service.dart';
import 'package:cops_and_robbers/core/services/storage/tutorial_prefs.dart';
import 'package:cops_and_robbers/core/widgets/buttons/svg_icon_button.dart';
import 'package:cops_and_robbers/core/widgets/tutorial/tutorial_script.dart';
import 'package:cops_and_robbers/features/auth/presentation/pages/splash_page.dart';
import 'package:cops_and_robbers/features/auth/presentation/providers/token_provider.dart';
import 'package:cops_and_robbers/features/chat/data/datasources/chat_stomp_datasource.dart';
import 'package:cops_and_robbers/features/chat/data/models/chat_message_dto.dart';
import 'package:cops_and_robbers/features/chat/presentation/providers/chat_provider.dart';
import 'package:cops_and_robbers/features/game/data/datasources/game_event_stomp_datasource.dart';
import 'package:cops_and_robbers/features/game/data/models/game_event_model.dart';
import 'package:cops_and_robbers/features/game/presentation/pages/game_page.dart';
import 'package:cops_and_robbers/features/game/presentation/providers/game_event_provider.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/game_fab_menu.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/marquee_alert_banner.dart';
import 'package:cops_and_robbers/features/lobby/data/datasources/lobby_stomp_datasource.dart';
import 'package:cops_and_robbers/features/lobby/presentation/providers/lobby_provider.dart';
import 'package:cops_and_robbers/features/radio/data/datasources/radio_room_port.dart';
import 'package:cops_and_robbers/features/radio/presentation/providers/radio_session_provider.dart';
import 'package:cops_and_robbers/features/session/data/models/session_creation_draft_model.dart';
import 'package:cops_and_robbers/features/radio/presentation/widgets/radio_speaker_pill.dart';
import 'package:cops_and_robbers/features/session/presentation/pages/session_creation_flow_page.dart';
import 'package:cops_and_robbers/features/session/presentation/pages/waiting_room_page.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:dio/dio.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter_platform_interface/google_maps_flutter_platform_interface.dart'
    show LatLng;
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart'
    show MapboxOptions;

const _gameId = 1;
const _center = LatLng(37.5503, 127.0740); // capture.sh의 시뮬레이터 위치와 같다
const _playgroundRadius = 400.0;
const _jail = LatLng(37.5525, 127.0752);
const _jailRadius = 60.0;
const _waitMinutes = 5;
const _revealMinutes = 5;

final _tmp = Directory.systemTemp.path;
final _job = jsonDecode(
  File('$_tmp/store_job.json').readAsStringSync(),
) as Map<String, dynamic>;
final _lang = _job['lang'] as String;
final _scene = _job['scene'] as String;
final _text = _job['app'] as Map<String, dynamic>;

/// 앱은 상태 표시줄 색을 정하지 않아 도둑 화면(어두움)과 대기방에서 시계가 배경에 묻힌다.
/// 스토어 이미지에서는 화면 밝기에 맞춘다.
final _statusBar = const {'teamchat', 'location', 'qr'}.contains(_scene)
    ? SystemUiOverlayStyle.light
    : SystemUiOverlayStyle.dark;

final List<String> _police = (_text['police'] as List).cast();
final List<String> _robbers = (_text['robbers'] as List).cast();

final _l10n = lookupAppLocalizations(Locale(_lang));

final _chat = _FakeChat();
final _game = _FakeGame();
final _radio = _FakeRadio();

Future<void> main() async {
  try {
    await _run();
    _report('ok');
  } catch (e, stack) {
    _report('$e\n$stack');
  }
}

void _report(String result) =>
    File('$_tmp/store_ready').writeAsStringSync(result);

Future<void> _run() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EnvConfig.initialize();
  MapboxOptions.setAccessToken(EnvConfig.mapboxAccessToken);

  // 처음 한 번만 뜨는 안내가 화면을 가리지 않게 본 것으로 해 둔다
  for (final mode in TutorialMode.values) {
    await TutorialPrefs.markSeen(mode);
  }
  await GameRulesHintPrefs.markSeen();

  final container = ProviderContainer(
    retry: (_, _) => null, // 앱(main.dart)과 같다
    overrides: [
      dioProvider.overrideWithValue(
        Dio(BaseOptions(baseUrl: 'http://store.invalid'))
          ..httpClientAdapter = _FakeServer(),
      ),
      tokenProviderProvider.overrideWithValue(_FakeToken()),
      connectivityServiceProvider.overrideWithValue(_PendingConnectivity()),
      backgroundServiceProvider.overrideWithValue(NoopBackgroundService()),
      chatStompDatasourceProvider.overrideWithValue(_chat),
      gameEventStompDatasourceProvider.overrideWithValue(_game),
      lobbyStompDatasourceProvider.overrideWithValue(_FakeLobby()),
      radioRoomFactoryProvider.overrideWithValue(() => _radio),
    ],
  );
  await container.read(appLocaleProvider.notifier).setLocale(Locale(_lang));
  AppTextStyles.applyLanguage(_lang); // main.dart와 같다

  final (page, play) = await _sceneFor(_scene);
  runApp(
    UncontrolledProviderScope(
      container: container,
      child: ScreenUtilInit(
        designSize: const Size(393, 852), // main.dart와 같은 값
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, _) => Consumer(
          builder: (_, ref, _) => MaterialApp(
            locale: ref.watch(appLocaleProvider).locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
              useMaterial3: true,
              appBarTheme: AppBarTheme(systemOverlayStyle: _statusBar),
            ),
            home: AnnotatedRegion(value: _statusBar, child: page),
          ),
        ),
      ),
    ),
  );

  await play();
}

// ---------------------------------------------------------------------------
// 장면: 띄울 화면과, 찍기 전까지의 조작
// ---------------------------------------------------------------------------

Future<(Widget, Future<void> Function())> _sceneFor(String scene) async {
  switch (scene) {
    case 'splash':
      return (const SplashPage(), () => _wait(2));

    case 'rules':
      await SessionDraftStorageService().saveDraft(
        const SessionCreationDraftModel(
          playgroundCenter: _center,
          playgroundRadiusInMeters: _playgroundRadius,
          jailCenter: _jail,
          jailRadiusInMeters: _jailRadius,
          maxParticipants: 50,
          roundDurationMinutes: 30,
          locationShareMinutes: _revealMinutes,
          policeWaitMinutes: _waitMinutes,
          shrinkEnabled: true,
          radioEnabled: true,
        ),
      );
      return (
        const SessionCreationFlowPage(),
        () async {
          // 모드 선택 → 플레이그라운드 → 감옥 → 최종 확인
          for (var step = 0; step < 3; step++) {
            await _wait(3);
            await _tapBottomButton();
          }
          await _wait(2);
        },
      );

    case 'modes':
      // 카드의 출동 카운팅이 제목을 가리므로 연출이 끝난 뒤 찍는다
      return (const SessionCreationFlowPage(), () => _wait(7));

    case 'radio':
      return (
        _gamePage('POLICE'),
        () async {
          await _wait(7);
          _radio.speak(_policeId(2));
          await _wait(1);
          // 무전 화면이 아닌 채로 찍히지 않게 알약이 떴는지 확인한다
          if (_find((w) => w is RadioSpeakerPill) == null) {
            throw StateError('radio: 무전 알약이 나오지 않았다');
          }
        },
      );

    case 'lobby':
      return (const WaitingRoomPage(sessionId: '$_gameId'), () => _wait(3));

    case 'map':
      return (
        _gamePage('POLICE'),
        () async {
          await _wait(6);
          _game.reveal();
          await _bannerReadable();
        },
      );

    case 'location':
      return (
        _gamePage('ROBBER'),
        () async {
          await _wait(6);
          _game.reveal();
          await _bannerReadable();
        },
      );

    case 'chat':
      return (_gamePage('POLICE'), () => _openChat(team: false));

    case 'teamchat':
      return (_gamePage('ROBBER'), () => _openChat(team: true));

    case 'qr':
      return (
        _gamePage('ROBBER'),
        () async {
          await _wait(6);
          await _tap((w) => w is GameFabMenu);
          await _wait(1);
          final label = _l10n.gameMenuMyQr;
          await _tap((w) => w is Text && w.data == label);
          await _wait(2);
        },
      );
  }
  throw ArgumentError('모르는 장면: $scene');
}

Widget _gamePage(String team) => GamePage(
  sessionId: '$_gameId',
  team: team,
  participantId: team == 'POLICE' ? _policeId(0) : _robberId(0),
);

/// 배너 문구는 오른쪽에서 왼쪽으로 흐른다. 첫 글자가 아이콘 가까이 올 때까지 기다린다.
/// 찍히기까지 0.3초쯤 더 흐르므로 조금 앞에서 멈춘다.
Future<void> _bannerReadable() async {
  final deadline = DateTime.now().add(const Duration(seconds: 8));
  while (DateTime.now().isBefore(deadline)) {
    final text = _elements().where(
      (e) =>
          e.widget is Text &&
          e.findAncestorWidgetOfExactType<MarqueeAlertBanner>() != null,
    );
    if (text.isNotEmpty) {
      final box = text.first.renderObject! as RenderBox;
      if (box.hasSize && box.localToGlobal(Offset.zero).dx < 105) return;
    }
    await Future<void>.delayed(const Duration(milliseconds: 30));
  }
  throw StateError('$_scene: 위치 공개 배너가 나오지 않았다');
}

Future<void> _openChat({required bool team}) async {
  await _wait(4);
  _chat.play(team: team);
  await _wait(1);
  await _tap((w) => w is SvgIconButton && w.assetPath == AppIcons.comment);
  await _wait(1);
  if (!team) {
    final label = _l10n.chatScopeAllTitle;
    await _tap((w) => w is Text && (w.data ?? '').startsWith(label));
    await _wait(1);
  }
  await _tap((w) => w is EditableText);
  await _wait(2);
  // 쓰는 중인 문장. 포커스를 받은 입력창에만 넣는다
  final input = _elements()
      .whereType<StatefulElement>()
      .map((e) => e.state)
      .whereType<EditableTextState>()
      .firstWhere((s) => s.widget.focusNode.hasFocus);
  final draft = _text[team ? 'teamDraft' : 'draft'] as String;
  input.userUpdateTextEditingValue(
    TextEditingValue(
      text: draft,
      selection: TextSelection.collapsed(offset: draft.length),
    ),
    SelectionChangedCause.keyboard,
  );
  await _wait(2);
}

// ---------------------------------------------------------------------------
// 화면 조작 — 실제 손가락처럼 좌표를 누른다
// ---------------------------------------------------------------------------

Future<void> _wait(int seconds) =>
    Future<void>.delayed(Duration(seconds: seconds));

Iterable<Element> _elements() {
  final found = <Element>[];
  // Offstage 아래는 보이지 않으니 건너뛴다 (예: 뒤에 숨은 다른 탭 입력창)
  void visit(Element e) {
    if (e.widget case Offstage(offstage: true)) return;
    found.add(e);
    e.visitChildren(visit);
  }

  WidgetsBinding.instance.rootElement!.visitChildren(visit);
  return found;
}

/// 조건에 맞는 것 중 화면 안에 있는 마지막(가장 위) 위젯
Element? _find(bool Function(Widget) test) => _elements().where((e) {
  if (!test(e.widget)) return false;
  final box = e.renderObject;
  if (box is! RenderBox || !box.hasSize) return false;
  return (Offset.zero & MediaQuery.sizeOf(e)).contains(_centerOf(box));
}).lastOrNull;

Offset _centerOf(RenderBox box) =>
    box.localToGlobal(box.size.center(Offset.zero));

int _pointer = 100;

/// 위젯이 나타날 때까지 기다렸다가 누른다. 고정 대기보다 빠르고 느린 기기에서도 안전하다
Future<void> _tap(bool Function(Widget) test) async {
  final deadline = DateTime.now().add(const Duration(seconds: 15));
  while (_find(test) == null) {
    if (DateTime.now().isAfter(deadline)) {
      throw StateError('$_scene: 누를 위젯이 화면에 없다');
    }
    await Future<void>.delayed(const Duration(milliseconds: 100));
  }
  // 등장 애니메이션이 끝난 자리를 누른다
  await Future<void>.delayed(const Duration(milliseconds: 500));
  await _tapAt(_centerOf(_find(test)!.renderObject! as RenderBox));
}

/// 방 만들기 흐름은 단계마다 맨 아래 큰 버튼으로 넘어간다
Future<void> _tapBottomButton() async {
  final view = WidgetsBinding.instance.platformDispatcher.views.first;
  final size = view.physicalSize / view.devicePixelRatio;
  await _tapAt(
    Offset(
      size.width / 2,
      size.height - view.padding.bottom / view.devicePixelRatio - 48,
    ),
  );
}

Future<void> _tapAt(Offset at) async {
  final id = _pointer++;
  final viewId = ui.PlatformDispatcher.instance.views.first.viewId;
  final binding = GestureBinding.instance;
  // 배치가 끝나지 않은 화면을 누르면 히트 테스트가 터진다
  await WidgetsBinding.instance.endOfFrame;
  binding.handlePointerEvent(
    PointerDownEvent(viewId: viewId, pointer: id, position: at),
  );
  await Future<void>.delayed(const Duration(milliseconds: 80));
  binding.handlePointerEvent(
    PointerUpEvent(viewId: viewId, pointer: id, position: at),
  );
}

// ---------------------------------------------------------------------------
// 서버 경계
// ---------------------------------------------------------------------------

int _policeId(int i) => 1 + i;
int _robberId(int i) => 101 + i;

/// 장면마다 남은 시간이 자연스럽게 보이도록 시작 시각을 과거로 잡는다.
/// 위치 공개 장면은 방금 공개된 직후여야 한다.
final _startedAt = DateTime.now().toUtc().subtract(
  _scene == 'map' || _scene == 'location'
      ? const Duration(minutes: _waitMinutes + _revealMinutes)
      : const Duration(minutes: _waitMinutes + 1, seconds: 48),
);

Map<String, Object> _at(LatLng p) => {
  'latitude': p.latitude,
  'longitude': p.longitude,
};

/// 공개된 도둑 위치
final _revealed = [
  for (final (i, p) in const [
    LatLng(37.5516, 127.0727),
    LatLng(37.5492, 127.0752),
    LatLng(37.5512, 127.0757),
  ].indexed)
    {
      'participantId': _robberId(i + 1),
      'nickname': _robbers[i % _robbers.length],
      'team': 'ROBBER',
      ..._at(p),
    },
];

class _FakeServer implements HttpClientAdapter {
  Object? _body(String path) => switch (path) {
    '/api/games/$_gameId' => {
      'roundDurationMinutes': 30,
      'locationRevealIntervalMinutes': _revealMinutes,
      'policeWaitMinutes': _waitMinutes,
      'maxParticipants': 50,
      'radioEnabled': _scene == 'radio',
      if (_scene != 'lobby') 'gameStartTime': _startedAt.toIso8601String(),
    },
    '/api/games/$_gameId/lobby' => {
      'myParticipantId': _policeId(0),
      'hostParticipantId': _policeId(0),
      'inviteCode': 'A1B2C3',
      'participants': [
        for (final (i, name) in _police.indexed)
          {'participantId': _policeId(i), 'nickname': name, 'team': 'POLICE'},
        for (final (i, name) in _robbers.indexed)
          {'participantId': _robberId(i), 'nickname': name, 'team': 'ROBBER'},
      ],
    },
    '/api/games/$_gameId/participants' => {
      'police': [
        for (final (i, name) in _police.indexed)
          {'participantId': _policeId(i), 'nickname': name, 'status': 'ALIVE'},
      ],
      'robbers': [
        for (final (i, name) in _robbers.indexed)
          {'participantId': _robberId(i), 'nickname': name, 'status': 'ALIVE'},
      ],
    },
    '/api/games/$_gameId/area' => {
      'areaType': 'CIRCLE',
      'circle': {
        'playgroundCenter': _at(_center),
        'playgroundRadiusInMeters': _playgroundRadius,
        'jailCenter': _at(_jail),
        'jailRadiusInMeters': _jailRadius,
      },
    },
    '/api/games/$_gameId/state' => {
      'robberLocations': _scene == 'radio' ? _revealed : <Object>[],
    },
    '/api/games/$_gameId/radio/token' => {
      'url': 'wss://store.invalid',
      'room': 'store',
      'identity': '${_policeId(0)}',
      // 앱은 수명(exp - iat)만 꺼내 쓴다
      'token': 'x.${base64Url.encode(utf8.encode('{"iat":0,"exp":3600}'))}.x',
      'expiresAt': '2099-01-01T00:00:00Z',
    },
    _ => null,
  };

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final body = _body(options.uri.path);
    if (body == null) debugPrint('[촬영] 준비 안 된 요청: ${options.uri.path}');
    return ResponseBody.fromString(
      jsonEncode(body ?? const <String, Object>{}),
      body == null ? 404 : 200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

class _FakeToken implements TokenProvider {
  @override
  Future<String?> getAccessToken() async => 'store';
  @override
  Future<String?> refreshAccessTokenIfNeeded() async => 'store';
}

/// 답이 오지 않는 연결 확인 — 스플래시가 다음 화면으로 넘어가지 않고 머문다
class _PendingConnectivity implements ConnectivityService {
  @override
  Future<bool> isConnected() => Completer<bool>().future;
  @override
  Stream<bool> get onConnectivityChanged => const Stream.empty();
  @override
  Stream<void> get onNetworkChanged => const Stream.empty();
}

/// 소켓 없이 "연결됨"만 알리는 STOMP
mixin _FakeStomp on BaseStompDatasource {
  final _states = StreamController<StompConnectionState>.broadcast();
  var _state = StompConnectionState.disconnected;

  @override
  StompConnectionState get currentState => _state;
  @override
  Stream<StompConnectionState> get onConnectionState => _states.stream;

  @override
  void connect(String wsUrl, String accessToken) =>
      _set(StompConnectionState.connected);
  @override
  void disconnect() => _set(StompConnectionState.disconnected);

  void _set(StompConnectionState next) {
    _state = next;
    _states.add(next);
  }
}

class _FakeLobby extends LobbyStompDatasource with _FakeStomp {
  @override
  void subscribeLobby(int gameId) {}
}

class _FakeGame extends GameEventStompDatasource with _FakeStomp {
  final _events = StreamController<GameEventModel>.broadcast();

  @override
  Stream<GameEventModel> get onEvent => _events.stream;
  @override
  void subscribeEvents(int gameId, {required String? team, int? round}) {}

  /// 도둑 위치 공개
  void reveal() => _events.add(
    GameEventModel(
      type: GameEventType.locationReveal,
      timestamp: DateTime.now().toUtc().toIso8601String(),
      data: {'locations': _revealed},
    ),
  );
}

/// 음성 서버 없이 동료가 말하기 시작한 것만 알린다
class _FakeRadio implements RadioRoomPort {
  final _events = StreamController<RadioRoomEvent>.broadcast();

  void speak(int participantId) => _events.add(RemoteUnmuted('$participantId'));

  @override
  Stream<RadioRoomEvent> get events => _events.stream;
  @override
  Future<void> connect(String url, String token) async {}
  @override
  Future<void> publishMutedMic() async {}
  @override
  Future<void> setMicMuted(bool muted) async {}
  @override
  Future<void> disconnect() async {}
}

class _FakeChat extends ChatStompDatasource with _FakeStomp {
  final _messages = StreamController<ChatMessageDto>.broadcast();

  @override
  Stream<ChatMessageDto> get onMessage => _messages.stream;
  @override
  void subscribeChat(int gameId, String? team, {int? round}) {}

  /// captions의 대화를 흘려보낸다. from은 "police:0"처럼 팀과 순번
  void play({required bool team}) {
    final lines = (_text[team ? 'teamchat' : 'chat'] as List).cast<Map>();
    final now = DateTime.now();
    for (final (i, line) in lines.indexed) {
      final [side, index] = (line['from'] as String).split(':');
      final n = int.parse(index);
      final isPolice = side == 'police';
      _messages.add(
        ChatMessageDto(
          id: '$i',
          gameId: _gameId,
          sender: ChatSenderDto(
            participantId: isPolice ? _policeId(n) : _robberId(n),
            nickname: (isPolice ? _police : _robbers)[n],
            team: isPolice ? 'POLICE' : 'ROBBER',
          ),
          message: line['text'] as String,
          // 상태 표시줄 시각(9:41)과 어긋나지 않게 그 직전으로 맞춘다
          timestamp: DateTime(
            now.year,
            now.month,
            now.day,
            9,
            41 - (lines.length - 1 - i) ~/ 2,
          ).toUtc().toIso8601String(),
          scope: team ? 'TEAM' : 'ALL',
        ),
      );
    }
  }
}
