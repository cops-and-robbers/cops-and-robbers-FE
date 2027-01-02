import 'dart:async';

import 'package:cops_and_robbers/features/auth/presentation/providers/token_provider.dart';
import 'package:cops_and_robbers/features/chat/data/datasources/chat_stomp_datasource.dart';
import 'package:cops_and_robbers/features/chat/presentation/providers/chat_provider.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/fake_stomp_socket.dart';

class _ChatSocket extends ChatStompDatasource with FakeStompSocket {}

/// 저장된 토큰(보안 저장소) 경계. [gate]가 있으면 그때까지 토큰이 늦게 나온다.
class _Tokens implements TokenProvider {
  Completer<void>? gate;

  @override
  Future<String?> getAccessToken() async {
    await gate?.future;
    return 'token';
  }

  @override
  Future<String?> refreshAccessTokenIfNeeded() async => 'token';
}

/// 현상수배 판 전환의 채팅 (#832). 나는 1판 보안관으로 채팅에 붙어 있다.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _ChatSocket socket;
  late _Tokens tokens;
  late ProviderContainer container;
  late ChatNotifier chat;

  setUp(() {
    dotenv.loadFromString(envString: 'API_BASE_URL=http://localhost:8080');
    socket = _ChatSocket();
    tokens = _Tokens();
    container = ProviderContainer(
      overrides: [
        chatStompDatasourceProvider.overrideWithValue(socket),
        tokenProviderProvider.overrideWithValue(tokens),
      ],
    );
    addTearDown(socket.dispose);
    addTearDown(container.dispose);
    container.listen(chatProvider, (_, _) {});
    chat = container.read(chatProvider.notifier);
  });

  Future<void> sheriffRound(int round) =>
      chat.switchRound(gameId: 1, team: 'police', round: round);
  Future<void> wantedRound(int round) =>
      chat.switchRound(gameId: 1, team: null, round: round);

  const roundOne = '/subscribe/game/1/round/1/chat/chaser';

  Map<String, dynamic> message(String text) => {
    'id': text,
    'gameId': 1,
    'sender': {'participantId': 12, 'nickname': '서연', 'team': 'CHASER'},
    'message': text,
    'timestamp': '2026-12-31T12:00:00',
    'scope': 'TEAM',
  };

  test('messages_remain_when_switching_round', () async {
    await sheriffRound(1);
    socket.client.deliver(roundOne, message('놀이터 뒤로 갔어요'));
    await pumpEventQueue();

    await sheriffRound(2);

    expect(container.read(chatProvider).teamScopeMessages.map((m) => m.message), [
      '놀이터 뒤로 갔어요',
    ]);
  });

  // 끊긴 채 1초 뒤 재연결을 기다리던 중 2판이 시작됐다
  test('reconnect_listens_to_new_round_when_round_changed_while_offline', () {
    fakeAsync((async) {
      sheriffRound(1);
      async.flushMicrotasks();
      socket
        ..acceptConnect = false
        ..emit(StompConnectionState.disconnected);
      async.flushMicrotasks();
      sheriffRound(2);
      async.flushMicrotasks();

      socket
        ..acceptConnect = true
        ..emit(StompConnectionState.disconnected);
      async.elapse(const Duration(seconds: 2));

      expect(socket.client.active, [
        '/subscribe/game/1/chat/all',
        '/subscribe/game/1/round/2/chat/chaser',
      ]);
    });
  });

  // 재연결 예약이 걸린 채 수배범이 됐다 — 예약이 보안관 채팅을 되살리면 안 된다
  test('chat_stays_off_when_i_became_wanted_while_reconnecting', () {
    fakeAsync((async) {
      sheriffRound(1);
      async.flushMicrotasks();
      socket.emit(StompConnectionState.disconnected);
      async.flushMicrotasks();
      wantedRound(2);

      async.elapse(const Duration(seconds: 30));

      expect(socket.connectCount, 1);
    });
  });

  // 게임에 막 들어와 토큰을 읽는 사이 2판 수배범이 됐다
  test('chat_stays_off_when_i_became_wanted_while_waiting_for_token', () async {
    tokens.gate = Completer<void>();
    final joining = sheriffRound(1);
    await wantedRound(2);

    tokens.gate!.complete();
    await joining;

    expect(socket.connectCount, 0);
  });

  // 토큰을 읽는 사이 판이 넘어갔다 — 소켓은 하나만 열고 새 판을 듣는다
  test('chat_opens_once_on_new_round_when_round_changed_while_waiting_for_token', () async {
    tokens.gate = Completer<void>();
    final first = sheriffRound(1);
    final second = sheriffRound(2);

    tokens.gate!.complete();
    await Future.wait([first, second]);

    expect(
      (socket.connectCount, socket.client.active.last),
      (1, '/subscribe/game/1/round/2/chat/chaser'),
    );
  });

  // 미리보기가 떠 있는 순간 수배범이 됐다. 다시 보안관이 됐을 때 한 판 지난 말이 새로 뜨면 안 된다
  test('chat_preview_is_dropped_when_i_become_wanted', () async {
    await sheriffRound(1);
    socket.client.deliver(roundOne, message('놀이터 뒤로 갔어요'));
    await pumpEventQueue();
    expect(container.read(chatProvider).lastPreviewMessage, isNotNull);

    await wantedRound(2);

    expect(container.read(chatProvider).lastPreviewMessage, isNull);
  });
}
