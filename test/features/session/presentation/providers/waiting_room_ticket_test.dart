import 'dart:async';

import 'package:cops_and_robbers/core/constants/game_team.dart';
import 'package:cops_and_robbers/core/constants/ticket_policy.dart';
import 'package:cops_and_robbers/features/lobby/data/models/lobby_event_dto.dart';
import 'package:cops_and_robbers/features/session/data/datasources/session_remote_datasource.dart';
import 'package:cops_and_robbers/features/session/data/models/lobby_info_response.dart';
import 'package:cops_and_robbers/features/session/presentation/providers/game_participant_provider.dart';
import 'package:cops_and_robbers/features/session/presentation/providers/session_provider.dart';
import 'package:cops_and_robbers/features/session/presentation/providers/waiting_room_participants_provider.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// 대기방 조회(HTTP)만 대체한다. 응답 시점은 테스트가 정한다.
class _FakeRemote implements SessionRemoteDataSource {
  final requests = <Completer<LobbyInfoResponse>>[];

  @override
  Future<LobbyInfoResponse> fetchLobbyInfo(int gameId) {
    final request = Completer<LobbyInfoResponse>();
    requests.add(request);
    return request.future;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

LobbyParticipantInfo _player(
  int id, {
  bool? ready = true,
  bool? trial,
  String? team,
}) => LobbyParticipantInfo(
  participantId: id,
  nickname: 'p$id',
  team: team ?? (id == 1 ? GameTeam.police : GameTeam.robber),
  ticketReady: ready,
  trialReady: trial,
);

LobbyInfoResponse _lobby(
  List<LobbyParticipantInfo> players, {
  TicketPolicy policy = TicketPolicy.ad,
}) => LobbyInfoResponse(
  myParticipantId: 1,
  hostParticipantId: 1,
  participants: players,
  ticketPolicy: policy,
);

LobbyEventDto _event(String type, Map<String, dynamic> data) => LobbyEventDto(
  eventId: 'e',
  gameId: 7,
  type: type,
  timestamp: '2026-12-30T19:00:00+09:00',
  data: data,
);

void main() {
  late _FakeRemote remote;
  late ProviderContainer container;

  WaitingRoomParticipants room() =>
      container.read(waitingRoomParticipantsProvider.notifier);
  WaitingRoomParticipantsState state() =>
      container.read(waitingRoomParticipantsProvider);
  bool canStart(TicketPolicy policy) =>
      state().canStart(isEventGame: false, ticketPolicy: policy);

  void enterRoom(List<LobbyParticipantInfo> players) =>
      room().initFromApi(participants: players, hostParticipantId: 1);

  setUp(() {
    remote = _FakeRemote();
    container = ProviderContainer(
      retry: (_, _) => null, // 앱(main.dart)과 같이 자동 재시도를 끈다
      overrides: [sessionRemoteDataSourceProvider.overrideWithValue(remote)],
    );
    addTearDown(container.dispose);
    container.listen(waitingRoomParticipantsProvider, (_, _) {});
    container
        .read(gameParticipantProvider.notifier)
        .setGameInfo(gameId: 7, nickname: 'p1');
  });

  test('host_can_start_when_the_last_player_gets_a_ticket', () {
    enterRoom([
      for (var i = 1; i <= 4; i++) _player(i),
      _player(5, ready: false),
    ]);
    expect(state().missingTicketCount, 1);
    expect(canStart(TicketPolicy.ad), isFalse);

    room().handleLobbyEvent(
      _event(LobbyEventType.ticketUpdated, {
        'participantId': 5,
        'ticketReady': true,
      }),
    );

    expect(state().missingTicketCount, 0);
    expect(canStart(TicketPolicy.ad), isTrue);
  });

  test(
    'missing_tickets_do_not_block_start_when_room_does_not_use_ad_tickets',
    () {
      enterRoom([_player(1, ready: false), _player(2, ready: false)]);

      expect(canStart(TicketPolicy.none), isTrue);
      expect(canStart(TicketPolicy.premium), isTrue);
    },
  );

  test('host_cannot_start_when_everyone_has_tickets_but_all_are_police', () {
    enterRoom([_player(1), _player(2, team: GameTeam.police)]);

    expect(canStart(TicketPolicy.ad), isFalse);
  });

  // TEAM_UPDATE는 참가자 정보를 통째로 싣는데 티켓 값은 없을 수 있다
  test('ticket_state_is_kept_when_player_changes_team', () {
    enterRoom([_player(1), _player(2, ready: false), _player(3)]);

    for (final team in [GameTeam.police, GameTeam.police]) {
      room().handleLobbyEvent(
        _event(LobbyEventType.teamUpdate, {
          'participant': {'participantId': 2, 'nickname': 'p2', 'team': team},
        }),
      );
      expect(state().missingTicketCount, 1);
    }
  });

  // 맛보기를 모르는 서버의 방에서 맛보기를 권하면 시작이 거절된다
  test('trial_counts_as_missing_when_server_does_not_report_it', () {
    enterRoom([_player(1, trial: true), _player(2)]);

    expect(state().missingTrialCount, 1);
  });

  test('trial_state_follows_events_when_they_carry_only_the_trial', () {
    enterRoom([_player(1, trial: true), _player(2, ready: false, trial: true)]);

    room().handleLobbyEvent(
      _event(LobbyEventType.ticketUpdated, {
        'participantId': 2,
        'trialReady': false,
      }),
    );
    expect(state().missingTrialCount, 1);
    expect(state().missingTicketCount, 1, reason: '광고 티켓 값은 그대로');

    room().handleLobbyEvent(
      _event(LobbyEventType.teamUpdate, {
        'participant': {'participantId': 1, 'nickname': 'p1', 'team': 'ROBBER'},
      }),
    );
    expect(state().missingTrialCount, 1, reason: '팀을 바꿔도 맛보기는 남는다');
  });

  test('trial_state_is_read_again_when_tickets_refresh', () async {
    enterRoom([_player(1, trial: true), _player(2, trial: true)]);

    final refreshing = room().refreshTickets(7);
    await pumpEventQueue();
    remote.requests.single.complete(
      _lobby([_player(1, trial: true), _player(2, trial: false)]),
    );
    await refreshing;

    expect(state().missingTrialCount, 1);
  });

  test('new_player_counts_as_missing_when_entering_without_a_ticket', () {
    enterRoom([_player(1), _player(2)]);

    room().handleLobbyEvent(
      _event(LobbyEventType.enter, {
        'ticketPolicy': 'AD',
        'newParticipant': {
          'participantId': 3,
          'nickname': 'p3',
          'team': 'ROBBER',
          'ticketReady': false,
        },
      }),
    );

    expect(state().missingTicketCount, 1);
    expect(
      container.read(gameParticipantProvider)!.ticketPolicy,
      TicketPolicy.ad,
    );
  });

  test(
    'player_who_just_left_does_not_come_back_when_tickets_refresh',
    () async {
      enterRoom([_player(1, ready: false), _player(2)]);

      final refreshing = room().refreshTickets(7);
      await pumpEventQueue();
      room().handleLobbyEvent(
        _event(LobbyEventType.exit, {'exitedParticipantId': 2}),
      );
      remote.requests.single.complete(_lobby([_player(1), _player(2)]));
      await refreshing;

      expect(state().participants, [_player(1)]);
      expect(
        container.read(gameParticipantProvider)!.ticketPolicy,
        TicketPolicy.ad,
      );
    },
  );

  test('ticket_stays_ready_when_an_older_response_arrives_late', () async {
    enterRoom([_player(1), _player(2, ready: false)]);

    final refreshing = room().refreshTickets(7);
    await pumpEventQueue();
    room().handleLobbyEvent(
      _event(LobbyEventType.ticketUpdated, {
        'participantId': 2,
        'ticketReady': true,
      }),
    );
    remote.requests.single.complete(
      _lobby([_player(1), _player(2, ready: false)]),
    );
    await pumpEventQueue();

    expect(state().missingTicketCount, 0);
    expect(remote.requests, hasLength(2), reason: '옛 응답은 버리고 다시 묻는다');
    remote.requests.last.complete(_lobby([_player(1), _player(2)]));
    await refreshing;
    expect(state().missingTicketCount, 0);
  });

  // 구역을 옮긴 직후 새 사람이 들어오며 알려 준 정책을 옛 조회 응답이 되돌리면 안 된다
  test(
    'room_keeps_the_policy_from_a_new_player_when_an_older_reply_lands',
    () async {
      enterRoom([_player(1)]);
      final refreshing = room().refreshTickets(7);
      await pumpEventQueue();

      room().handleLobbyEvent(
        _event(LobbyEventType.enter, {
          'participantId': 2,
          'nickname': 'p2',
          'team': GameTeam.robber,
          'ticketPolicy': 'PREMIUM',
        }),
      );
      remote.requests.first.complete(_lobby([_player(1)]));
      await pumpEventQueue();
      remote.requests.last.complete(
        _lobby([_player(1), _player(2)], policy: TicketPolicy.premium),
      );
      await refreshing;

      expect(
        container.read(gameParticipantProvider)?.ticketPolicy,
        TicketPolicy.premium,
      );
    },
    timeout: const Timeout(Duration(seconds: 10)),
  );

  // 옛 "티켓 없음"을 믿으면 방장이 시작을 누를 수조차 없다. 실제 확인은 서버가 한다
  test(
    'host_can_ask_the_server_to_start_when_ticket_state_stays_unreadable',
    () {
      fakeAsync((async) {
        enterRoom([_player(1), _player(2, ready: false)]);
        container
            .read(gameParticipantProvider.notifier)
            .setTicketPolicy(TicketPolicy.ad);

        unawaited(room().refreshTickets(7));
        for (var i = 0; i < 3; i++) {
          async.elapse(const Duration(seconds: 5));
          remote.requests.last.completeError(StateError('offline'));
        }
        async.flushMicrotasks();

        expect(
          container.read(gameParticipantProvider)?.ticketPolicy,
          TicketPolicy.none,
        );
      });
    },
  );
}
