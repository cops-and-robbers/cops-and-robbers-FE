import 'dart:async';

import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/core/constants/ticket_policy.dart';
import 'package:cops_and_robbers/core/services/ads/rewarded_ad_service.dart';
import 'package:cops_and_robbers/core/widgets/buttons/app_button.dart';
import 'package:cops_and_robbers/core/widgets/dialogs/app_dialog.dart';
import 'package:cops_and_robbers/features/game/data/datasources/game_system_api_datasource.dart';
import 'package:cops_and_robbers/features/game/presentation/providers/game_event_provider.dart';
import 'package:cops_and_robbers/features/lobby/data/models/lobby_event_dto.dart';
import 'package:cops_and_robbers/features/lobby/presentation/providers/lobby_provider.dart';
import 'package:cops_and_robbers/features/purchase/data/datasources/purchase_remote_datasource.dart';
import 'package:cops_and_robbers/features/purchase/data/models/purchase_models.dart';
import 'package:cops_and_robbers/features/purchase/presentation/providers/purchase_provider.dart';
import 'package:cops_and_robbers/features/session/data/datasources/session_remote_datasource.dart';
import 'package:cops_and_robbers/features/session/data/models/game_settings_response.dart';
import 'package:cops_and_robbers/features/session/data/models/lobby_info_response.dart';
import 'package:cops_and_robbers/features/session/presentation/pages/waiting_room_page.dart';
import 'package:cops_and_robbers/features/session/presentation/providers/session_provider.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'creation_flow_fakes.dart';

/// STOMP 경계만 대체한다. 서버 이벤트는 테스트가 [emit]으로 보낸다.
class _FakeLobby extends LobbyNotifier {
  @override
  LobbyState build() => const LobbyState();

  @override
  Future<void> connectAndSubscribe({
    required int gameId,
    void Function(LobbyEventDto event)? onGameStart,
  }) async {
    _onGameStart = onGameStart;
    state = state.copyWith(connectionState: StompConnectionState.connected);
  }

  void Function(LobbyEventDto event)? _onGameStart;

  void emit(String type, [Map<String, dynamic> data = const {}]) {
    final event = LobbyEventDto(
      eventId: '$type-$data',
      gameId: 7,
      type: type,
      timestamp: '2026-12-30T19:00:00+09:00',
      data: data,
    );
    state = state.copyWith(lastEvent: event);
    if (type == LobbyEventType.gameStart) _onGameStart?.call(event);
  }

  @override
  void disconnectLobby() {}
}

/// HTTP 경계. 방 하나의 서버 상태를 들고 시작 요청을 직접 판정한다.
class _Server implements SessionRemoteDataSource, PurchaseRemoteDataSource {
  TicketPolicy? policy = TicketPolicy.ad;

  /// 티켓이 없는 참가자
  Set<int> missing = {};
  int myAdTickets = 0;

  /// 맛보기 티켓이 있는 참가자
  Set<int> trials = {};
  int roundMinutes = 30;

  /// 서버가 시작 요청을 받을 때 쓰는 정책. 앱이 아는 값과 다를 수 있다
  bool hostHasPremium = false;
  bool ignoresWaiver = false;
  int startRequests = 0;

  /// 시작 요청마다 앱이 고른 티켓. 고르지 않았으면 null
  final requestedTickets = <Object?>[];
  bool started = false;
  final waivers = <Object?>[];

  /// 앞으로 실패할 대기방 조회 횟수
  int lobbyFailures = 0;

  /// 대기방 설정 응답을 늦춘다
  Completer<void>? settingsGate;
  Completer<LoadedRewarded?>? adLoading;

  int players = 5;
  int me = 11;
  bool allPolice = false;

  @override
  Future<LobbyInfoResponse> fetchLobbyInfo(int gameId) async {
    if (lobbyFailures > 0) {
      lobbyFailures--;
      throw DioException.connectionError(
        requestOptions: RequestOptions(path: '/api/games/7/lobby'),
        reason: 'offline',
      );
    }
    return LobbyInfoResponse(
      myParticipantId: me,
      hostParticipantId: 11,
      ticketPolicy: policy ?? TicketPolicy.none,
      participants: [
        for (var id = 11; id < 11 + players; id++)
          LobbyParticipantInfo(
            participantId: id,
            nickname: 'p$id',
            team: id == 11 || allPolice ? 'POLICE' : 'ROBBER',
            ticketReady: policy == null ? null : !missing.contains(id),
            trialReady: policy == null ? null : trials.contains(id),
          ),
      ],
    );
  }

