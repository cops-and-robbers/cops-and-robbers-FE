import 'dart:async';
import 'dart:io';

import 'package:cops_and_robbers/core/network/websocket/base_stomp_datasource.dart';
import 'package:cops_and_robbers/features/chat/data/datasources/chat_stomp_datasource.dart';
import 'package:cops_and_robbers/features/game/data/datasources/game_event_stomp_datasource.dart';
import 'package:flutter_test/flutter_test.dart';

/// 로컬 STOMP 서버. CONNECT에만 답하고 DISCONNECT 영수증은 보내지 않는다 —
/// 죽은 망에서처럼 옛 소켓이 새 연결 뒤에도 남는다.
class _StompServer {
  _StompServer._(this._server) {
    _server.transform(WebSocketTransformer()).listen((socket) {
      sockets.add(socket);
      socket.listen((data) {
        final frame = data.toString();
        if (!frame.startsWith('CONNECT\n')) return;
        connectFrames.add(frame);
        socket.add('CONNECTED\nversion:1.2\n\n\x00');
      });
    });
  }

  static Future<_StompServer> start() async => _StompServer._(
    await HttpServer.bind(InternetAddress.loopbackIPv4, 0),
  );

  final HttpServer _server;
  final sockets = <WebSocket>[];
  final connectFrames = <String>[];

  String get url => 'ws://127.0.0.1:${_server.port}';

  Future<void> close() => _server.close(force: true);
}

/// 연결을 기다리는 시간만 줄인 실제 소켓
class _ImpatientDatasource extends ChatStompDatasource {
  @override
  Duration get connectionTimeout => const Duration(milliseconds: 300);
}

/// 연결하고 서버의 CONNECTED가 반영될 때까지 기다린다.
Future<void> _connect(BaseStompDatasource datasource, String url) {
  datasource.connect(url, 'token');
  return datasource.onConnectionState.firstWhere(
    (state) => state == StompConnectionState.connected,
  );
}

/// "아무 일도 없어야 한다"는 기다릴 이벤트가 없어, 콜백이 도착할 시간만 준다.
Future<void> _settle() =>
    Future<void>.delayed(const Duration(milliseconds: 200));

void main() {
  late _StompServer server;

  setUp(() async => server = await _StompServer.start());
  tearDown(() => server.close());

  test('connect_ignores_old_socket_callbacks_when_replaced', () async {
    final datasource = GameEventStompDatasource();
    addTearDown(datasource.dispose);
    await _connect(datasource, server.url);
    await _connect(datasource, server.url);

    // 옛 소켓에 늦게 도착한 인증 만료와 종료
    server.sockets.first.add(
      'ERROR\n\n{"title":"expired","status":401,"detail":"expired",'
      '"instance":"STOMP","errorCode":"ACCESS_TOKEN_EXPIRED"}\x00',
    );
    await _settle();
    unawaited(server.sockets.first.close());
    await _settle();
    expect(datasource.currentState, StompConnectionState.connected);

    // 지금 소켓의 종료는 그대로 전달한다
    final dropped = datasource.onConnectionState.firstWhere(
      (state) => state == StompConnectionState.disconnected,
    );
    unawaited(server.sockets.last.close());
    await dropped;
  });

  // 인터넷이 없는 Wi-Fi — 붙기는 하는데 웹소켓 응답이 영영 오지 않는다
  test('connection_reports_error_when_server_never_answers', () async {
    final silent = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
    silent.listen((_) {});
    addTearDown(silent.close);
    final datasource = _ImpatientDatasource();
    addTearDown(datasource.dispose);

    datasource.connect('ws://127.0.0.1:${silent.port}', 'token');
    final next = await datasource.onConnectionState
        .firstWhere((state) => state != StompConnectionState.connecting)
        .timeout(const Duration(seconds: 3));

    // error면 각 화면의 재시도가 다시 붙인다
    expect(next, StompConnectionState.error);
  });

  test('heartbeat_is_5s_for_game_socket_and_10s_for_others', () async {
    final game = GameEventStompDatasource();
    final chat = ChatStompDatasource();
    addTearDown(game.dispose);
    addTearDown(chat.dispose);

    await _connect(game, server.url);
    await _connect(chat, server.url);

    expect(server.connectFrames.first, contains('heart-beat:5000,5000'));
    expect(server.connectFrames.last, contains('heart-beat:10000,10000'));
  });
}
