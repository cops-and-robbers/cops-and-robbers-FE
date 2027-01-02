import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:cops_and_robbers/core/network/websocket/base_stomp_datasource.dart';
import 'package:stomp_dart_client/stomp_dart_client.dart';

/// 소켓 하나의 STOMP 클라이언트 경계. 지금 살아 있는 구독에만 프레임을 전한다.
class RecordingStompClient implements StompClient {
  final _active = <(String, StompFrameCallback)>[];

  /// 지금 듣고 있는 주소. 같은 주소를 두 번 구독하면 두 번 나온다.
  List<String> get active => [for (final (path, _) in _active) path];

  /// 이 연결로 보낸 메시지 (주소, 본문)
  final sent = <(String, String)>[];

  @override
  void send({
    required String destination,
    Map<String, String>? headers,
    String? body,
    Uint8List? binaryBody,
  }) => sent.add((destination, body ?? ''));

  @override
  StompUnsubscribe subscribe({
    required String destination,
    required StompFrameCallback callback,
    Map<String, String>? headers,
  }) {
    final entry = (destination, callback);
    _active.add(entry);
    return ({Map<String, String>? unsubscribeHeaders}) =>
        _active.remove(entry);
  }

  void deliver(String destination, Object body) {
    for (final (path, callback) in [..._active]) {
      if (path == destination) {
        callback(StompFrame(command: 'MESSAGE', body: jsonEncode(body)));
      }
    }
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

/// 실제 소켓 대신 연결 상태를 테스트가 정한다. 구독 로직은 진짜 datasource 것을 쓴다.
mixin FakeStompSocket on BaseStompDatasource {
  final connections = StreamController<StompConnectionState>.broadcast();
  StompConnectionState connection = StompConnectionState.disconnected;
  RecordingStompClient client = RecordingStompClient();

  /// false면 연결 시도가 와도 연결하지 않는다 — 끊긴 상태를 유지하는 시나리오용.
  bool acceptConnect = true;
  int connectCount = 0;

  @override
  StompConnectionState get currentState => connection;

  @override
  Stream<StompConnectionState> get onConnectionState => connections.stream;

  @override
  StompClient? get stompClient => client;

  @override
  void connect(String wsUrl, String accessToken) {
    connectCount++;
    if (acceptConnect) emit(StompConnectionState.connected);
  }

  void emit(StompConnectionState value) {
    connection = value;
    connections.add(value);
    if (value == StompConnectionState.connected) {
      // 새 연결은 구독이 하나도 없는 상태에서 시작한다
      client = RecordingStompClient();
      onConnected();
    }
  }
}