  @override
  Future<AccountTokenResponseModel> getAccountToken() async =>
      const AccountTokenResponseModel(accountToken: 'token-1');

  @override
  Future<void> startGame(int gameId, Map<String, dynamic> body) async {
    startRequests++;
    requestedTickets.add(body['ticketType']);
    final blocked = switch ((policy, body['ticketType'])) {
      (null || TicketPolicy.none, _) => false,
      (_, 'TRIAL') => !trials.containsAll([
        for (var id = 11; id < 11 + players; id++) id,
      ]),
      (_, 'PREMIUM') => !hostHasPremium,
      (TicketPolicy.ad, _) => missing.isNotEmpty,
      (TicketPolicy.premium, _) =>
        !hostHasPremium && (waivers.isEmpty || ignoresWaiver),
    };
    if (!blocked) {
      started = true;
      return;
    }
    final request = RequestOptions(path: '/api/games/7/lobby/start');
    throw DioException(
      requestOptions: request,
      type: DioExceptionType.badResponse,
      response: Response(
        requestOptions: request,
        statusCode: 409,
        data: <String, dynamic>{
          'errorCode': 'TICKET_REQUIRED',
          'title': '',
          'status': 409,
          'detail': '',
          'instance': '',
          'participantIds': missing.toList(),
        },
      ),
    );
  }

  @override
  Future<void> requestTicketWaiver(
    int gameId,
    Map<String, dynamic> body,
  ) async => waivers.add(body['reason']);

  @override
  Future<TicketCountResponseModel> getTicketCount() async =>
      TicketCountResponseModel(
        count: hostHasPremium ? 1 : 0,
        adCount: myAdTickets,
      );

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

/// 시작 뒤 팀 응답이 아직 오지 않은 서버
class _PendingGameState extends Fake implements GameSystemApi {
  @override
  Future<GameStateModel> getGameState(int gameId) =>
      Completer<GameStateModel>().future;
}

/// 광고 SDK 경계
class _Ad implements LoadedRewarded {
  int shown = 0;

  @override
  Future<RewardedAdResult> show() async {
    shown++;
    return RewardedAdResult.dismissed;
  }

