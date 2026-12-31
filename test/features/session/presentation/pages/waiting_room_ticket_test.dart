import 'dart:async';

import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/core/constants/ticket_policy.dart';
import 'package:cops_and_robbers/core/services/ads/rewarded_ad_service.dart';
import 'package:cops_and_robbers/core/widgets/buttons/app_button.dart';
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

  /// 서버가 시작 요청을 받을 때 쓰는 정책. 앱이 아는 값과 다를 수 있다
  bool hostHasPremium = false;
  bool ignoresWaiver = false;
  int startRequests = 0;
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
          ),
      ],
    );
  }

  @override
  Future<AccountTokenResponseModel> getAccountToken() async =>
      const AccountTokenResponseModel(accountToken: 'token-1');

  @override
  Future<void> startGame(int gameId) async {
    startRequests++;
    final blocked = switch (policy) {
      TicketPolicy.ad => missing.isNotEmpty,
      TicketPolicy.premium =>
        !hostHasPremium && (waivers.isEmpty || ignoresWaiver),
      _ => false,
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
      TicketCountResponseModel(count: 0, adCount: myAdTickets);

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
          roundDurationMinutes: 30,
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
