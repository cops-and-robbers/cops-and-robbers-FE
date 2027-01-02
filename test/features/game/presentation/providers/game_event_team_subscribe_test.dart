import 'dart:async';

import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/core/constants/game_team.dart';
import 'package:cops_and_robbers/features/auth/presentation/providers/token_provider.dart';
import 'package:cops_and_robbers/features/game/data/datasources/game_event_stomp_datasource.dart';
import 'package:cops_and_robbers/features/game/data/models/wanted_round_model.dart';
import 'package:cops_and_robbers/features/game/presentation/providers/game_event_provider.dart';
import 'package:cops_and_robbers/features/session/presentation/providers/game_participant_provider.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/fake_stomp_socket.dart';

class _GameSocket extends GameEventStompDatasource with FakeStompSocket {}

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

/// 게임 소켓이 내 팀·판에 맞는 핑 채널을 듣는지 — 서버로 나가는 구독 주소로 본다.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _GameSocket socket;
  late _Tokens tokens;
  late ProviderContainer container;
  late GameEventNotifier game;

  setUp(() {
    dotenv.loadFromString(envString: 'API_BASE_URL=http://localhost:8080');
    socket = _GameSocket();
    tokens = _Tokens();
    container = ProviderContainer(
      overrides: [
        gameEventStompDatasourceProvider.overrideWithValue(socket),
        tokenProviderProvider.overrideWithValue(tokens),
      ],
    );
    addTearDown(socket.dispose);
    addTearDown(container.dispose);
    container.listen(gameEventProvider, (_, _) {});
    game = container.read(gameEventProvider.notifier);
  });

  void joinAs(String team, GameMode mode) => container
      .read(gameParticipantProvider.notifier)
      .setGameInfo(
        gameId: 1,
        participantId: 5,
        nickname: '민수',
        team: team,
        gameMode: mode,
      );

  WantedRoundModel round(int number, {required int wanted}) => WantedRoundModel(
    wantedRound: number,
    roundNumber: number,
    totalRounds: 5,
    runner: WantedRunner(participantId: wanted),
    startedAt: '2026-12-31T12:00:00Z',
  );

  test('robber_listens_to_robber_pings_when_classic_game_connects', () async {
    joinAs(GameTeam.robber, GameMode.copsAndRobbers);

    await game.connectAndSubscribe(1, team: 'robber');

    expect(socket.client.active, [
      '/subscribe/game/1/system',
      '/subscribe/game/1/ping/runner',
    ]);
  });

  // 소켓을 열려고 토큰을 읽는 사이 명단이 와서 감염된 걸 알았다. 이제 좀비 핑을 들어야 한다
  test(
    'ping_follows_new_team_when_role_changes_while_waiting_for_token',
    () async {
      joinAs(GameTeam.robber, GameMode.zombie);
      tokens.gate = Completer<void>();
      final connecting = game.connectAndSubscribe(1, team: 'robber');
      game.adoptTeam(GameTeam.police);

      tokens.gate!.complete();
      await connecting;

      expect(socket.client.active, [
        '/subscribe/game/1/system',
        '/subscribe/game/1/ping/chaser',
      ]);
    },
  );

  // 토큰을 읽는 사이 게임에서 나갔다
  test('socket_stays_closed_when_i_leave_while_waiting_for_token', () async {
    joinAs(GameTeam.robber, GameMode.copsAndRobbers);
    tokens.gate = Completer<void>();
    final connecting = game.connectAndSubscribe(1, team: 'robber');
    game.disconnect();

    tokens.gate!.complete();
    await connecting;

    expect(socket.connectCount, 0);
  });

  // 몇 판인지 모르면 핑 주소를 만들 수 없다. 판 시작 알림이 오는 시스템 채널만 듣는다
  test('no_ping_channel_is_open_when_wanted_round_is_unknown', () async {
    joinAs(GameTeam.police, GameMode.wanted);

    await game.connectAndSubscribe(1, team: 'police');

    expect(socket.client.active, ['/subscribe/game/1/system']);
  });

  test('ping_moves_to_new_round_when_sheriff_stays_sheriff', () async {
    joinAs(GameTeam.police, GameMode.wanted);
    game.applyWantedRound(round(1, wanted: 11));
    await game.connectAndSubscribe(1, team: 'police');

    game
      ..applyWantedRound(round(2, wanted: 12))
      ..resubscribeRoundChannels();

    expect(socket.client.active, [
      '/subscribe/game/1/system',
      '/subscribe/game/1/round/2/ping/chaser',
      '/subscribe/game/1/round/2/location/chaser',
    ]);
  });

  // 끊긴 사이 2판이 됐고 나는 그대로 보안관이다
  test('sheriff_positions_follow_the_current_round_when_reconnected', () async {
    joinAs(GameTeam.police, GameMode.wanted);
    game.applyWantedRound(round(1, wanted: 11));
    await game.connectAndSubscribe(1, team: 'police');
    socket.emit(StompConnectionState.disconnected);

    game.applyWantedRound(round(2, wanted: 12));
    await game.manualReconnect();

    expect(
      socket.client.active,
      contains('/subscribe/game/1/round/2/location/chaser'),
    );
    expect(
      socket.client.active,
      isNot(contains('/subscribe/game/1/round/1/location/chaser')),
    );
  });

  // 끊긴 사이 2판 수배범이 됐다. 다시 붙을 때 보안관 핑이 살아나면 안 된다
  test(
    'wanted_hears_no_sheriff_pings_when_role_changed_while_offline',
    () async {
      joinAs(GameTeam.police, GameMode.wanted);
      game.applyWantedRound(round(1, wanted: 11));
      await game.connectAndSubscribe(1, team: 'police');
      socket.emit(StompConnectionState.disconnected);

      game
        ..applyWantedRound(round(2, wanted: 5))
        ..adoptTeam(GameTeam.robber)
        ..resubscribeRoundChannels();
      await game.manualReconnect();

      expect(socket.client.active, [
        '/subscribe/game/1/system',
        '/subscribe/game/1/round/2/ping/runner',
      ]);
    },
  );
}