  @override
  void dispose() {}
}

const _everyone = {11, 12, 13, 14, 15};

void main() {
  setUpAll(loadAppFonts);

  late _Server server;
  setUp(() => server = _Server());

  testWidgets('start_unlocks_when_the_last_player_gets_a_ticket', (
    tester,
  ) async {
    server.missing = {13};
    final lobby = await _pumpRoom(tester, server);
    expect(find.text('티켓 없음'), findsOneWidget);
    expect(find.text('1명이 티켓이 없어요'), findsOneWidget);
    expect(_startEnabled(tester), isFalse);

    server.missing = {};
    lobby.emit(LobbyEventType.ticketUpdated, {
      'participantId': 13,
      'ticketReady': true,
    });
    await _settle(tester);

    expect(find.text('티켓 없음'), findsNothing);
    expect(find.text('1명이 티켓이 없어요'), findsNothing);
    expect(_startEnabled(tester), isTrue);
  });

  testWidgets('guest_is_offered_an_ad_when_they_have_no_ticket', (
    tester,
  ) async {
    server
      ..me = 13
      ..missing = {13, 14};
    await _pumpRoom(tester, server);

    expect(_adButtonEnabled(tester, '광고 보고 티켓 1장 받기'), isTrue);
    expect(find.text('티켓 1장이 있으면 게임할 수 있어요'), findsOneWidget);
    expect(find.text('2명이 티켓이 없어요'), findsNothing, reason: '방장에게만');
  });

  testWidgets('ad_button_is_off_when_player_already_has_five_tickets', (
    tester,
  ) async {
    server.myAdTickets = 5;
    await _pumpRoom(tester, server);

    expect(find.text('내 티켓 5장'), findsOneWidget);
    expect(_adButtonEnabled(tester, '티켓을 5장까지 모았어요'), isFalse);
  });

  testWidgets('my_ticket_count_is_updated_when_a_late_ticket_arrives', (
    tester,
  ) async {
    server.myAdTickets = 1;
    final lobby = await _pumpRoom(tester, server);
    expect(find.text('내 티켓 1장'), findsOneWidget);

    server.myAdTickets = 2;
    lobby.emit(LobbyEventType.ticketUpdated, {
      'participantId': 11,
      'ticketReady': true,
    });
    await _settle(tester);

    expect(find.text('내 티켓 2장'), findsOneWidget);
  });

  // 처음부터 통과하는 회귀 방지 테스트: 지금 운영 서버는 티켓 값을 보내지 않는다
  testWidgets('room_looks_the_same_as_before_when_server_knows_no_tickets', (
    tester,
  ) async {
    server.policy = null;
    await _pumpRoom(tester, server);

    expect(find.textContaining('티켓'), findsNothing);
    expect(_startEnabled(tester), isTrue);
  });

  testWidgets('ticket_marks_follow_the_zone_when_host_moves_it', (
    tester,
  ) async {
    server
      ..policy = TicketPolicy.premium
      ..missing = {13};
    final lobby = await _pumpRoom(tester, server);
    expect(find.text('티켓 없음'), findsNothing);
    expect(_startEnabled(tester), isTrue);

    server.policy = TicketPolicy.ad;
    lobby.emit(LobbyEventType.areaUpdated);
    await _settle(tester);
    expect(find.text('티켓 없음'), findsOneWidget);
    expect(_startEnabled(tester), isFalse);

    server.policy = TicketPolicy.premium;
    lobby.emit(LobbyEventType.modeUpdated);
    await _settle(tester);
    expect(find.text('티켓 없음'), findsNothing);
    expect(_startEnabled(tester), isTrue);
  });

  testWidgets('host_sees_no_ticket_reason_when_only_teams_are_unbalanced', (
    tester,
  ) async {
    server.allPolice = true;
    await _pumpRoom(tester, server);

    expect(_startEnabled(tester), isFalse);
    expect(find.textContaining('명이 티켓이 없어요'), findsNothing);
  });

  testWidgets('zombie_room_marks_players_when_they_have_no_ticket', (
    tester,
  ) async {
    server.missing = {12, 13};
    await _pumpRoom(tester, server, mode: GameMode.zombie);

    expect(find.text('티켓 없음'), findsNWidgets(2));
    expect(find.text('2명이 티켓이 없어요'), findsOneWidget);
  });

  // 방장이 구역을 해외로 옮긴 순간 이 폰의 연결이 잠깐 끊겼다
  testWidgets('room_follows_the_new_zone_when_first_refresh_fails', (
    tester,
  ) async {
    server.missing = {13};
    final lobby = await _pumpRoom(tester, server);

    server
      ..policy = TicketPolicy.premium
      ..lobbyFailures = 2;
    lobby.emit(LobbyEventType.areaUpdated);
    await _settle(tester);
    expect(_startEnabled(tester), isFalse);
    await tester.pump(const Duration(seconds: 10));
    await _settle(tester);

    expect(find.text('티켓 없음'), findsNothing);
    expect(_startEnabled(tester), isTrue);
  });

  // 들어오는 중 설정 응답이 늦는 사이 방장이 구역을 옮겼다
  testWidgets('room_follows_the_new_zone_when_host_moves_it_during_entry', (
    tester,
  ) async {
    server
      ..missing = {13}
      ..settingsGate = Completer<void>();
    final lobby = await _pumpRoom(tester, server);

    server.policy = TicketPolicy.premium;
    lobby.emit(LobbyEventType.areaUpdated);
    await _settle(tester);
    server.settingsGate!.complete();
    await _settle(tester);

    expect(find.text('티켓 없음'), findsNothing);
    expect(_startEnabled(tester), isTrue);
  });

  // 들어오는 중 설정 응답이 늦는 사이 마지막 사람이 티켓을 받았다
  testWidgets('start_unlocks_when_a_ticket_arrives_during_entry', (
    tester,
  ) async {
    server
      ..missing = {13}
      ..settingsGate = Completer<void>();
    final lobby = await _pumpRoom(tester, server);

    server.missing = {};
    lobby.emit(LobbyEventType.ticketUpdated, {
      'participantId': 13,
      'ticketReady': true,
    });
    server.settingsGate!.complete();
    await _settle(tester);

    expect(_startEnabled(tester), isTrue);
  });

  for (final (name, cover, shown) in [
    ('shown_when_player_waits_in_the_room', (_, _) {}, 1),
    (
      'not_shown_when_another_screen_covers_the_room',
      (WidgetTester tester, _FakeLobby _) => showDialog<void>(
        context: tester.element(find.byType(WaitingRoomPage)),
        builder: (_) => const Text('강퇴 안내'),
      ),
      0,
    ),
    (
      // 좀비 방은 시작 신호 뒤에도 팀을 받는 동안 대기방이 남아 있다
      'not_shown_when_game_start_signal_already_came',
      (WidgetTester _, _FakeLobby lobby) =>
          lobby.emit(LobbyEventType.gameStart),
      0,
    ),
  ]) {
    testWidgets('ad_is_$name', (tester) async {
      final ad = _Ad();
      server.adLoading = Completer();
      final lobby = await _pumpRoom(tester, server, mode: GameMode.zombie);
      await tester.tap(find.text('광고 보고 티켓 1장 받기'));
      await _settle(tester);
      expect(find.text('광고 불러오는 중'), findsOneWidget);

      cover(tester, lobby);
      await _settle(tester);
      server.adLoading!.complete(ad);
      await _settle(tester);

      expect(ad.shown, shown);
      expect(server.waivers, isEmpty);
    });
  }

  // 방에 들어온 뒤 운영자가 티켓 차감을 켰다. 앱은 아직 티켓이 필요 없는 방으로 안다
  testWidgets('host_sees_who_is_missing_when_server_rejects_a_stale_start', (
    tester,
  ) async {
    server.policy = null;
    await _pumpRoom(tester, server);
    server
      ..policy = TicketPolicy.ad
      ..missing = {13};

    await _start(tester);

    expect(find.text('티켓이 필요해요'), findsOneWidget);
    expect(find.text('티켓 없음'), findsOneWidget);
    expect(server.waivers, isEmpty);
    expect(server.started, isFalse);
  });

  testWidgets('room_abroad_starts_when_host_cannot_buy_a_ticket_yet', (
    tester,
  ) async {
    server.policy = TicketPolicy.premium;
    await _pumpRoom(tester, server);

    await _start(tester);

    expect(server.started, isTrue);
    expect(server.waivers, ['STORE_NOT_READY']);
  });

  testWidgets('host_keeps_the_pass_unused_when_they_own_a_premium_ticket', (
    tester,
  ) async {
    server
      ..policy = TicketPolicy.premium
      ..hostHasPremium = true;
    await _pumpRoom(tester, server);

    await _start(tester);

    expect(server.started, isTrue);
    expect(server.waivers, isEmpty);
  });

  testWidgets('host_can_try_again_when_server_keeps_rejecting_abroad', (
    tester,
  ) async {
    server
      ..policy = TicketPolicy.premium
      ..ignoresWaiver = true;
    await _pumpRoom(tester, server);

    await _start(tester);

    expect(server.started, isFalse);
    expect(server.startRequests, 2);
    expect(_startEnabled(tester), isTrue);
  });

  // 앱을 처음 깐 친구들끼리 모였다. 광고를 본 사람은 없지만 모두 맛보기가 있다
  testWidgets('first_time_group_starts_a_trial_when_everyone_has_one', (
    tester,
  ) async {
    server
      ..missing = _everyone
      ..trials = _everyone;
    await _pumpRoom(tester, server);
    expect(find.text('티켓 없음'), findsNothing, reason: '시작을 막는 사람이 없다');
    expect(find.text('모두 맛보기 티켓이 있어 10분 게임을 할 수 있어요'), findsOneWidget);
    expect(find.text('티켓 1장이 있으면 게임할 수 있어요'), findsNothing);
    expect(_startEnabled(tester), isTrue);

    await tester.tap(find.text('게임 시작'));
    await _settle(tester);
    expect(find.text('모두 맛보기 티켓 1장씩 쓰고 10분 게임해요'), findsOneWidget);
    expect(find.text('광고 티켓'), findsNothing, reason: '고를 것이 하나뿐');

    await _confirmStart(tester);
    expect(server.requestedTickets, ['TRIAL']);
    expect(server.started, isTrue);
  });

  // 친구 한 명이 지난주 다른 방에서 맛보기를 썼다
  testWidgets('trial_is_off_for_the_room_when_one_friend_already_used_theirs', (
    tester,
  ) async {
    server
      ..missing = {13}
      ..trials = {11, 12, 13, 14};
    await _pumpRoom(tester, server);

    expect(_startEnabled(tester), isFalse);
    expect(find.text('티켓 없음'), findsOneWidget);
    expect(find.text('1명이 티켓이 없어요'), findsOneWidget);
    expect(find.textContaining('맛보기'), findsNothing);
  });

  testWidgets('host_sees_why_trial_is_off_when_friends_have_none', (
    tester,
  ) async {
    server.trials = {11, 12, 13};
    await _pumpRoom(tester, server);

    await tester.tap(find.text('게임 시작'));
    await _settle(tester);
    expect(find.text('2명이 맛보기 티켓이 없어요'), findsOneWidget);
    await tester.tap(find.text('맛보기 티켓'));
    await _settle(tester);
    await _confirmStart(tester);

    expect(server.requestedTickets, ['AD']);
  });

  testWidgets('host_sees_no_trial_row_when_they_already_used_theirs', (
    tester,
  ) async {
    server.trials = {12, 13, 14, 15};
    await _pumpRoom(tester, server);

    await tester.tap(find.text('게임 시작'));
    await _settle(tester);

    expect(find.textContaining('맛보기'), findsNothing);
  });

  testWidgets('trial_says_seven_minutes_when_the_room_is_set_to_seven', (
    tester,
  ) async {
    server
      ..trials = _everyone
      ..roundMinutes = 7;
    await _pumpRoom(tester, server);

    expect(find.text('모두 맛보기 티켓이 있어 7분 게임을 할 수 있어요'), findsOneWidget);
    await tester.tap(find.text('게임 시작'));
    await _settle(tester);
    expect(find.text('참가자마다 1장씩 쓰고 7분 동안 게임해요'), findsOneWidget);
  });

  // 확인창을 보는 사이 맛보기를 이미 쓴 친구가 들어왔다
  testWidgets('picked_trial_is_dropped_when_a_friend_without_one_joins', (
    tester,
  ) async {
    server.trials = _everyone;
    final lobby = await _pumpRoom(tester, server);
    await tester.tap(find.text('게임 시작'));
    await _settle(tester);
    await tester.tap(find.text('맛보기 티켓'));
    await _settle(tester);

    lobby.emit(LobbyEventType.enter, {
      'newParticipant': {
        'participantId': 16,
        'nickname': 'p16',
        'team': 'ROBBER',
        'ticketReady': true,
        'trialReady': false,
      },
    });
    await _settle(tester);
    expect(find.text('1명이 맛보기 티켓이 없어요'), findsOneWidget);
    await _confirmStart(tester);

    expect(server.requestedTickets, ['AD']);
  });

  testWidgets('ad_ticket_is_used_when_host_picks_nothing_else', (tester) async {
    server
      ..myAdTickets = 1
      ..trials = _everyone;
    await _pumpRoom(tester, server);

    await _start(tester);

    expect(server.requestedTickets, ['AD']);
  });

  testWidgets('trial_is_kept_when_host_only_sees_the_choice_and_closes', (
    tester,
  ) async {
    server.trials = _everyone;
    await _pumpRoom(tester, server);

    await tester.tap(find.text('게임 시작'));
    await _settle(tester);
    await tester.tap(find.text('맛보기 티켓'));
    await _settle(tester);
    await tester.tap(find.text('닫기'));
    await _settle(tester);

    expect(server.startRequests, 0);
  });

  testWidgets('trial_is_used_when_host_picks_it_over_the_ad_ticket', (
    tester,
  ) async {
    server.trials = _everyone;
    await _pumpRoom(tester, server);

    await tester.tap(find.text('게임 시작'));
    await _settle(tester);
    await tester.tap(find.text('맛보기 티켓'));
    await _settle(tester);
    await _confirmStart(tester);

    expect(server.requestedTickets, ['TRIAL']);
  });

  testWidgets('premium_is_picked_first_when_ad_tickets_cannot_be_used', (
    tester,
  ) async {
    server
      ..missing = {13, 14}
      ..hostHasPremium = true
      ..trials = _everyone;
    await _pumpRoom(tester, server);

    await tester.tap(find.text('게임 시작'));
    await _settle(tester);
    final dialog = find.byType(AppDialog);
    expect(
      find.descendant(of: dialog, matching: find.text('2명이 티켓이 없어요')),
      findsOneWidget,
    );
    await tester.tap(find.text('광고 티켓'));
    await _settle(tester);
    await _confirmStart(tester);

    expect(server.requestedTickets, ['PREMIUM']);
  });

  // 확인창을 보는 사이 티켓을 다 쓴 친구가 들어왔다
  testWidgets(
    'choice_moves_off_the_ad_ticket_when_a_friend_without_one_joins',
    (tester) async {
      server.trials = _everyone;
      final lobby = await _pumpRoom(tester, server);
      await tester.tap(find.text('게임 시작'));
      await _settle(tester);
      expect(find.text('광고 티켓'), findsOneWidget);

      server.missing = {13};
      lobby.emit(LobbyEventType.ticketUpdated, {
        'participantId': 13,
        'ticketReady': false,
      });
      await _settle(tester);
      expect(
        find.descendant(
          of: find.byType(AppDialog),
          matching: find.text('1명이 티켓이 없어요'),
        ),
        findsOneWidget,
      );
      await _confirmStart(tester);

      expect(server.requestedTickets, ['TRIAL']);
    },
  );

  // 1차 출시 때 해외 방은 티켓 없이 원래 시간대로 한다
  testWidgets('trial_is_hidden_when_the_room_needs_no_ticket', (tester) async {
    server
      ..policy = TicketPolicy.none
      ..trials = _everyone;
    await _pumpRoom(tester, server);

    await tester.tap(find.text('게임 시작'));
    await _settle(tester);
    expect(find.textContaining('맛보기'), findsNothing);
    await _confirmStart(tester);

    expect(server.requestedTickets, [null]);
    expect(server.started, isTrue);
  });

  // 다른 폰에서 맛보기를 이미 썼는데 이 폰은 아직 1장으로 안다
  testWidgets('start_turns_off_when_the_trial_was_already_used', (
    tester,
  ) async {
    server
      ..missing = {13}
      ..trials = _everyone;
    await _pumpRoom(tester, server);
    server.trials = {};

    await _start(tester);

    expect(server.started, isFalse);
    expect(server.waivers, isEmpty);
    expect(find.text('티켓이 필요해요'), findsOneWidget);
    expect(_startEnabled(tester), isFalse);
  });

  // 광고 티켓을 고른 뒤 프리미엄만 남았다. 산 티켓을 말없이 쓰면 안 된다
  testWidgets('host_sees_premium_is_next_when_the_picked_ad_ticket_is_gone', (
    tester,
  ) async {
    server.hostHasPremium = true;
    final lobby = await _pumpRoom(tester, server);
    await tester.tap(find.text('게임 시작'));
    await _settle(tester);
    await tester.tap(find.text('광고 티켓'));
    await _settle(tester);

    server.missing = {13};
    lobby.emit(LobbyEventType.ticketUpdated, {
      'participantId': 13,
      'ticketReady': false,
    });
    await _settle(tester);

    expect(find.text('프리미엄 티켓'), findsOneWidget);
  });

  // 방장이 광고 티켓을 직접 고른 뒤 티켓 없는 친구가 들어왔다
  testWidgets('picked_ad_ticket_is_dropped_when_it_can_no_longer_be_used', (
    tester,
  ) async {
    server.trials = _everyone;
    final lobby = await _pumpRoom(tester, server);
    await tester.tap(find.text('게임 시작'));
    await _settle(tester);
    await tester.tap(find.text('광고 티켓'));
    await _settle(tester);

    server.missing = {13};
    lobby.emit(LobbyEventType.ticketUpdated, {
      'participantId': 13,
      'ticketReady': false,
    });
    await _settle(tester);
    await _confirmStart(tester);

    expect(server.requestedTickets, ['TRIAL']);
  });

  // 해외 방에서 맛보기를 골랐는데 다른 폰에서 이미 썼다. 티켓 없이 통과시키지 않는다
  testWidgets('room_abroad_gets_no_free_pass_when_the_picked_trial_is_gone', (
    tester,
  ) async {
    server
      ..policy = TicketPolicy.premium
      ..trials = _everyone;
    await _pumpRoom(tester, server);
    server.trials = {};

    await _start(tester);

    expect(server.requestedTickets, ['TRIAL']);
    expect(server.waivers, isEmpty);
    expect(server.started, isFalse);
  });

  // 맛보기로 할 수 있어도 광고를 보면 장수가 늘어난 것이 보여야 한다
  testWidgets('ad_ticket_count_stays_visible_when_the_room_can_use_trials', (
    tester,
  ) async {
    server
      ..myAdTickets = 2
      ..trials = _everyone;
    await _pumpRoom(tester, server);

    expect(find.text('내 티켓 2장'), findsOneWidget);
    expect(find.text('모두 맛보기 티켓이 있어 10분 게임을 할 수 있어요'), findsOneWidget);
  });

  // 방장이 고르면 참가자의 맛보기도 줄어드니 참가자도 미리 알아야 한다
  testWidgets('guest_is_told_about_the_trial_when_everyone_has_one', (
    tester,
  ) async {
    server
      ..me = 13
      ..missing = {13}
      ..trials = _everyone;
    await _pumpRoom(tester, server);

    expect(find.text('모두 맛보기 티켓이 있어 10분 게임을 할 수 있어요'), findsOneWidget);
    expect(_adButtonEnabled(tester, '광고 보고 티켓 1장 받기'), isTrue);
  });
}

AppButton _button(WidgetTester tester, String text) =>
    tester.widget<AppButton>(find.widgetWithText(AppButton, text));

bool _startEnabled(WidgetTester tester) =>
    _button(tester, '게임 시작').onPressed != null;

bool _adButtonEnabled(WidgetTester tester, String text) =>
    _button(tester, text).onPressed != null;

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 20; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

/// 시작 버튼을 누르고 확인창에서 다시 "게임 시작"을 누른다
Future<void> _start(WidgetTester tester) async {
  await tester.tap(find.text('게임 시작'));
  await _settle(tester);
  await _confirmStart(tester);
}

/// 열린 확인창에서 "게임 시작"을 누른다
Future<void> _confirmStart(WidgetTester tester) async {
  await tester.tap(find.text('게임 시작').last);
  for (var i = 0; i < 5; i++) {
    await _settle(tester);
  }
}

Future<_FakeLobby> _pumpRoom(
  WidgetTester tester,
  _Server server, {
  GameMode mode = GameMode.copsAndRobbers,
}) async {
  SharedPreferences.setMockInitialValues({
    'tutorial_seen_zombie': true,
    'tutorial_seen_classic': true,
    'tutorial_seen_tag': true,
  });
  final oldLocation = GeolocatorPlatform.instance;
  GeolocatorPlatform.instance = FakeLocation();
  addTearDown(() => GeolocatorPlatform.instance = oldLocation);
  tester.view.physicalSize = const Size(393, 852) * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  final lobby = _FakeLobby();
  final container = ProviderContainer(
    retry: (_, _) => null, // 앱(main.dart)과 같이 자동 재시도를 끈다
    overrides: [
      lobbyProvider.overrideWith(() => lobby),
      sessionRemoteDataSourceProvider.overrideWithValue(server),
      purchaseRemoteDataSourceProvider.overrideWithValue(server),
      gameSystemApiProvider.overrideWithValue(_PendingGameState()),
      fetchGameSettingsProvider(7).overrideWith((ref) async {
        await server.settingsGate?.future;
        return GameSettingsResponse(
          roundDurationMinutes: server.roundMinutes,
          locationRevealIntervalMinutes: 5,
          policeWaitMinutes: 5,
          maxParticipants: 30,
          gameMode: mode,
          startChaserCount: 1,
        );
      }),
      rewardedAdServiceProvider.overrideWithValue(
        RewardedAdService(
          isAdsEnabled: () => true,
          ensureInitialized: () async => true,
          loader: (_, _) => server.adLoading!.future,
        ),
      ),
    ],
  );
  addTearDown(container.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: ScreenUtilInit(
        designSize: const Size(393, 852),
        builder: (_, _) => MaterialApp(
          home: const WaitingRoomPage(sessionId: '7'),
          locale: const Locale('ko'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    ),
  );
  await _settle(tester);
  return lobby;
}
