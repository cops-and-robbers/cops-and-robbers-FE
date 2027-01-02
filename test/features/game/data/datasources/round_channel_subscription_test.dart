import 'package:cops_and_robbers/features/chat/data/datasources/chat_stomp_datasource.dart';
import 'package:cops_and_robbers/features/game/data/datasources/game_event_stomp_datasource.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/fake_stomp_socket.dart';

class _ChatSocket extends ChatStompDatasource with FakeStompSocket {}

class _GameSocket extends GameEventStompDatasource with FakeStompSocket {}

/// 판별 채널 주소 (#832). 1번 게임에서 서버로 나가는 구독 주소를 그대로 비교한다.
void main() {
  late _ChatSocket chat;
  late _GameSocket game;

  setUp(() {
    chat = _ChatSocket();
    game = _GameSocket();
    addTearDown(chat.dispose);
    addTearDown(game.dispose);
  });

  // 1판도 2판도 보안관이다. 팀이 그대로여도 지난 판 채널에 남으면 아무 소식도 못 듣는다
  test('ping_and_chat_move_to_new_round_path_when_team_is_unchanged', () {
    chat
      ..subscribeChat(1, 'police', round: 1)
      ..emit(StompConnectionState.connected);
    game
      ..subscribeEvents(1, team: 'police', round: 1)
      ..emit(StompConnectionState.connected);

    chat.subscribeChat(1, 'police', round: 2);
    game.resubscribePing('police', round: 2);

    expect(
      [...chat.client.active, ...game.client.active],
      [
        '/subscribe/game/1/chat/all',
        '/subscribe/game/1/round/2/chat/chaser',
        '/subscribe/game/1/system',
        '/subscribe/game/1/round/2/ping/chaser',
      ],
    );
  });

  // 2판 수배범으로 뽑혔다. 보안관들이 어디로 모이는지 듣게 되면 안 된다
  test('runner_subscribes_no_chat_channel_when_round_starts', () {
    chat
      ..subscribeChat(1, 'police', round: 1)
      ..emit(StompConnectionState.connected);
    expect(chat.client.active, isNotEmpty);

    chat.subscribeChat(1, null, round: 2);

    expect(chat.client.active, isEmpty);
  });

  // 지하도에서 끊긴 사이 수배범이 됐다. 다시 붙을 때 옛 구독이 살아나면 안 된다
  test('sheriff_channels_stay_off_when_i_became_wanted_while_disconnected', () {
    chat
      ..subscribeChat(1, 'police', round: 1)
      ..emit(StompConnectionState.connected)
      ..emit(StompConnectionState.disconnected);
    game
      ..subscribeEvents(1, team: 'police', round: 1)
      ..emit(StompConnectionState.connected)
      ..emit(StompConnectionState.disconnected);

    chat.subscribeChat(1, null, round: 2);
    game.resubscribePing('robber', round: 2);
    chat.emit(StompConnectionState.connected);
    game.emit(StompConnectionState.connected);

    expect(
      [...chat.client.active, ...game.client.active],
      ['/subscribe/game/1/system', '/subscribe/game/1/round/2/ping/runner'],
    );
  });

  // 다른 모드의 위치 메시지는 예전 그대로다 — 현상수배만 측정 시각과 지난 시간을 싣는다
  test('location_message_has_timing_fields_only_when_they_are_given', () {
    game
      ..subscribeEvents(1, team: 'police')
      ..emit(StompConnectionState.connected)
      ..publishLocation(1, 37.5, 126.9)
      ..publishLocation(1, 37.5, 126.9, measuredAt: 1000, age: 3);

    expect(game.client.sent, [
      ('/publish/game/1/location', '{"latitude":37.5,"longitude":126.9}'),
      (
        '/publish/game/1/location',
        '{"latitude":37.5,"longitude":126.9,"measuredAt":1000,"age":3}',
      ),
    ]);
  });

  // 판이 없는 경찰과 도둑 방의 주소는 예전 그대로다
  test('paths_have_no_round_when_game_has_no_rounds', () {
    chat
      ..subscribeChat(1, 'police')
      ..emit(StompConnectionState.connected);
    game
      ..subscribeEvents(1, team: 'police')
      ..emit(StompConnectionState.connected);

    expect(
      [...chat.client.active, ...game.client.active],
      [
        '/subscribe/game/1/chat/all',
        '/subscribe/game/1/chat/chaser',
        '/subscribe/game/1/system',
        '/subscribe/game/1/ping/chaser',
      ],
    );
  });
}
