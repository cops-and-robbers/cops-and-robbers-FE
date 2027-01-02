import 'dart:async';
import 'dart:convert';

import 'package:clock/clock.dart';
import 'package:cops_and_robbers/core/constants/app_icons.dart';
import 'package:cops_and_robbers/core/constants/chat_constants.dart';
import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/core/constants/game_team.dart';
import 'package:cops_and_robbers/core/i18n/locale_provider.dart';
import 'package:cops_and_robbers/core/services/fcm/push_navigation_event.dart';
import 'package:cops_and_robbers/core/services/fcm/push_navigation_service.dart';
import 'package:cops_and_robbers/core/theme/role_theme_provider.dart';
import 'package:cops_and_robbers/core/utils/iso_timestamp_parser.dart';
import 'package:cops_and_robbers/core/widgets/chat/community_message_input.dart';
import 'package:cops_and_robbers/core/widgets/dialogs/app_dialog.dart';
import 'package:cops_and_robbers/core/widgets/loading/loading_content_view.dart';
import 'package:cops_and_robbers/core/widgets/map/app_map.dart';
import 'package:cops_and_robbers/core/widgets/toggles/segmented_toggle.dart';
import 'package:cops_and_robbers/core/widgets/navigation/app_top_bar.dart';
import 'package:cops_and_robbers/core/widgets/buttons/previous_button.dart';
import 'package:cops_and_robbers/features/chat/data/models/chat_message_dto.dart';
import 'package:cops_and_robbers/features/chat/presentation/providers/chat_provider.dart';
import 'package:cops_and_robbers/features/game/data/models/game_event_model.dart';
import 'package:cops_and_robbers/features/game/data/models/game_area_model.dart';
import 'package:cops_and_robbers/features/game/data/models/game_state_model.dart';
import 'package:cops_and_robbers/features/game/data/models/wanted_round_model.dart';
import 'package:cops_and_robbers/features/game/domain/qr_payload.dart';
import 'package:cops_and_robbers/features/game/domain/start_flow.dart';
import 'package:cops_and_robbers/features/game/presentation/pages/game_page.dart';
import 'package:cops_and_robbers/features/game/presentation/providers/game_event_provider.dart';
import 'package:cops_and_robbers/features/game/presentation/providers/game_result_provider.dart';
import 'package:cops_and_robbers/features/game/presentation/providers/ping_provider.dart';
import 'package:cops_and_robbers/features/game/presentation/providers/player_game_record_provider.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/game_fab_menu.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/game_over_result_dialog.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/participant_overlay.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/ping_selection_card.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/qr_scanner_page.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/start/chase_scene.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/start/dispatch_countdown.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/start/start_banners.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/wanted_result_view.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/wanted_round_scene.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/zone_exit_banner.dart';
import 'package:cops_and_robbers/features/radio/presentation/widgets/radio_ptt_button.dart';
import 'package:cops_and_robbers/features/session/data/models/game_settings_response.dart';
import 'package:cops_and_robbers/features/session/data/models/in_game_participants_response.dart';
import 'package:cops_and_robbers/features/session/data/models/leave_game_response.dart';
import 'package:cops_and_robbers/features/session/presentation/pages/wanted_rules_page.dart';
import 'package:cops_and_robbers/features/session/presentation/providers/game_participant_provider.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../helpers/game_page_harness.dart';
import '../widgets/start/chase_scene_test.dart' show installVibration;

/// 현상수배: 나는 5번. 수배범이 아닌 사람은 모두 보안관이다.
/// 방 설정은 도망 30초(1판만 60초) · 수배 3분 · 위치 공개 1분.
const _me = 5;

void main() {
  late GamePageHarness harness;
  late ProviderContainer container;

  setUp(() {
    harness = GamePageHarness();
    container = harness.container;
  });

  /// 서버 시각과 어긋나지 않는 시계로 돌리고, 끝나면 1판 도망 시간(60초)과 그 뒤 안내까지 흘려보낸다
  void testGame(String name, Future<void> Function(WidgetTester tester) body) =>
      testWidgets(name, (tester) async {
        await withClock(harness.gameClock(tester), () async {
          await body(tester);
          for (var i = 0; i < 150; i++) {
            await tester.pump(const Duration(milliseconds: 500));
          }
        });
      });

  String ago(Duration d) =>
      DateTime.now().subtract(d).toUtc().toIso8601String();

  final gameStartedAt = ago(const Duration(minutes: 20));

  WantedRoundModel round(
    int number, {
    required int wanted,
    Duration startedAgo = const Duration(seconds: 90),
    int of = 5,
    int? channel,
  }) => WantedRoundModel(
    wantedRound: number,
    roundNumber: channel ?? number,
    totalRounds: of,
    runner: WantedRunner(participantId: wanted),
    startedAt: ago(startedAgo),
  );

  InGameParticipant member(int id, [String status = 'ALIVE']) =>
      InGameParticipant(participantId: id, nickname: '참가자$id', status: status);

  /// 서버가 지금 [current] 판이라고 답하게 한다
  void serverIsAt(
    WantedRoundModel current, {
    List<int> people = const [5, 11, 12, 13],
  }) {
    harness.game.state = GameStateModel(wanted: current);
    harness.session.participants = InGameParticipantsResponse(
      police: [
        for (final id in people)
          if (id != current.wantedParticipantId) member(id),
      ],
      robbers: [member(current.wantedParticipantId)],
    );
  }

  /// 대기방에서 막 넘어왔거나 다시 켠 현상수배 방
  void seed(
    WantedRoundModel current, {
    bool radio = false,
    int? finalRadius,
    String? settingsStart,
    int headStart = 30,
  }) {
    final team = current.wantedParticipantId == _me ? 'ROBBER' : 'POLICE';
    container
        .read(gameParticipantProvider.notifier)
        .setGameInfo(
          gameId: 1,
          participantId: _me,
          nickname: '참가자5',
          team: team,
          gameMode: GameMode.wanted,
        );
    harness.session.settings = GameSettingsResponse.fromJson({
      'roundDurationMinutes': 4,
      'locationRevealIntervalMinutes': 1,
      'policeWaitMinutes': 1,
      'maxParticipants': 10,
      'gameMode': 'WANTED',
      'radioEnabled': radio,
      'shrinkFinalRadiusInMeters': finalRadius,
      'gameStartTime': settingsStart ?? current.startedAt,
      'wanted': {
        'rounds': 5,
        'roundSeconds': 180,
        'headStartSeconds': headStart,
        'revealIntervalSeconds': 60,
      },
    });
    serverIsAt(current);
  }

  Future<void> enter(WidgetTester tester) async {
    await harness.mount(
      tester,
      team: container.read(gameParticipantProvider)!.team,
      size: const Size(393, 852),
    );
    await tester.pump();
  }

  /// 서버가 다음 판을 시작했다
  void startRound(WantedRoundModel next) {
    serverIsAt(next);
    harness.socket.events.add(
      GameEventModel(type: GameEventType.wantedRoundStart, data: next.toJson()),
    );
  }

  void arrest(int wanted, {int by = 12}) => harness.socket.events.add(
    GameEventModel(
      type: GameEventType.arrest,
      data: {
        'police': {'participantId': by, 'nickname': '참가자$by'},
        'robber': {'participantId': wanted, 'nickname': '참가자$wanted'},
        'remainingThieves': 0,
      },
    ),
  );

  Future<void> advance(WidgetTester tester, Duration d) async {
    for (var i = 0; i < d.inMilliseconds ~/ 100; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  AppLocalizations l10n(WidgetTester tester) => AppLocalizations.of(
    tester.element(find.byType(GamePage, skipOffstage: false)),
  );

  Iterable<String> menu(WidgetTester tester) => tester
      .widget<GameFabMenu>(find.byType(GameFabMenu))
      .items
      .map((item) => item.label);

  Iterable<String> chatMessages() =>
      container.read(chatProvider).allScopeMessages.map((m) => m.message);

  /// 카메라 플러그인 채널 경계 — 권한이 있고 카메라가 켜진 폰
  void fakeCamera() {
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    const method = MethodChannel(
      'dev.steenbakker.mobile_scanner/scanner/method',
    );
    const events = EventChannel('dev.steenbakker.mobile_scanner/scanner/event');
    const orientation = EventChannel(
      'dev.steenbakker.mobile_scanner/scanner/deviceOrientation',
    );
    messenger.setMockMethodCallHandler(
      method,
      (call) async => switch (call.method) {
        'state' => 1,
        'start' => {
          'textureId': 1,
          'size': {'width': 100.0, 'height': 100.0},
          'currentTorchState': 0,
          'numberOfCameras': 1,
          'cameraDirection': 1,
          'handlesCropAndRotation': true,
          'naturalDeviceOrientation': 'PORTRAIT_UP',
          'sensorOrientation': 0,
        },
        _ => null,
      },
    );
    for (final channel in [events, orientation]) {
      messenger.setMockStreamHandler(
        channel,
        MockStreamHandler.inline(onListen: (_, _) {}),
      );
      addTearDown(() => messenger.setMockStreamHandler(channel, null));
    }
    addTearDown(() => messenger.setMockMethodCallHandler(method, null));
  }

  /// 설정에서 위치 권한을 끄고 돌아와 안내가 떴다
  Future<void> turnOffLocation(WidgetTester tester) async {
    // 권한 안내 중에는 화면이 채팅을 보지 않아 provider가 먼저 정리된다. 이 테스트와 무관해 붙잡아 둔다
    container.listen(chatProvider, (_, _) {});
    harness.location.permission = LocationPermission.denied;
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(AppDialog), findsOneWidget);
  }

  Future<void> openScanner(WidgetTester tester) async {
    await tapFloatingMenuItem(tester, l10n(tester).gameMenuArrest);
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(QrScannerPage<QrPayload>), findsOneWidget);
  }

  /// 카메라가 수배범의 QR을 읽었다
  void Function() scanner(WidgetTester tester, {required int wanted}) {
    final onDetect = tester
        .widget<MobileScanner>(find.byType(MobileScanner))
        .onDetect!;
    final raw = QrPayload.freshFor(
      participantId: wanted,
      now: DateTime.now(),
      ttl: const Duration(minutes: 1),
    ).toRaw();
    return () => onDetect(BarcodeCapture(barcodes: [Barcode(rawValue: raw)]));
  }

  // 보안관이 1판 도망 시간에 30m쯤 먼저 걸어 나갔다 — 벌은 없고 안내만 한다
  testGame('sheriff_is_asked_to_stay_put_when_moving_before_release', (
    tester,
  ) async {
    seed(round(1, wanted: 12, startedAgo: const Duration(seconds: 5)));
    await enter(tester);
    await harness.sendPosition(tester, inside: true);
    expect(find.text('제자리에서 기다려 주세요'), findsNothing);

    await harness.sendPosition(tester, inside: false);
    await advance(tester, const Duration(seconds: 1));

    expect(find.text('제자리에서 기다려 주세요'), findsOneWidget);
  });

  // 출동한 뒤에 움직이는 것은 당연하다
  testGame('sheriff_moves_without_notice_when_already_released', (
    tester,
  ) async {
    seed(round(2, wanted: 12));
    await enter(tester);
    await harness.sendPosition(tester, inside: true);
    await harness.sendPosition(tester, inside: false);
    await advance(tester, const Duration(seconds: 1));

    expect(find.text('제자리에서 기다려 주세요'), findsNothing);
  });

  // 수배범은 이 시간에 도망가야 한다
  testGame('fugitive_moves_without_notice_when_running_before_release', (
    tester,
  ) async {
    seed(round(1, wanted: _me, startedAgo: const Duration(seconds: 5)));
    await enter(tester);
    await harness.sendPosition(tester, inside: true);
    await harness.sendPosition(tester, inside: false);
    await advance(tester, const Duration(seconds: 1));

    expect(find.text('제자리에서 기다려 주세요'), findsNothing);
  });

  // 1판은 보안관(수배범 11번), 2판 수배범으로 내가 뽑혔다
  testGame('wanted_screen_turns_into_wanted_role_when_next_round_names_me', (
    tester,
  ) async {
    seed(round(1, wanted: 11));
    await enter(tester);
    expect(container.read(roleThemeProvider), isFalse);

    startRound(round(2, wanted: _me));
    await tester.pump();
    await tester.pump();

    expect(container.read(roleThemeProvider), isTrue);
    expect(menu(tester), contains(l10n(tester).gameMenuMyQr));
    expect(menu(tester), isNot(contains(l10n(tester).gameMenuArrest)));
  });

  // 반대로 내 판이 끝나면 다시 보안관이다
  testGame('wanted_becomes_sheriff_again_when_next_round_names_someone_else', (
    tester,
  ) async {
    seed(round(1, wanted: _me));
    await enter(tester);
    expect(container.read(roleThemeProvider), isTrue);

    startRound(round(2, wanted: 11));
    await tester.pump();
    await tester.pump();

    expect(container.read(roleThemeProvider), isFalse);
    expect(menu(tester), contains(l10n(tester).gameMenuArrest));
  });

  // 스캐너를 켜고 다가가는데 다른 보안관이 먼저 잡아 다음 판이 시작됐다
  testGame('open_qr_scanner_closes_when_round_changes', (tester) async {
    fakeCamera();
    seed(round(1, wanted: 11));
    await enter(tester);
    await openScanner(tester);

    startRound(round(2, wanted: 12));
    await advance(tester, const Duration(seconds: 1));

    expect(find.byType(QrScannerPage<QrPayload>), findsNothing);
    expect(find.byType(GameFabMenu), findsOneWidget);
  });

  // QR을 읽은 바로 그 순간 판이 넘어갔다 — 읽은 QR은 지난 판 수배범의 것이다
  testGame('scanned_qr_is_not_sent_as_arrest_when_round_changed_meanwhile', (
    tester,
  ) async {
    fakeCamera();
    seed(round(1, wanted: 11));
    await enter(tester);
    await openScanner(tester);
    final scan = scanner(tester, wanted: 11);

    startRound(round(2, wanted: 12));
    scan();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(container.read(gameParticipantProvider)!.wantedRound, 2);
    expect(harness.game.arrestRequests, isEmpty);
  });

  // 위 테스트의 짝 — 판이 그대로면 읽은 QR로 체포를 요청한다
  testGame('scanned_qr_is_sent_as_arrest_when_round_is_unchanged', (
    tester,
  ) async {
    fakeCamera();
    seed(round(1, wanted: 11));
    await enter(tester);
    await openScanner(tester);

    scanner(tester, wanted: 11)();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(harness.game.arrestRequests, [11]);
  });

  // 스캐너가 닫히는 애니메이션 동안에도 카메라는 돈다. 그때 읽힌 QR이 게임 화면까지 닫으면 안 된다
  testGame('game_screen_stays_when_qr_is_read_while_scanner_is_closing', (
    tester,
  ) async {
    fakeCamera();
    seed(round(1, wanted: 11));
    await enter(tester);
    await openScanner(tester);
    final scan = scanner(tester, wanted: 11);

    startRound(round(2, wanted: 12));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    scan();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.byType(GameFabMenu), findsOneWidget);
  });

  // 판마다 한 번씩 잡힌다. 체포 알림은 판마다 횟수를 새로 센다
  testGame(
    'first_arrest_of_round_two_shows_notice_when_round_one_had_an_arrest',
    (tester) async {
      seed(round(1, wanted: 11));
      await enter(tester);
      arrest(11, by: 13);
      await tester.pump();
      startRound(round(2, wanted: 12));
      await tester.pump();
      await tester.pump();

      arrest(12, by: 13);
      await tester.pump();
      await tester.pump();

      expect(container.read(gameParticipantProvider)!.wantedRound, 2);
      expect(chatMessages().where((m) => m.contains('참가자12')), hasLength(1));
    },
  );

  // 1판 중에 끊겨 2판을 통째로 놓쳤다. 돌아오니 3판이고 내가 수배범이다
  testGame('screen_jumps_to_round_three_once_when_reconnect_skips_a_round', (
    tester,
  ) async {
    seed(round(1, wanted: 11));
    await enter(tester);
    final third = round(3, wanted: _me);
    serverIsAt(third);
    final before = harness.session.requests;

    harness.socket.emit(StompConnectionState.disconnected);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    harness.socket.emit(StompConnectionState.connected);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    final info = container.read(gameParticipantProvider)!;
    expect(
      (info.wantedRound, info.gameStartTime, info.team),
      (3, third.startedAt, GameTeam.robber),
    );
    // 전환이 두 번 돌거나 전환 전 동기화가 살아 있으면 명단을 여러 번 받는다
    expect(harness.session.requests - before, 1);
  });

  // 잡히면 그 판이 끝난다. 수감 버튼 없이 내 QR 메뉴가 그대로다
  testGame('no_lock_overlay_appears_when_wanted_is_arrested', (tester) async {
    seed(round(1, wanted: _me));
    await enter(tester);

    arrest(_me);
    await tester.pump();
    await tester.pump();

    expect(container.read(gameEventProvider).arrestedParticipantIds, {_me});
    expect(menu(tester), contains(l10n(tester).gameMenuMyQr));
    expect(menu(tester), isNot(contains(l10n(tester).statusJailed)));
    expect(menu(tester), isNot(contains(l10n(tester).statusJailedTag)));
  });

  // 지도를 다시 만들면 카메라가 튀고 타일을 새로 받는다
  testGame('map_and_socket_survive_when_round_changes', (tester) async {
    seed(round(1, wanted: 11));
    await enter(tester);
    final map = tester.state(find.byType(AppMap));

    startRound(round(2, wanted: _me));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(container.read(gameParticipantProvider)!.wantedRound, 2);
    expect(tester.state(find.byType(AppMap)), same(map));
    expect(harness.socket.connectCount, 1);
  });

  // 2판이 막 시작됐다(24초 뒤 카운팅). 역할 배너는 1판에서만 뜬다
  testGame('role_banner_is_skipped_when_entering_round_two', (tester) async {
    seed(round(1, wanted: 11));
    await enter(tester);

    startRound(round(2, wanted: _me, startedAgo: roleBannerLead));
    for (var i = 0; i < 50; i++) {
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.byType(RoleBanner), findsNothing);
    }
    // 2판 시작 흐름은 만들어졌다 — 도망 시간이 끝나기 전에 카운팅이 뜬다
    await advance(tester, const Duration(seconds: 20));
    expect(find.byType(DispatchCountdown), findsOneWidget);
  });

  /// 판 전환 장면은 지났고 역할 배너는 아직 뜨는 때
  const afterScene = Duration(seconds: 5);

  testGame('role_banner_is_shown_when_first_round_starts', (tester) async {
    seed(round(1, wanted: _me, startedAgo: afterScene));
    await enter(tester);

    expect(find.byType(RoleBanner), findsOneWidget);
  });

  // 지난 판 수배범의 발자국이 남으면 이제 보안관인 사람을 쫓게 된다
  testGame('revealed_markers_are_gone_when_round_changes', (tester) async {
    // 앞선 테스트의 가짜 시계에서 끝나지 못한 SVG 읽기가 캐시에 남아 있으면 아이콘이 준비되지 않는다
    rootBundle.evict(AppIcons.shoeprint);
    seed(round(1, wanted: 11));
    await enter(tester);
    Iterable<String> markers() => tester
        .widget<AppMap>(find.byType(AppMap))
        .markers
        .map((m) => m.markerId.value)
        .where((id) => id.startsWith('robber_'));
    harness.socket.events.add(
      const GameEventModel(
        type: GameEventType.locationReveal,
        data: {
          'locations': [
            {'participantId': 11, 'latitude': 37.5665, 'longitude': 126.978},
          ],
        },
      ),
    );
    await tester.pump();
    await tester.runAsync(() async {
      for (var i = 0; i < 500 && markers().isEmpty; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
        await tester.pump();
      }
    });
    expect(markers(), ['robber_11']);

    startRound(round(2, wanted: 12));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(container.read(gameParticipantProvider)!.wantedRound, 2);
    expect(markers(), isEmpty);
  });

  // 경찰과 도둑이라면 역할 배너 뒤에 출동 대기 장면이 지도를 덮는다
  testGame('police_wait_scene_is_not_shown_when_entering_wanted_game', (
    tester,
  ) async {
    seed(round(1, wanted: 11, startedAgo: afterScene));
    await enter(tester);
    expect(find.byType(RoleBanner), findsOneWidget);

    for (var i = 0; i < 100; i++) {
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.byType(ChaseScene), findsNothing);
    }
    expect(find.byType(RoleBanner), findsNothing);
  });

  // 들어오며 보낸 상태 조회가 느리다. 그 사이 2판이 시작됐고, 뒤늦게 1판이라는 응답이 온다
  testGame('newer_round_is_kept_when_state_response_arrives_late', (
    tester,
  ) async {
    final first = round(1, wanted: 11);
    seed(first);
    final gate = Completer<GameStateModel>();
    // 게임 기록을 시작할 때의 첫 조회만 끝나고, 그 뒤 조회는 모두 늦는다
    harness.game
      ..stateGate = gate
      ..promptStateRequests = 1;
    await enter(tester);

    startRound(round(2, wanted: _me));
    await tester.pump();
    gate.complete(GameStateModel(wanted: first));
    await tester.pump();
    await tester.pump();

    final info = container.read(gameParticipantProvider)!;
    expect((info.wantedRound, info.team), (2, GameTeam.robber));
  });

  // 1판 정보를 못 받은 채 1판 체포를 봤다. 처음 안 판이 2판이면 그 체포는 지난 판 것이다
  testGame('old_arrest_is_cleared_when_first_known_round_is_a_later_one', (
    tester,
  ) async {
    seed(round(1, wanted: 11));
    final gate = Completer<GameStateModel>();
    harness.game
      ..stateGate = gate
      ..promptStateRequests = 1;
    await enter(tester);
    arrest(11, by: 13);
    await tester.pump();
    expect(container.read(gameEventProvider).arrestedParticipantIds, {11});

    final second = round(2, wanted: 12);
    serverIsAt(second);
    gate.complete(GameStateModel(wanted: second));
    await tester.pump();
    await tester.pump();

    expect(container.read(gameEventProvider).arrestedParticipantIds, isEmpty);
    arrest(12, by: 13);
    await tester.pump();
    await tester.pump();
    expect(chatMessages().where((m) => m.contains('참가자12')), hasLength(1));
  });

  // 보안관 13번이 나간 뒤 같은 판에서 다시 붙었다
  testGame('left_sheriff_is_dropped_when_same_round_syncs_again', (
    tester,
  ) async {
    final first = round(1, wanted: 11);
    seed(first);
    await enter(tester);
    expect(container.read(gameEventProvider).policeParticipantIds, {5, 12, 13});

    serverIsAt(first, people: [5, 11, 12]);
    harness.socket.emit(StompConnectionState.disconnected);
    await tester.pump();
    harness.socket.emit(StompConnectionState.connected);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(container.read(gameEventProvider).policeParticipantIds, {5, 12});
  });

  // 판 정보를 받은 직후 서버에서 판이 넘어가, 뒤이은 명단에는 내가 벌써 수배범이다.
  // 판 시작 알림이 오기 전에 역할만 먼저 바뀌면 안 된다
  testGame('role_stays_when_roster_is_already_from_next_round', (tester) async {
    seed(round(1, wanted: 11));
    await enter(tester);
    serverIsAt(round(2, wanted: _me));
    harness.game.state = GameStateModel(wanted: round(1, wanted: 11));

    harness.socket.emit(StompConnectionState.disconnected);
    await tester.pump();
    harness.socket.emit(StompConnectionState.connected);
    await advance(tester, const Duration(seconds: 1));

    // 명단은 반영됐다
    expect(container.read(gameEventProvider).policeParticipantIds, {
      11,
      12,
      13,
    });
    expect(container.read(roleThemeProvider), isFalse);
  });

  // 상태 조회가 한 번 실패해도 놓친 판을 알아낸다
  testGame('skipped_round_is_found_when_state_request_fails_once', (
    tester,
  ) async {
    seed(round(1, wanted: 11));
    await enter(tester);
    harness.game.state = null;
    harness.socket.emit(StompConnectionState.disconnected);
    await tester.pump();
    harness.socket.emit(StompConnectionState.connected);
    await tester.pump();
    expect(container.read(gameParticipantProvider)!.wantedRound, 1);

    serverIsAt(round(2, wanted: _me));
    await tester.pump(const Duration(seconds: 3));

    expect(container.read(gameParticipantProvider)!.wantedRound, 2);
  });

  // 1판 카운팅이 "출동!"을 막 끝내려는데 서버가 이미 카운팅 중인 2판을 알려 왔다
  testGame('old_countdown_end_leaves_new_round_countdown_when_it_comes_late', (
    tester,
  ) async {
    seed(round(1, wanted: 11, startedAgo: const Duration(seconds: 58)));
    await enter(tester);
    final oldDone = tester
        .widget<DispatchCountdown>(find.byType(DispatchCountdown))
        .onDone;

    startRound(round(2, wanted: _me, startedAgo: const Duration(seconds: 26)));
    await tester.idle();
    oldDone();
    await tester.pump();

    expect(tester.takeException(), isNull);
    expect(find.byType(DispatchCountdown), findsOneWidget);
  });

  // 1판 도망 시간에 수배범이 나가 바로 2판이 됐다. 1판 출동 예약(14초 뒤)이 2판에서 울리면 안 된다
  testGame('dispatch_countdown_waits_when_old_round_was_due_sooner', (
    tester,
  ) async {
    seed(round(1, wanted: 11, startedAgo: const Duration(seconds: 40)));
    await enter(tester);

    startRound(round(2, wanted: 12, startedAgo: Duration.zero));
    await advance(tester, const Duration(seconds: 20));
    expect(find.byType(DispatchCountdown), findsNothing);

    await advance(tester, const Duration(seconds: 5));
    expect(find.byType(DispatchCountdown), findsOneWidget);
  });

  // 사이렌·진동은 카운팅이 새로 시작해야 다시 울린다
  testGame('dispatch_countdown_starts_over_when_next_round_is_counting_too', (
    tester,
  ) async {
    seed(round(1, wanted: 11, startedAgo: const Duration(seconds: 58)));
    await enter(tester);
    final old = tester.state(find.byType(DispatchCountdown));

    startRound(round(2, wanted: _me, startedAgo: const Duration(seconds: 26)));
    await tester.pump();
    await tester.pump();

    expect(tester.state(find.byType(DispatchCountdown)), isNot(same(old)));
  });

  // 지도를 길게 눌러 화면 좌표를 묻는 사이 판이 넘어갔다
  testGame('ping_card_does_not_open_when_round_changed_before_map_answers', (
    tester,
  ) async {
    harness.mapbox.creationGate = null;
    seed(round(1, wanted: 11));
    await enter(tester);
    await tester.pump();
    void press() => tester.widget<AppMap>(find.byType(AppMap)).onLongPress!(
      const LatLng(37.5665, 126.978),
    );
    press();
    await tester.pump();
    await tester.pump();
    expect(find.byType(PingSelectionCard), findsOneWidget); // 평소에는 열린다

    // 판 시작 알림이 지도의 답보다 먼저 처리된다
    startRound(round(2, wanted: 12));
    press();
    await tester.pump();
    await tester.pump();

    expect(container.read(gameParticipantProvider)!.wantedRound, 2);
    expect(find.byType(PingSelectionCard), findsNothing);
  });

  // 게임 중 위치 권한을 껐다. 안내가 닫히면 다시 켤 길이 없는 빈 화면만 남는다
  testGame('location_permission_notice_stays_when_round_changes', (
    tester,
  ) async {
    seed(round(1, wanted: 11));
    await enter(tester);
    await turnOffLocation(tester);

    startRound(round(2, wanted: 12, startedAgo: Duration.zero));
    await advance(tester, const Duration(seconds: 1));
    expect(container.read(gameParticipantProvider)!.wantedRound, 2);
    expect(find.byType(AppDialog), findsOneWidget);

    // 24초 뒤 출동 카운팅이 열린 창을 닫을 때도 남는다
    await advance(tester, const Duration(seconds: 28));
    expect(find.byType(AppDialog), findsOneWidget);
  });

  // 수배범인 내가 위치를 끈 채 안내를 보는 사이 보안관에게 잡혔다
  testGame('location_permission_notice_stays_when_i_am_arrested', (
    tester,
  ) async {
    seed(round(1, wanted: _me));
    await enter(tester);
    await turnOffLocation(tester);

    arrest(_me);
    await advance(tester, const Duration(seconds: 1));

    expect(container.read(gameEventProvider).arrestedParticipantIds, {_me});
    expect(find.byType(AppDialog), findsOneWidget);
  });

  // "게임 시간은 N분"은 한 판짜리 게임의 안내다
  testGame('start_notices_are_not_sent_when_wanted_game_starts', (
    tester,
  ) async {
    seed(round(1, wanted: 11, startedAgo: roleBannerLead));
    await enter(tester);
    await advance(tester, const Duration(seconds: 12));

    expect(chatMessages(), isEmpty);
  });

  // 3판 도중 앱이 꺼졌다 켜졌다. 이동 기록은 게임 전체의 것이라 1판 시작 시각으로 이어 붙인다
  testGame('my_route_is_restored_when_app_reopens_in_a_later_round', (
    tester,
  ) async {
    seed(round(1, wanted: 11));
    await enter(tester);
    await harness.sendPosition(tester, inside: true);
    await harness.sendPosition(tester, inside: false);
    final walked = container.read(playerGameRecordProvider).route;
    expect(walked, hasLength(2));
    await tester.pumpWidget(const SizedBox());
    await tester.pump();

    seed(round(3, wanted: 12, startedAgo: const Duration(seconds: 40)));
    await enter(tester);

    expect(container.read(playerGameRecordProvider).route, walked);
  });

  // 앱을 다시 켜니 같은 방의 다음 게임이다. 지난 게임의 길은 이어 붙이지 않는다
  testGame('my_route_is_dropped_when_same_room_starts_another_game', (
    tester,
  ) async {
    seed(round(1, wanted: 11));
    await enter(tester);
    await harness.sendPosition(tester, inside: true);
    await harness.sendPosition(tester, inside: false);
    expect(container.read(playerGameRecordProvider).route, hasLength(2));
    await tester.pumpWidget(const SizedBox());
    await tester.pump();

    seed(round(1, wanted: 12, channel: 8));
    await enter(tester);

    expect(container.read(playerGameRecordProvider).route, isEmpty);
  });

  // 서버는 수배범의 핑을 버린다 — 찍히는 것처럼 보이면 안 된다
  testGame('ping_card_does_not_open_when_wanted_long_presses_map', (
    tester,
  ) async {
    harness.mapbox.creationGate = null;
    seed(round(1, wanted: _me));
    await enter(tester);
    await tester.pump();

    tester.widget<AppMap>(find.byType(AppMap)).onLongPress!(
      const LatLng(37.5665, 126.978),
    );
    await tester.pump();
    await tester.pump();

    expect(find.byType(PingSelectionCard), findsNothing);
  });

  // 구역이 아직 안 와서 축소 조회는 시작하지 않은 상태 — 들어오며 받는 설정만 센다
  testGame('settings_are_fetched_once_when_entering_wanted_game', (
    tester,
  ) async {
    harness.game.areaGate = Completer<GameAreaModel>();
    seed(round(1, wanted: 11));
    await enter(tester);

    expect(container.read(gameParticipantProvider)!.wanted, isNotNull);
    expect(harness.session.settingsRequests, 1);
  });

  // 남은 시간·출동은 이번 판 시작 시각으로 센다
  testGame('game_clock_follows_round_start_when_round_changes', (tester) async {
    seed(round(1, wanted: 11));
    await enter(tester);
    final second = round(2, wanted: 12, startedAgo: const Duration(seconds: 3));

    startRound(second);
    await tester.pump();

    expect(
      (
        container.read(gameParticipantProvider)!.gameStartTime,
        container.read(gameEventProvider).gameStartTime,
      ),
      (second.startedAt, IsoTimestampParser.parse(second.startedAt)),
    );
  });

  // ---- 판별 채널 ----

  /// 보안관 동료가 팀 채팅에 말했다
  void teammateSays(String text) => harness.chat.messages.add(
    ChatMessageDto(
      id: text,
      gameId: 1,
      sender: const ChatSenderDto(
        participantId: 12,
        nickname: '참가자12',
        team: 'POLICE',
      ),
      message: text,
      timestamp: '2026-12-31T12:00:00Z',
      scope: ChatScope.team,
    ),
  );

  Finder chatButton(WidgetTester tester) =>
      find.bySemanticsLabel(l10n(tester).chatScopeTeamTitle);

  List<String> sheriffPaths(int number) => [
    '/subscribe/game/1/chat/all',
    '/subscribe/game/1/round/$number/chat/chaser',
    '/subscribe/game/1/system',
    '/subscribe/game/1/round/$number/ping/chaser',
    '/subscribe/game/1/round/$number/location/chaser',
  ];

  List<String> subscribed() => [
    ...harness.chat.client.active,
    ...harness.socket.client.active,
  ];

  // 같은 방에서 7판짜리를 한 번 끝내고 다시 시작했다 — 화면은 1판, 채널은 8번이다
  testGame('first_round_rules_and_round_channel_apply_when_room_plays_again', (
    tester,
  ) async {
    harness.chat.acceptConnect = true;
    seed(round(1, wanted: 11, channel: 8));
    await enter(tester);

    final info = container.read(gameParticipantProvider)!;
    expect(info.wantedRound, 1);
    expect(info.chaserWait, const Duration(seconds: 60));
    expect(subscribed(), unorderedEquals(sheriffPaths(8)));
  });

  testGame('round_one_paths_are_subscribed_when_state_is_loaded', (
    tester,
  ) async {
    harness.chat.acceptConnect = true;
    seed(round(1, wanted: 11));
    await enter(tester);

    expect(subscribed(), sheriffPaths(1));
  });

  // 1판도 2판도 보안관이다
  testGame('round_two_paths_are_subscribed_when_sheriff_stays_sheriff', (
    tester,
  ) async {
    harness.chat.acceptConnect = true;
    seed(round(1, wanted: 11));
    await enter(tester);

    startRound(round(2, wanted: 12));
    await tester.pump();
    await tester.pump();

    expect(subscribed(), sheriffPaths(2));
  });

  // 보안관이던 내가 2판 수배범이 됐다. 보안관 채팅·핑이 하나라도 남으면 위치가 다 새어 나온다
  testGame('sheriff_channels_are_closed_when_i_become_wanted', (tester) async {
    harness.chat.acceptConnect = true;
    seed(round(1, wanted: 11));
    await enter(tester);

    startRound(round(2, wanted: _me));
    await tester.pump();
    await tester.pump();

    expect(subscribed(), [
      '/subscribe/game/1/system',
      '/subscribe/game/1/round/2/ping/runner',
    ]);
  });

  testGame('chat_connects_when_i_change_from_wanted_to_sheriff', (
    tester,
  ) async {
    harness.chat.acceptConnect = true;
    seed(round(1, wanted: _me));
    await enter(tester);
    expect(harness.chat.connectCount, 0);

    startRound(round(2, wanted: 11));
    await tester.pump();
    await tester.pump();

    expect(subscribed(), sheriffPaths(2));
  });

  // 1판 보안관 → 2판 수배범 → 3판 보안관. 1판에 나눈 이야기를 다시 볼 수 있다
  testGame('messages_survive_when_i_am_wanted_for_one_round', (tester) async {
    harness.chat.acceptConnect = true;
    seed(round(1, wanted: 11));
    await enter(tester);
    teammateSays('놀이터 뒤로 갔어요');
    await tester.pump();

    startRound(round(2, wanted: _me));
    await advance(tester, const Duration(seconds: 2));
    startRound(round(3, wanted: 11));
    await advance(tester, const Duration(seconds: 1));

    expect(
      container.read(chatProvider).teamScopeMessages.map((m) => m.message),
      ['놀이터 뒤로 갔어요'],
    );
  });

  testGame('chat_button_is_hidden_when_i_am_wanted', (tester) async {
    seed(round(1, wanted: 11));
    await enter(tester);
    expect(chatButton(tester), findsOneWidget); // 보안관일 때는 있다

    startRound(round(2, wanted: _me));
    await tester.pump();
    await tester.pump();

    expect(chatButton(tester), findsNothing);
    expect(menu(tester), isNot(contains(l10n(tester).gameChatTitle)));
  });

  testGame('chat_has_no_all_tab_when_wanted_mode', (tester) async {
    seed(round(1, wanted: 11));
    await enter(tester);

    await tester.tap(chatButton(tester));
    await advance(tester, const Duration(milliseconds: 500));

    expect(find.byType(CommunityMessageInput), findsOneWidget);
    expect(find.byType(SegmentedToggle), findsNothing);
    expect(find.text(l10n(tester).chatScopeAllTitle), findsNothing);
  });

  // 백그라운드에 있다 돌아오니 소켓이 죽어 있다 — 수배범에게 보안관 채팅을 되살리면 안 된다
  testGame('chat_stays_closed_when_wanted_returns_to_the_app', (tester) async {
    harness.chat.acceptConnect = true;
    seed(round(1, wanted: _me));
    await enter(tester);

    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await advance(tester, const Duration(seconds: 1));

    expect(harness.chat.connectCount, 0);
  });

  // 위 테스트의 짝 — 보안관은 돌아오면 지금 판 채팅에 다시 붙는다
  testGame('chat_reopens_on_current_round_when_sheriff_returns_to_the_app', (
    tester,
  ) async {
    harness.chat.acceptConnect = true;
    seed(round(1, wanted: 11));
    await enter(tester);
    startRound(round(2, wanted: 12));
    await tester.pump();
    harness.chat.emit(StompConnectionState.error);
    await tester.pump();

    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await advance(tester, const Duration(milliseconds: 500));

    expect(subscribed(), sheriffPaths(2));
  });

  // 보안관이 찍은 "발견" 핑이 떠 있는 순간 판이 넘어갔다
  testGame('old_round_pings_are_gone_when_round_changes', (tester) async {
    seed(round(1, wanted: 11));
    await enter(tester);
    harness.socket.client.deliver('/subscribe/game/1/round/1/ping/chaser', {
      'id': 'p1',
      'gameId': 1,
      'pingSender': {
        'participantId': 12,
        'nickname': '참가자12',
        'team': 'CHASER',
      },
      'pingType': 'FOUND',
      'location': {'latitude': 37.5665, 'longitude': 126.978},
      'timestamp': '2026-12-31T12:00:00Z',
    });
    await tester.pump();
    expect(container.read(pingProvider), hasLength(1));

    startRound(round(2, wanted: _me));
    await tester.pump();

    expect(container.read(pingProvider), isEmpty);
  });

  // 무전을 켠 방. 1판이 끝나면 방에서 나왔다가 2판에 다시 들어간다
  testGame('radio_rejoins_when_sheriff_stays_sheriff_next_round', (
    tester,
  ) async {
    harness.radio.rejectWith = null;
    seed(round(1, wanted: 11), radio: true);
    await enter(tester);
    expect(harness.radio.tokenRequests, 1);

    startRound(round(2, wanted: 12));
    await advance(tester, const Duration(seconds: 1));

    expect(harness.radio.tokenRequests, 2);
  });

  /// 방 설정 조회가 계속 실패하는 서버
  void settingsFail() => harness.session.settingsFail = true;

  const wantedPaths = [
    '/subscribe/game/1/system',
    '/subscribe/game/1/round/2/ping/runner',
  ];

  // 보안관이 게임 중 앱을 껐다 켰는데 방 설정을 못 받았다. 참가 정보가 없는 채로 2판 수배범이 됐다
  testGame('sheriff_channels_are_closed_when_settings_never_loaded', (
    tester,
  ) async {
    harness.chat.acceptConnect = true;
    seed(round(1, wanted: 11));
    settingsFail();
    container.read(gameParticipantProvider.notifier).clear();
    await harness.mount(tester, team: 'POLICE', size: const Size(393, 852));
    expect(container.read(gameParticipantProvider), isNull);

    startRound(round(2, wanted: _me));
    await tester.pump();
    await tester.pump();

    expect(subscribed(), wantedPaths);
  });

  // 대기방에서 모드가 바뀐 걸 못 받아 경찰과 도둑으로 알고 들어왔다
  testGame('sheriff_channels_are_closed_when_saved_mode_is_outdated', (
    tester,
  ) async {
    harness.chat.acceptConnect = true;
    seed(round(1, wanted: 11));
    settingsFail();
    container
        .read(gameParticipantProvider.notifier)
        .setGameMode(GameMode.copsAndRobbers);
    await enter(tester);

    startRound(round(2, wanted: _me));
    await tester.pump();
    await tester.pump();

    expect(subscribed(), wantedPaths);
  });

  // 위치 권한을 끄고 켜며 다시 들어올 때는 설정을 받는다. 판 정보로 만든 참가 정보에 규칙이 채워져야 한다
  testGame('room_rules_are_filled_when_settings_load_after_round_is_known', (
    tester,
  ) async {
    seed(round(1, wanted: 11));
    settingsFail();
    container.read(gameParticipantProvider.notifier).clear();
    await harness.mount(tester, team: 'POLICE', size: const Size(393, 852));
    final second = round(2, wanted: _me);
    startRound(second);
    await tester.pump();
    await turnOffLocation(tester);

    harness.session.settingsFail = false;
    harness.location.permission = LocationPermission.always;
    tester.widget<AppDialog>(find.byType(AppDialog)).onConfirm!();
    await advance(tester, const Duration(seconds: 1));

    final info = container.read(gameParticipantProvider)!;
    expect(
      (info.team, info.wantedRound, info.gameStartTime, info.chaserWait),
      (GameTeam.robber, 2, second.startedAt, const Duration(seconds: 30)),
    );
  });

  /// 지금 연결로 올린 위치 (다시 연결하면 비어 있는 데서 시작한다)
  List<Map<String, dynamic>> uploads() => [
    for (final (destination, body) in harness.socket.client.sent)
      if (destination == '/publish/game/1/location')
        jsonDecode(body) as Map<String, dynamic>,
  ];

  testGame('location_is_sent_every_two_seconds_when_standing_still', (
    tester,
  ) async {
    seed(round(1, wanted: 11));
    await enter(tester);
    final before = uploads().length;

    await advance(tester, const Duration(seconds: 10));

    final sent = uploads().skip(before).toList();
    expect(sent.length, greaterThanOrEqualTo(5));
    // 서버는 저장한 것과 같거나 이른 측정 시각을 버린다 — 재전송에 실으면 수신 시각이
    // 갱신되지 않아, 가만히 숨은 수배범이 연결 끊김이 된다
    expect(sent.where((u) => u.containsKey('measuredAt')), isEmpty);
    expect(uploads().where((u) => u.containsKey('measuredAt')), hasLength(1));
    final ages = [for (final upload in sent) upload['age'] as int];
    for (var i = 1; i < ages.length; i++) {
      expect(ages[i], greaterThan(ages[i - 1]));
    }
  });

  // 움직여서 온 위치는 다음 주기에 측정 시각을 실어 한 번 보낸다
  testGame('moved_location_is_sent_with_its_fix_time_when_gps_updates', (
    tester,
  ) async {
    seed(round(1, wanted: 11));
    await enter(tester);
    await advance(tester, const Duration(seconds: 6));
    final standing = uploads().last;
    final stood = uploads().singleWhere((u) => u.containsKey('measuredAt'));

    await harness.sendPosition(tester, inside: false);
    await advance(tester, const Duration(seconds: 4));

    final moved = uploads().where((u) => u['latitude'] == 37.5668).toList();
    expect(moved.first['measuredAt'], greaterThan(stood['measuredAt'] as int));
    expect(moved.first['age'], lessThan(standing['age'] as int));
    expect(moved.skip(1), isNotEmpty);
    expect(moved.skip(1).where((u) => u.containsKey('measuredAt')), isEmpty);
  });

  testGame('location_is_not_sent_when_location_permission_is_revoked', (
    tester,
  ) async {
    seed(round(1, wanted: 11));
    await enter(tester);
    await turnOffLocation(tester);
    final before = uploads().length;
    expect(before, greaterThan(0));

    await advance(tester, const Duration(seconds: 6));

    expect(uploads().length, before);
  });

  testGame('only_latest_location_is_sent_when_reconnecting', (tester) async {
    seed(round(1, wanted: 11));
    await enter(tester);
    harness.socket.acceptConnect = false;
    final offline = harness.socket.client;
    harness.socket.emit(StompConnectionState.disconnected);
    await tester.pump();
    final sentBefore = offline.sent.length;

    await harness.sendPosition(tester, inside: false);
    await advance(tester, const Duration(seconds: 10));
    expect(offline.sent.length, sentBefore);

    harness.socket.emit(StompConnectionState.connected);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1900));

    expect(uploads(), [
      {
        'latitude': 37.5668,
        'longitude': 126.978,
        'measuredAt': isA<int>(),
        'age': 10,
      },
    ]);
  });

  /// 지금 지도에 있는 마커 중 id가 [prefix]로 시작하는 것
  Map<String, Marker> markers(WidgetTester tester, String prefix) => {
    for (final marker in tester.widget<AppMap>(find.byType(AppMap)).markers)
      if (marker.markerId.value.startsWith(prefix))
        marker.markerId.value: marker,
  };

  /// 마커 아이콘은 실제 이미지 인코딩이라 가짜 시계 밖에서 [ready]가 될 때까지 기다린다
  Future<void> waitForMap(WidgetTester tester, bool Function() ready) =>
      tester.runAsync(() async {
        for (var i = 0; i < 500 && !ready(); i++) {
          await Future<void>.delayed(const Duration(milliseconds: 20));
          await tester.pump();
        }
      });

  /// 앞선 테스트의 가짜 시계에서 끝나지 못한 SVG 읽기가 캐시에 남아 있으면 아이콘이 준비되지 않는다
  void evictMarkerIcons() {
    for (final asset in [
      AppIcons.shoeprint,
      for (final isPolice in [true, false])
        AppIcons.role(isPolice: isPolice, isDark: false, mode: GameMode.zombie),
      for (final isDark in [true, false])
        AppIcons.role(isPolice: true, isDark: isDark),
    ]) {
      rootBundle.evict(asset);
    }
  }

  /// 보안관 위치 채널에 묶음이 왔다. [chasers]는 (id, 위도, 나이)
  void chaserSnapshot(List<(int, double, int)> chasers, {int number = 1}) =>
      harness.socket.client.deliver(
        '/subscribe/game/1/round/$number/location/chaser',
        {
          'sentAt': number * 1000,
          'chasers': [
            for (final (id, latitude, age) in chasers)
              [id, latitude, 126.978, age],
          ],
        },
      );

  void reveal(List<(int, double, String)> locations) =>
      harness.socket.events.add(
        GameEventModel(
          type: GameEventType.locationReveal,
          timestamp: ago(Duration.zero),
          data: {
            'locations': [
              for (final (id, latitude, team) in locations)
                {
                  'participantId': id,
                  'latitude': latitude,
                  'longitude': 126.978,
                  'team': team,
                },
            ],
          },
        ),
      );

  testGame('sheriff_markers_are_gone_when_i_become_wanted', (tester) async {
    evictMarkerIcons();
    seed(round(1, wanted: 11));
    await enter(tester);
    chaserSnapshot([(12, 37.5665, 0)]);
    await tester.pump();
    await waitForMap(tester, () => markers(tester, 'chaser_').isNotEmpty);
    expect(markers(tester, 'chaser_').keys, ['chaser_12']);

    startRound(round(2, wanted: _me));
    await tester.pump();
    await tester.pump();

    // 10초 뒤의 흐림 갱신을 기다리지 않고 바로 지워야 한다
    expect(markers(tester, 'chaser_'), isEmpty);
  });

  // 수배범으로 본 보안관 위치가 남으면 이제 같은 편인 사람들이 옛 자리에 찍혀 있다
  testGame('revealed_sheriff_markers_are_gone_when_i_become_sheriff', (
    tester,
  ) async {
    evictMarkerIcons();
    seed(round(1, wanted: _me));
    await enter(tester);
    reveal([(12, 37.5600, 'POLICE')]);
    await tester.pump();
    await waitForMap(tester, () => markers(tester, 'chaser_').isNotEmpty);
    expect(markers(tester, 'chaser_').keys, ['chaser_12']);

    startRound(round(2, wanted: 12));
    await tester.pump();
    await tester.pump();

    expect(markers(tester, 'chaser_'), isEmpty);
  });

  testGame(
    'revealed_sheriff_positions_do_not_override_live_markers_when_i_am_sheriff',
    (tester) async {
      evictMarkerIcons();
      seed(round(1, wanted: 11));
      await enter(tester);
      chaserSnapshot([(12, 37.5665, 0)]);
      await tester.pump();

      reveal([(11, 37.5670, 'ROBBER'), (12, 37.5600, 'POLICE')]);
      await tester.pump();
      await waitForMap(
        tester,
        () =>
            markers(tester, 'chaser_').isNotEmpty &&
            markers(tester, 'robber_').isNotEmpty,
      );

      expect(markers(tester, 'robber_').keys, ['robber_11']);
      expect(
        markers(tester, 'chaser_')['chaser_12']!.position.latitude,
        37.5665,
      );
    },
  );

  testGame('sheriffs_are_shown_at_revealed_positions_when_i_am_wanted', (
    tester,
  ) async {
    evictMarkerIcons();
    seed(round(1, wanted: _me));
    await enter(tester);

    reveal([(_me, 37.5670, 'ROBBER'), (12, 37.5600, 'POLICE')]);
    await tester.pump();
    await waitForMap(
      tester,
      () =>
          markers(tester, 'chaser_').isNotEmpty &&
          markers(tester, 'robber_').isNotEmpty,
    );

    expect(markers(tester, 'robber_').keys, ['robber_$_me']);
    expect(markers(tester, 'chaser_').keys, ['chaser_12']);
    expect(markers(tester, 'chaser_')['chaser_12']!.position.latitude, 37.5600);
  });

  testGame('sheriff_marker_is_faded_when_its_position_is_old', (tester) async {
    evictMarkerIcons();
    seed(round(1, wanted: 11));
    await enter(tester);

    chaserSnapshot([(12, 37.5665, 11), (13, 37.5668, 3)]);
    await tester.pump();
    await waitForMap(tester, () => markers(tester, 'chaser_').length == 2);

    expect(markers(tester, 'chaser_')['chaser_13']!.alpha, 1);
    expect(markers(tester, 'chaser_')['chaser_12']!.alpha, lessThan(1));
  });

  testGame('no_marker_is_drawn_for_me_or_a_sheriff_who_left', (tester) async {
    evictMarkerIcons();
    seed(round(1, wanted: 11));
    await enter(tester);
    chaserSnapshot([(_me, 37.5665, 0), (12, 37.5666, 0), (13, 37.5668, 0)]);
    await tester.pump();
    await waitForMap(tester, () => markers(tester, 'chaser_').isNotEmpty);
    expect(markers(tester, 'chaser_').keys, ['chaser_12', 'chaser_13']);

    harness.socket.events.add(
      const GameEventModel(
        type: GameEventType.playerLeft,
        data: {'participantId': 13, 'team': 'POLICE'},
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(markers(tester, 'chaser_').keys, ['chaser_12']);
  });

  testGame('sheriff_markers_are_gone_when_game_ends', (tester) async {
    evictMarkerIcons();
    seed(round(1, wanted: 11));
    await enter(tester);
    chaserSnapshot([(12, 37.5665, 0)]);
    await tester.pump();
    await waitForMap(tester, () => markers(tester, 'chaser_').isNotEmpty);
    expect(markers(tester, 'chaser_').keys, ['chaser_12']);

    harness.socket.events.add(
      const GameEventModel(type: GameEventType.gameOver, data: {}),
    );
    await tester.pump();
    await tester.pump();

    expect(markers(tester, 'chaser_'), isEmpty);
    await advance(tester, const Duration(seconds: 5)); // 결과 팝업을 흘려보낸다
  });

  // ---- 판별 구역 ----

  /// 중심은 그대로, 반경만 [meters]인 원형 구역. 위치의 inside: false는 중심에서 33m다
  void playgroundIs(double meters) => harness.game.area = GameAreaModel(
    areaType: GameAreaType.circle,
    circle: CircleAreaModel(
      playgroundCenter: const LatLngModel(
        latitude: 37.5665,
        longitude: 126.9780,
      ),
      playgroundRadiusInMeters: meters,
      jailCenter: const LatLngModel(latitude: 37.5665, longitude: 126.9780),
      jailRadiusInMeters: 5,
    ),
  );

  double drawnRadius(WidgetTester tester) => tester
      .widget<AppMap>(find.byType(AppMap))
      .circles
      .singleWhere((c) => c.circleId.value == 'playground')
      .radius;

  /// 앱바의 "경고 n/3 · …" 줄
  Finder warnings(int count) => find.textContaining('경고 $count/3');

  // 축소를 끄고 만든 방이어도 수배범이 구역 밖에 있으면 센다
  testGame('zone_warning_counts_when_wanted_and_shrink_is_off', (tester) async {
    playgroundIs(20);
    seed(round(1, wanted: _me));
    await enter(tester);

    await harness.sendPosition(tester, inside: false);
    await advance(tester, const Duration(seconds: 21));

    expect(warnings(1), findsOneWidget);
  });

  // 1판에 15초 나가 있었고 2판에도 내가 수배범이다. 새 판 10초는 1번이 안 된다
  testGame('outside_time_starts_from_zero_when_next_round_begins', (
    tester,
  ) async {
    playgroundIs(20);
    seed(round(1, wanted: _me));
    await enter(tester);
    await harness.sendPosition(tester, inside: false);
    await advance(tester, const Duration(seconds: 15));

    startRound(round(2, wanted: _me, startedAgo: Duration.zero));
    await advance(tester, const Duration(seconds: 10));

    expect(warnings(0), findsOneWidget);
  });

  // 서 있던 자리가 새 판의 좁아진 원 밖이 됐다. 가만히 있으면 위치가 다시 오지 않는다
  testGame('zone_warning_starts_when_standing_outside_new_circle', (
    tester,
  ) async {
    playgroundIs(100);
    seed(round(1, wanted: 11, of: 2), finalRadius: 20);
    await enter(tester);
    await harness.sendPosition(tester, inside: false);
    await tester.pump();
    expect(find.byType(ZoneExitBanner), findsNothing); // 1판 원 안이다

    startRound(round(2, wanted: _me, of: 2, startedAgo: Duration.zero));
    await advance(tester, const Duration(seconds: 21));

    expect(warnings(1), findsOneWidget);
  });

  // 3판(5판 중) 도중에 들어왔다 — 100m에서 20m까지의 한가운데
  testGame('circle_matches_current_round_when_entering_mid_game', (
    tester,
  ) async {
    playgroundIs(100);
    seed(round(3, wanted: 11), finalRadius: 20);
    await enter(tester);
    await advance(tester, const Duration(seconds: 1));

    expect(drawnRadius(tester), 60);
  });

  testGame('circle_shrinks_on_map_when_next_round_begins', (tester) async {
    playgroundIs(100);
    seed(round(1, wanted: 11), finalRadius: 20);
    await enter(tester);
    expect(drawnRadius(tester), 100);

    startRound(round(2, wanted: 12, startedAgo: Duration.zero));
    await advance(tester, const Duration(seconds: 1));

    expect(drawnRadius(tester), 80);
  });

  // 1판의 강제 체포 응답이 2판에서야 왔다. 2판에 쌓아 둔 경고를 지우면 앱을 다시 켜 피할 수 있다
  testGame('saved_warnings_survive_when_old_round_force_arrest_answers_late', (
    tester,
  ) async {
    playgroundIs(20);
    final answer = harness.game.forceArrestGate = Completer<void>();
    seed(round(1, wanted: _me));
    await enter(tester);
    await harness.sendPosition(tester, inside: false);
    await advance(tester, const Duration(seconds: 61));
    expect(harness.game.forceArrests, 1);
    final second = round(2, wanted: _me, startedAgo: Duration.zero);
    startRound(second);
    await advance(tester, const Duration(seconds: 25));
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('zone_warning_round');
    final startedMs = IsoTimestampParser.parse(second.startedAt)!
        .millisecondsSinceEpoch;
    expect(saved, startsWith('1|$startedMs|'));

    answer.complete();
    await tester.pump();

    expect(prefs.getString('zone_warning_round'), saved);
  });

  // 2판이 시작될 때 설정 조회가 안 된다. 최종 반경은 들어올 때 받은 설정에 이미 있다
  testGame('new_circle_applies_when_settings_request_fails_at_round_change', (
    tester,
  ) async {
    playgroundIs(100);
    seed(round(1, wanted: 11, of: 2), finalRadius: 20);
    await enter(tester);
    await harness.sendPosition(tester, inside: false);

    harness.session.settingsFail = true;
    startRound(round(2, wanted: _me, of: 2, startedAgo: Duration.zero));
    await advance(tester, const Duration(seconds: 21));

    expect(drawnRadius(tester), 20);
    expect(warnings(1), findsOneWidget);
  });

  // 3판 도중 앱을 다시 켰다. 판 정보보다 구역·설정·위치가 먼저 왔고, 설정의 시작 시각은 1판 것이다
  testGame('stored_outside_time_is_kept_when_position_comes_before_round', (
    tester,
  ) async {
    playgroundIs(20);
    final third = round(3, wanted: _me);
    final startedMs = IsoTimestampParser.parse(third.startedAt)!
        .millisecondsSinceEpoch;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('zone_warning_round', '1|$startedMs|25.0');
    seed(third, settingsStart: gameStartedAt);
    final answer = Completer<GameStateModel>();
    // 게임 기록을 시작할 때의 첫 조회만 끝나고, 그 뒤 조회는 모두 늦는다
    harness.game
      ..stateGate = answer
      ..promptStateRequests = 1;
    await enter(tester);
    await harness.sendPosition(tester, inside: false);

    answer.complete(GameStateModel(wanted: third));
    await advance(tester, const Duration(seconds: 1));

    expect(warnings(1), findsOneWidget);
  });

  // ---- 판 전환 장면과 10초 유예 안내 ----
  // 판 길이: 1판 = 도망 60초 + 수배 180초, 2판부터 = 30초 + 180초

  testGame('grace_banner_appears_when_round_time_is_over', (tester) async {
    seed(round(1, wanted: 11, startedAgo: const Duration(seconds: 237)));
    await enter(tester);
    expect(find.text(l10n(tester).wantedGraceBanner), findsNothing);

    await advance(tester, const Duration(seconds: 4));

    expect(find.text(l10n(tester).wantedGraceBanner), findsOneWidget);
  });

  testGame('grace_banner_is_gone_when_next_round_starts', (tester) async {
    seed(round(1, wanted: 11, startedAgo: const Duration(seconds: 241)));
    await enter(tester);
    await advance(tester, const Duration(seconds: 1));
    expect(find.text(l10n(tester).wantedGraceBanner), findsOneWidget);

    startRound(round(2, wanted: 12, startedAgo: Duration.zero));
    await advance(tester, const Duration(seconds: 1));

    expect(find.text(l10n(tester).wantedGraceBanner), findsNothing);
  });

  testGame('grace_banner_is_gone_when_game_ends', (tester) async {
    seed(round(1, wanted: 11, startedAgo: const Duration(seconds: 241)));
    await enter(tester);
    await advance(tester, const Duration(seconds: 1));
    expect(find.text(l10n(tester).wantedGraceBanner), findsOneWidget);

    harness.socket.events.add(
      const GameEventModel(type: GameEventType.gameOver, data: {}),
    );
    await tester.pump();
    await tester.pump();

    expect(find.text(l10n(tester).wantedGraceBanner), findsNothing);
    await advance(tester, const Duration(seconds: 5)); // 결과 팝업을 흘려보낸다
  });

  // 끊겼다 붙으면 같은 판 알림이 다시 올 수 있다
  testGame('scene_appears_once_when_next_round_starts', (tester) async {
    seed(round(1, wanted: 11));
    await enter(tester);
    expect(find.byType(WantedRoundScene), findsNothing);
    final second = round(2, wanted: _me, startedAgo: Duration.zero).copyWith(
      previousRound: const WantedPreviousRound(
        winnerParticipantId: 12,
        reason: 'CAUGHT',
      ),
    );

    startRound(second);
    await advance(tester, const Duration(seconds: 1));
    startRound(second);
    await advance(tester, const Duration(seconds: 1));
    expect(find.byType(WantedRoundScene), findsOneWidget);
    expect(find.text(l10n(tester).wantedSceneCaught('참가자12')), findsOneWidget);

    await advance(tester, const Duration(seconds: 3));
    startRound(second);
    await advance(tester, const Duration(seconds: 1));
    expect(find.byType(WantedRoundScene), findsNothing);
  });

  testGame('menu_does_not_open_when_round_scene_covers_the_screen', (
    tester,
  ) async {
    seed(round(1, wanted: 11));
    await enter(tester);
    startRound(round(2, wanted: 12, startedAgo: Duration.zero));
    await advance(tester, const Duration(seconds: 1));

    await tester.tap(find.byType(GameFabMenu), warnIfMissed: false);
    await advance(tester, const Duration(seconds: 1));

    expect(find.text(l10n(tester).gameMenuArrest), findsNothing);
  });

  // 1판은 장면이 끝난 뒤 역할 배너 — 배너가 장면 밑에서 지나가 버리면 안 된다
  testGame('role_banner_waits_until_first_round_scene_closes', (tester) async {
    seed(round(1, wanted: _me, startedAgo: roleBannerLead));
    await enter(tester);
    expect(find.byType(WantedRoundScene), findsOneWidget);
    expect(find.byType(RoleBanner), findsNothing);

    await advance(tester, const Duration(seconds: 3));

    expect(find.byType(WantedRoundScene), findsNothing);
    expect(find.byType(RoleBanner), findsOneWidget);
  });

  // 도망 시간이 8초면 2초 만에 카운팅이 덮는다
  testGame('round_scene_is_removed_when_dispatch_countdown_covers_it', (
    tester,
  ) async {
    seed(round(1, wanted: 11), headStart: 8);
    await enter(tester);
    startRound(round(2, wanted: _me, startedAgo: Duration.zero));
    await advance(tester, const Duration(seconds: 1));
    expect(find.byType(WantedRoundScene), findsOneWidget);

    await advance(tester, const Duration(seconds: 2));

    expect(find.byType(DispatchCountdown), findsOneWidget);
    expect(find.byType(WantedRoundScene), findsNothing);
  });

  void gameOver(Map<String, dynamic> data) => harness.socket.events.add(
    GameEventModel(type: GameEventType.gameOver, data: data),
  );

  // 순위는 참가 번호(5)가 아니라 사용자 번호로 온다
  const ranks = [
    {'userId': 12, 'nickname': '일등', 'bounty': 3, 'rank': 1},
    {'userId': 77, 'nickname': '참가자5', 'bounty': 1, 'rank': 2},
  ];

  /// `GAME_OVER`의 data
  const rankingData = {
    'wanted': {'rankings': ranks, 'rounds': <Map<String, dynamic>>[]},
  };

  /// 결과 조회 응답의 순위 부분
  const rankingResponse = {'wantedRankings': ranks};

  const second = Duration(seconds: 1);

  /// 결과 조회 API의 HTTP 경계
  void resultApiAnswers(Object body, {int status = 200, Future<void>? after}) =>
      container.read(gameResultDioProvider).httpClientAdapter = _ResultServer(
        body,
        status,
        after,
      );

  testGame(
    'ranking_appears_when_game_over_carries_ranking_without_winner_team',
    (tester) async {
      seed(round(1, wanted: 11));
      await enter(tester);

      gameOver(rankingData);
      await advance(tester, const Duration(seconds: 1));

      expect(find.byType(WantedResultView), findsOneWidget);
      expect(find.text('일등'), findsOneWidget);
      expect(find.byType(GameOverResultDialog), findsNothing);
    },
  );

  testGame('ranking_appears_when_one_round_record_is_broken', (tester) async {
    seed(round(1, wanted: 11));
    await enter(tester);

    gameOver({
      'wanted': {
        'rankings': ranks,
        'rounds': [
          {'wantedRound': 1},
          {'wantedRound': 2, 'runnerUserId': 12, 'bounty': 1},
        ],
      },
    });
    await advance(tester, second);

    expect(find.text('일등'), findsOneWidget);
    expect(find.text(l10n(tester).wantedResultRoundWanted(1)), findsNothing);
    expect(find.text(l10n(tester).wantedResultRoundWanted(2)), findsOneWidget);
  });

  testGame('ranking_is_fetched_when_game_over_has_only_result_id', (
    tester,
  ) async {
    seed(round(1, wanted: 11));
    await enter(tester);
    resultApiAnswers({
      ...rankingResponse,
      'durationSeconds': 900,
      'totalArrestCount': 3,
      'remainingRobberCount': 0,
    });

    gameOver({'gameResultId': 7});
    await advance(tester, const Duration(seconds: 1));

    expect(find.text('일등'), findsOneWidget);
  });

  testGame('game_over_loading_stays_until_the_ranking_response_arrives', (
    tester,
  ) async {
    seed(round(1, wanted: 11));
    await enter(tester);
    final response = Completer<void>();
    resultApiAnswers({
      ...rankingResponse,
      'durationSeconds': 900,
      'totalArrestCount': 3,
      'remainingRobberCount': 0,
    }, after: response.future);

    gameOver({'gameResultId': 7});
    await advance(tester, const Duration(seconds: 5));
    await tester.binding.handlePopRoute();
    await advance(tester, const Duration(seconds: 1));

    expect(find.byType(LoadingContentView), findsOneWidget);
    expect(find.text(l10n(tester).gameOverBannerTitle), findsOneWidget);

    response.complete();
    await advance(tester, const Duration(seconds: 2));

    expect(find.byType(LoadingContentView), findsNothing);
    expect(find.text('일등'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('review_prompt_finished_games'), 1);
  });

  testGame('plain_game_over_notice_appears_when_ranking_has_unknown_shape', (
    tester,
  ) async {
    seed(round(1, wanted: 11));
    await enter(tester);

    gameOver({
      'wanted': {
        'rankings': [
          {'nickname': 'x'},
        ],
      },
    });
    await advance(tester, const Duration(seconds: 1));

    expect(find.text(l10n(tester).gameOverFallbackMessage), findsOneWidget);
    expect(find.text(l10n(tester).buttonPlayAgain), findsOneWidget);
    expect(find.byType(WantedResultView), findsNothing);
  });

  testGame('plain_game_over_notice_appears_when_ranking_cannot_be_fetched', (
    tester,
  ) async {
    seed(round(1, wanted: 11));
    await enter(tester);
    resultApiAnswers({'title': ''}, status: 500);

    gameOver({'gameResultId': 7, 'winnerTeam': 'POLICE'});
    // 다른 모드의 3초 종료 연출에도 같은 문장이 있다 — 그 뒤에 남는 화면을 본다
    await advance(tester, const Duration(seconds: 5));

    expect(find.text(l10n(tester).gameOverFallbackMessage), findsOneWidget);
    expect(find.text(l10n(tester).buttonPlayAgain), findsOneWidget);
    expect(find.byType(GameOverResultDialog), findsNothing);
    expect(find.byType(WantedResultView), findsNothing);
  });

  testGame('finished_game_is_counted_for_review_when_no_team_wins', (
    tester,
  ) async {
    seed(round(1, wanted: 11));
    await enter(tester);
    resultApiAnswers({'title': ''}, status: 500);

    gameOver({...rankingData, 'gameResultId': 7});
    await advance(tester, const Duration(seconds: 1));

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getInt('review_prompt_finished_games'), 1);
  });

  testGame('no_result_screen_appears_when_a_round_changes', (tester) async {
    seed(round(1, wanted: 11));
    await enter(tester);

    startRound(round(2, wanted: 12, startedAgo: Duration.zero));
    await advance(tester, const Duration(seconds: 1));

    expect(find.byType(WantedResultView), findsNothing);
    expect(find.text(l10n(tester).gameOverBannerTitle), findsNothing);
  });

  // ---- 문구 ----

  /// 그려진 글자를 [seen]에 모으며 [d]만큼 흘려보낸다. 배너·스낵바는 잠깐 떠서 매번 모은다
  Future<void> watch(WidgetTester tester, Set<String> seen, Duration d) async {
    for (var i = 0; i <= d.inMilliseconds ~/ 500; i++) {
      seen.addAll(
        tester
            .widgetList<RichText>(find.byType(RichText))
            .map((w) => w.text.toPlainText()),
      );
      await tester.pump(const Duration(milliseconds: 500));
    }
  }

  Iterable<String> copOrRobberWords(Iterable<String> seen) =>
      seen.where((t) => t.contains('경찰') || t.contains('도둑'));

  /// 배너·채팅 문구는 기기 언어를 따른다 — 한국어로 고정한다
  Future<void> speakKorean() =>
      container.read(appLocaleProvider.notifier).setLocale(const Locale('ko'));

  Future<void> openParticipantsAndClose(
    WidgetTester tester,
    Set<String> seen,
  ) async {
    await tapFloatingMenuItem(tester, l10n(tester).gameMenuParticipants);
    await watch(tester, seen, second);
    expect(find.byType(ParticipantOverlay), findsOneWidget);
    await tester.tap(
      find.descendant(
        of: find.byType(AppTopBar),
        matching: find.byType(PreviousButton),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
  }

  testGame(
    'wanted_screen_shows_no_cop_or_robber_words_when_playing_as_sheriff',
    (tester) async {
      fakeCamera();
      harness.chat.acceptConnect = true;
      harness.mapbox.creationGate = null;
      harness.radio.rejectWith = null;
      await speakKorean();
      seed(
        round(1, wanted: 11, startedAgo: const Duration(seconds: 5)),
        radio: true,
      );
      await enter(tester);
      final seen = <String>{};
      // 역할 배너와 도망 시간
      await watch(tester, seen, const Duration(seconds: 8));
      await tapFloatingMenuItem(tester, l10n(tester).gameMenuArrest);
      await watch(tester, seen, second);
      await tester.tap(find.byType(RadioPttButton));
      await watch(tester, seen, second);
      await openParticipantsAndClose(tester, seen);
      // 출동
      await watch(tester, seen, const Duration(seconds: 60));
      // 좌표를 켜고 지도를 길게 눌러 핑 — 팀 채팅에 안내 문장이 남는다
      await tapFloatingMenuItem(tester, l10n(tester).gameMenuGrid);
      tester.widget<AppMap>(find.byType(AppMap)).onLongPress!(
        const LatLng(37.5665, 126.978),
      );
      await tester.pump();
      await tester.pump();
      await tester.tap(find.text(l10n(tester).pingFound));
      await watch(tester, seen, second);
      final pingChat = harness.chat.client.sent.map((m) => m.$2).join();
      expect(pingChat, contains('봤어요'));
      reveal([(11, 37.5670, 'ROBBER'), (12, 37.5600, 'POLICE')]);
      await watch(tester, seen, const Duration(seconds: 5));
      // 2판. 도망 시간(30초)이 이미 지난 채로 받아 바로 검거할 수 있다
      startRound(round(2, wanted: 12, startedAgo: const Duration(seconds: 45)));
      await watch(tester, seen, const Duration(seconds: 8));
      await openScanner(tester);
      await watch(tester, seen, second);
      final scan = scanner(tester, wanted: 12);
      scan();
      await watch(tester, seen, second);
      arrest(12, by: 13);
      await watch(tester, seen, const Duration(seconds: 3));
      // 방금 잡힌 수배범의 QR을 한 번 더 읽었다
      await openScanner(tester);
      scanner(tester, wanted: 12)();
      await watch(tester, seen, const Duration(seconds: 3));

      expect(seen.join('\n'), contains('수배범')); // 글자를 실제로 모았다
      expect(copOrRobberWords([...seen, pingChat, ...chatMessages()]), isEmpty);
    },
  );

  testGame(
    'wanted_screen_shows_no_cop_or_robber_words_when_playing_as_wanted',
    (tester) async {
      await speakKorean();
      seed(round(1, wanted: _me, startedAgo: const Duration(seconds: 5)));
      await enter(tester);
      final seen = <String>{};
      await watch(tester, seen, const Duration(seconds: 8));
      await tapFloatingMenuItem(tester, l10n(tester).gameMenuMyQr);
      await watch(tester, seen, second);
      await tester.tap(find.text(l10n(tester).buttonClose));
      await tester.pump(const Duration(milliseconds: 500));
      await openParticipantsAndClose(tester, seen);
      await watch(tester, seen, const Duration(seconds: 60));
      reveal([(_me, 37.5670, 'ROBBER'), (12, 37.5600, 'POLICE')]);
      await watch(tester, seen, const Duration(seconds: 5));
      arrest(_me);
      await watch(tester, seen, const Duration(seconds: 3));

      expect(seen.join('\n'), contains('수배범'));
      expect(copOrRobberWords([...seen, ...chatMessages()]), isEmpty);
    },
  );

  /// 게임 중 서버가 보낼 수 있는 이벤트의 data. switch라서 종류가 늘면 여기서 컴파일이 막힌다
  Map<String, dynamic>? serverData(GameEventType type) => switch (type) {
    GameEventType.start => {'startTime': clock.now().toIso8601String()},
    GameEventType.policeMoveStart => {},
    GameEventType.locationReveal || GameEventType.robberLocationReveal => {
      'locations': [
        {
          'participantId': 11,
          'latitude': 37.5670,
          'longitude': 126.978,
          'team': 'ROBBER',
        },
      ],
    },
    GameEventType.playerLeft => {'participantId': 13, 'team': 'POLICE'},
    // 현상수배에는 감옥이 없지만 서버가 잘못 보내도 옛 역할 이름이 뜨면 안 된다
    GameEventType.escape => {
      'escapedThief': {'participantId': 11, 'nickname': '참가자11'},
    },
    GameEventType.arrest => {
      'police': {'participantId': 12, 'nickname': '참가자12'},
      'robber': {'participantId': 11, 'nickname': '참가자11'},
      'remainingThieves': 0,
    },
    // 판 시작·게임 종료는 시나리오가 따로 보낸다
    GameEventType.wantedRoundStart ||
    GameEventType.gameOver ||
    GameEventType.unknown => null,
  };

  for (final (role, wanted) in [('sheriff', 11), ('wanted', _me)]) {
    testGame(
      'wanted_screen_shows_no_cop_or_robber_words_when_server_sends_every_event_as_$role',
      (tester) async {
        await speakKorean();
        seed(round(1, wanted: wanted, startedAgo: const Duration(seconds: 5)));
        await enter(tester);
        final seen = <String>{};
        await watch(tester, seen, const Duration(seconds: 8));
        for (final type in GameEventType.values) {
          final data = serverData(type);
          if (data == null) continue;
          harness.socket.events.add(GameEventModel(type: type, data: data));
          await watch(tester, seen, const Duration(seconds: 2));
        }
        final messages = chatMessages().toList(); // 게임이 끝나면 채팅이 정리된다
        gameOver(rankingData);
        await watch(tester, seen, const Duration(seconds: 3));

        expect(find.byType(WantedResultView), findsOneWidget);
        expect(messages.join('\n'), contains('수배범')); // 글자를 실제로 모았다
        expect(copOrRobberWords([...seen, ...messages]), isEmpty);
      },
    );
  }

  testGame('rules_button_shows_wanted_rules_when_wanted_mode', (tester) async {
    seed(round(1, wanted: 11));
    await enter(tester);

    await tester.tap(find.byTooltip(l10n(tester).titleGameRules));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(WantedRulesPage), findsOneWidget);
    expect(find.byType(ChaseScene), findsNothing);
    expect(find.text('두 가지 역할'), findsOneWidget);
    // 이 방의 설정값
    for (final value in ['5판', '3분', '30초', '1분마다']) {
      expect(find.text(value), findsOneWidget, reason: value);
    }
  });

  // 축소를 켠 방에서 게임 중 규칙을 다시 열면, 대기방에서 본 것처럼 축소 규칙이 있어야 한다
  testGame('rules_keep_shrink_rule_when_room_has_shrink_on', (tester) async {
    seed(round(1, wanted: 11), finalRadius: 100);
    await enter(tester);

    await tester.tap(find.byTooltip(l10n(tester).titleGameRules));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(
      find.text(l10n(tester).wantedRulesZoneNote, skipOffstage: false),
      findsOneWidget,
    );
  });

  // ---- 끊겼다 돌아온 경우 ----

  // 1판 10초 유예 중에 끊겼고 돌아오니 2판이다. 1판의 마커·유예 배너가 남으면 안 된다
  testGame(
    'old_markers_and_grace_banner_are_gone_when_reconnected_in_next_round',
    (tester) async {
      evictMarkerIcons();
      seed(round(1, wanted: 11, startedAgo: const Duration(seconds: 237)));
      await enter(tester);
      chaserSnapshot([(12, 37.5665, 0)]);
      await tester.pump();
      await waitForMap(tester, () => markers(tester, 'chaser_').isNotEmpty);
      await advance(tester, const Duration(seconds: 4));
      expect(markers(tester, 'chaser_').keys, ['chaser_12']);
      expect(find.text(l10n(tester).wantedGraceBanner), findsOneWidget);

      harness.socket.emit(StompConnectionState.disconnected);
      await tester.pump();
      serverIsAt(round(2, wanted: _me, startedAgo: second));
      await advance(tester, const Duration(seconds: 3)); // 자동 재연결

      expect(container.read(gameParticipantProvider)!.wantedRound, 2);
      expect(markers(tester, 'chaser_'), isEmpty);
      expect(find.text(l10n(tester).wantedGraceBanner), findsNothing);
      expect(menu(tester), contains(l10n(tester).gameMenuMyQr));
    },
  );

  // ---- 들어올 때 방 설정을 못 받은 경우 ----

  /// 신호가 나쁜 곳에서 들어왔다. 대기방이 넘겨준 분 값만 있고 이 방의 규칙은 아직 모른다
  Future<void> enterWithoutRules(
    WidgetTester tester,
    WantedRoundModel current,
  ) async {
    seed(current);
    container
        .read(gameParticipantProvider.notifier)
        .initFromLobby(
          participantId: _me,
          roundTimeMinutes: 30,
          policeWaitMinutes: 5,
          locationRevealIntervalMinutes: 5,
        );
    settingsFail();
    await enter(tester);
    expect(container.read(gameParticipantProvider)!.wanted, isNull);
  }

  /// 신호가 돌아와 다음 재시도(5초 간격)가 성공했다
  Future<void> rulesArrive(WidgetTester tester) async {
    harness.session.settingsFail = false;
    await advance(tester, const Duration(seconds: 6));
  }

  testGame('sheriff_can_arrest_in_next_round_when_rules_arrive_after_entry', (
    tester,
  ) async {
    fakeCamera();
    await enterWithoutRules(tester, round(1, wanted: 11));
    await rulesArrive(tester);

    // 2판의 도망 시간(30초)은 지났다
    startRound(round(2, wanted: 12, startedAgo: const Duration(seconds: 45)));
    await advance(tester, second);

    await openScanner(tester);
  });

  testGame('sheriff_can_arrest_in_same_round_when_rules_arrive_midway', (
    tester,
  ) async {
    fakeCamera();
    await enterWithoutRules(tester, round(1, wanted: 11));
    await rulesArrive(tester);

    await openScanner(tester);
  });

  // 24초부터 카운팅이다. 규칙은 15초쯤에 왔다
  testGame('dispatch_countdown_appears_on_time_when_rules_arrive_midway', (
    tester,
  ) async {
    await enterWithoutRules(
      tester,
      round(2, wanted: 11, startedAgo: const Duration(seconds: 10)),
    );
    await rulesArrive(tester);
    expect(find.byType(DispatchCountdown), findsNothing);

    await advance(tester, const Duration(seconds: 10));

    expect(find.byType(DispatchCountdown), findsOneWidget);
  });

  // 1판은 240초다
  testGame('grace_banner_appears_on_time_when_rules_arrive_midway', (
    tester,
  ) async {
    await enterWithoutRules(
      tester,
      round(1, wanted: 11, startedAgo: const Duration(seconds: 230)),
    );
    await rulesArrive(tester);
    expect(find.text(l10n(tester).wantedGraceBanner), findsNothing);

    await advance(tester, const Duration(seconds: 6));

    expect(find.text(l10n(tester).wantedGraceBanner), findsOneWidget);
  });

  // 무전은 도망 시간이 끝나야 들어간다. 5분으로 잡아 둔 예약이 남으면 판이 끝나도록 조용하다
  testGame('radio_joins_when_rules_arrive_midway', (tester) async {
    harness.radio.rejectWith = null;
    await enterWithoutRules(tester, round(1, wanted: 11));
    container
        .read(gameParticipantProvider.notifier)
        .updateSettings(radioEnabled: true);
    harness.session.settings = harness.session.settings.copyWith(
      radioEnabled: true,
    );

    await rulesArrive(tester);

    expect(harness.radio.tokenRequests, greaterThan(0));
  });

  testGame('arrested_list_is_kept_when_rules_arrive_midway', (tester) async {
    await enterWithoutRules(tester, round(1, wanted: 11));
    arrest(11);
    await tester.pump();

    await rulesArrive(tester);

    expect(container.read(gameParticipantProvider)!.wanted, isNotNull);
    expect(container.read(gameEventProvider).arrestedParticipantIds, {11});
  });

  // 앱을 껐다 켜기 전에 이번 판에서 25초 나가 있었다
  testGame('stored_outside_time_is_kept_when_rules_arrive_midway', (
    tester,
  ) async {
    playgroundIs(20);
    final current = round(2, wanted: _me);
    final startedMs = IsoTimestampParser.parse(current.startedAt)!
        .millisecondsSinceEpoch;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('zone_warning_round', '1|$startedMs|25.0');
    await enterWithoutRules(tester, current);
    await harness.sendPosition(tester, inside: false);

    await rulesArrive(tester);

    expect(warnings(1), findsOneWidget);
  });

  // 판이 바뀌며 규칙도 함께 왔다. 떠 있던 전환 장면이 처음부터 다시 돌거나 끝난 뒤 또 뜨면 안 된다
  testGame('round_scene_plays_once_when_rules_arrive_during_it', (
    tester,
  ) async {
    await enterWithoutRules(tester, round(1, wanted: 11));
    harness.session.settingsFail = false;
    final settings = harness.session.settingsGate = Completer<void>();
    startRound(round(2, wanted: 12, startedAgo: Duration.zero));
    await advance(tester, second);
    final scene = tester.state(find.byType(WantedRoundScene));

    settings.complete();
    await advance(tester, second);
    expect(container.read(gameParticipantProvider)!.wanted, isNotNull);
    expect(tester.state(find.byType(WantedRoundScene)), same(scene));

    await advance(tester, const Duration(seconds: 3));
    expect(find.byType(WantedRoundScene), findsNothing);
  });

  // 앱을 껐다 켰는데 설정도 판 정보도 못 받아 무슨 모드인지조차 모른다
  testGame('sheriff_can_arrest_when_app_reopens_without_any_response', (
    tester,
  ) async {
    fakeCamera();
    playgroundIs(100);
    final current = round(2, wanted: 11);
    seed(current, finalRadius: 20);
    settingsFail();
    harness.game.state = null;
    container.read(gameParticipantProvider.notifier).clear();
    await harness.mount(tester, team: 'POLICE', size: const Size(393, 852));
    expect(container.read(gameParticipantProvider), isNull);

    serverIsAt(current);
    await rulesArrive(tester);

    expect(container.read(gameParticipantProvider)!.wantedRound, 2);
    expect(drawnRadius(tester), 80);
    await openScanner(tester);
  });

  // 위치 권한을 켜고 다시 들어오며 규칙을 받은 경우도 같다
  testGame('dispatch_countdown_is_on_time_when_rules_arrive_on_reentry', (
    tester,
  ) async {
    harness.game.areaGate = Completer<GameAreaModel>();
    await enterWithoutRules(
      tester,
      round(2, wanted: 11, startedAgo: const Duration(seconds: 10)),
    );
    await turnOffLocation(tester);
    harness.session.settingsFail = false;
    harness.location.permission = LocationPermission.always;
    tester.widget<AppDialog>(find.byType(AppDialog)).onConfirm!();

    await advance(tester, const Duration(seconds: 16));

    expect(find.byType(DispatchCountdown), findsOneWidget);
  });

  // 구역 조회까지 실패하면 5초 재시도가 돌지 않는다
  testGame('sheriff_can_arrest_in_next_round_when_zone_also_failed_on_entry', (
    tester,
  ) async {
    fakeCamera();
    final area = harness.game.areaGate = Completer<GameAreaModel>();
    await enterWithoutRules(tester, round(1, wanted: 11));
    area.completeError(Exception('area not available'));
    await rulesArrive(tester);

    startRound(round(2, wanted: 12, startedAgo: const Duration(seconds: 45)));
    await advance(tester, second);

    await openScanner(tester);
  });

  // ---- 나가기가 실패한 경우 ----

  /// 나가기를 눌렀는데 응답이 늦다. 돌려받은 함수를 부르면 요청이 실패로 끝난다
  Future<void Function()> leaveOnSlowNetwork(WidgetTester tester) async {
    final answer = harness.session.leaveGate = Completer<LeaveGameResponse>();
    await tester.binding.handlePopRoute();
    await advance(tester, second);
    await tester.tap(
      find.descendant(
        of: find.byType(AppDialog),
        matching: find.text(l10n(tester).buttonLeave),
      ),
    );
    await advance(tester, second);
    return () => answer.completeError(Exception('leave failed'));
  }

  testGame('roster_is_synced_when_round_changed_while_leaving_failed', (
    tester,
  ) async {
    seed(round(1, wanted: 11));
    await enter(tester);
    final failLeaving = await leaveOnSlowNetwork(tester);
    // 13번은 1판이 끝나기 전에 나갔다
    final next = round(2, wanted: 12);
    startRound(next);
    serverIsAt(next, people: [5, 11, 12]);
    await advance(tester, second);

    failLeaving();
    await advance(tester, second);

    expect(container.read(gameEventProvider).policeParticipantIds, {5, 11});
  });

  // 참가 정보도 못 받은 채 나가는 중이다. 여기서 만들면 나간 뒤 다음 방까지 남는다
  testGame('participant_is_not_created_when_round_changes_while_leaving', (
    tester,
  ) async {
    seed(round(1, wanted: 11));
    settingsFail();
    harness.game.state = null;
    container.read(gameParticipantProvider.notifier).clear();
    await harness.mount(tester, team: 'POLICE', size: const Size(393, 852));
    final failLeaving = await leaveOnSlowNetwork(tester);

    startRound(round(2, wanted: 12));
    await advance(tester, second);
    expect(container.read(gameParticipantProvider), isNull);

    // 나가기가 실패해 남으면 그때 만든다
    failLeaving();
    await advance(tester, second);
    expect(container.read(gameParticipantProvider)?.wantedRound, 2);
  });

  // 연결이 끊긴 사이 OS가 위치 스트림까지 끝냈다
  testGame('new_position_is_sent_when_gps_stream_died_before_reconnect', (
    tester,
  ) async {
    seed(round(1, wanted: 11));
    await enter(tester);
    harness.socket.emit(StompConnectionState.disconnected);
    await harness.location.endStream();
    await tester.pump();
    harness.socket.emit(StompConnectionState.connected);
    await advance(tester, second);

    await harness.sendPosition(tester, inside: false);
    await advance(tester, const Duration(seconds: 2));

    expect(uploads().last['latitude'], 37.5668);
  });

  // ---- 유예 안내가 비켜 주는 때 ----

  testGame('new_notice_is_shown_when_grace_is_over', (tester) async {
    seed(round(1, wanted: 11, startedAgo: const Duration(seconds: 241)));
    await enter(tester);
    expect(find.text(l10n(tester).wantedGraceBanner), findsOneWidget);
    // 다음 판 알림이 늦는다
    await advance(tester, const Duration(seconds: 10));

    container.read(gameEventProvider.notifier).setBannerMessage('다음 공지');
    await tester.pump();
    await tester.pump();

    expect(find.text('다음 공지'), findsOneWidget);
    expect(find.text(l10n(tester).wantedGraceBanner), findsNothing);
  });

  testGame('grace_banner_is_not_shown_when_entering_after_grace', (
    tester,
  ) async {
    seed(round(1, wanted: 11, startedAgo: const Duration(seconds: 251)));
    await enter(tester);
    await advance(tester, second);

    expect(find.text(l10n(tester).wantedGraceBanner), findsNothing);
  });

  // ---- 판이 넘어갈 때 남으면 안 되는 것 ----

  // 스캐너를 켠 채 설정에 다녀와 위치 안내가 그 위에 떴다. 판이 넘어간 뒤 안내가 닫히면
  // 지난 판 스캐너가 드러나는데, 거기서 읽은 QR은 조용히 버려진다
  testGame('scanner_under_location_notice_closes_when_round_changes', (
    tester,
  ) async {
    fakeCamera();
    seed(round(1, wanted: 11));
    await enter(tester);
    await openScanner(tester);
    await turnOffLocation(tester);

    startRound(round(2, wanted: 12, startedAgo: Duration.zero));
    await advance(tester, second);

    expect(
      find.byType(QrScannerPage<QrPayload>, skipOffstage: false),
      findsNothing,
    );
    expect(find.byType(AppDialog), findsOneWidget);
  });

  // 채팅 푸시를 눌러 돌아온 순간 내가 수배범이 됐다. 남아 있으면 다음 판에 채팅이 저절로 열린다
  testGame('pending_chat_request_is_dropped_when_i_become_wanted', (
    tester,
  ) async {
    seed(round(1, wanted: 11));
    await enter(tester);

    startRound(round(2, wanted: _me));
    container.read(openGameChatPushProvider.notifier).state =
        const GameChatPushEvent(gameId: 1, scope: 'TEAM');
    await tester.pump();
    await tester.pump();

    expect(container.read(openGameChatPushProvider), isNull);
  });

  for (final (role, before, after, vibrations) in [
    ('i_become_wanted', 11, _me, 1),
    ('i_become_sheriff', _me, 11, 1),
    ('i_stay_sheriff', 11, 12, 0),
  ]) {
    testGame('phone_vibrates_${vibrations}_times_when_$role', (tester) async {
      final plugin = await installVibration();
      seed(round(1, wanted: before));
      await enter(tester);
      expect(plugin.vibrateCalls, 0); // 처음 들어올 때는 울리지 않는다

      startRound(round(2, wanted: after));
      await advance(tester, second);

      expect(plugin.vibrateCalls, vibrations);
    });
  }

  testGame('sheriff_markers_are_gone_when_reconnect_skips_a_round', (
    tester,
  ) async {
    evictMarkerIcons();
    seed(round(1, wanted: 11));
    await enter(tester);
    chaserSnapshot([(12, 37.5665, 0)]);
    await tester.pump();
    await waitForMap(tester, () => markers(tester, 'chaser_').isNotEmpty);
    expect(markers(tester, 'chaser_').keys, ['chaser_12']);

    harness.socket.emit(StompConnectionState.disconnected);
    await tester.pump();
    serverIsAt(round(3, wanted: 13));
    harness.socket.emit(StompConnectionState.connected);
    await advance(tester, second);

    expect(container.read(gameParticipantProvider)!.wantedRound, 3);
    expect(markers(tester, 'chaser_'), isEmpty);
  });

  testGame('location_is_sent_when_i_am_wanted', (tester) async {
    seed(round(1, wanted: _me));
    await enter(tester);
    await harness.sendPosition(tester, inside: false);

    await advance(tester, const Duration(seconds: 2));

    expect(uploads().last['latitude'], 37.5668);
  });

  // 좁아질 원이 없는 구역이어도 수배범이 밖에 있으면 센다. 폭 22m라 위치(33m 북쪽)는 밖이다
  testGame('zone_warning_counts_when_playground_is_polygon', (tester) async {
    harness.game.area = const GameAreaModel(
      areaType: GameAreaType.polygon,
      polygon: PolygonAreaModel(
        playgroundPolygon: [
          LatLngModel(latitude: 37.5664, longitude: 126.9779),
          LatLngModel(latitude: 37.5666, longitude: 126.9779),
          LatLngModel(latitude: 37.5666, longitude: 126.9781),
          LatLngModel(latitude: 37.5664, longitude: 126.9781),
        ],
      ),
    );
    seed(round(1, wanted: _me));
    await enter(tester);

    await harness.sendPosition(tester, inside: false);
    await advance(tester, const Duration(seconds: 21));

    expect(warnings(1), findsOneWidget);
  });

  // ---- 판 전환 장면이 떠 있는 동안 ----

  testGame('ranking_replaces_scene_when_game_ends_during_it', (tester) async {
    seed(round(1, wanted: 11));
    await enter(tester);
    startRound(round(2, wanted: 12, startedAgo: Duration.zero));
    await advance(tester, second);
    expect(find.byType(WantedRoundScene), findsOneWidget);

    gameOver(rankingData);
    await advance(tester, second);

    expect(find.byType(WantedRoundScene, skipOffstage: false), findsNothing);
    expect(find.text('일등'), findsOneWidget);
  });

  // 2판이 시작되자마자 수배범 12번이 나가 바로 3판이 됐다
  testGame('scene_tells_latest_round_when_rounds_change_back_to_back', (
    tester,
  ) async {
    WantedRoundModel after(int number, int winner, {required int wanted}) =>
        round(number, wanted: wanted, startedAgo: Duration.zero).copyWith(
          previousRound: WantedPreviousRound(
            winnerParticipantId: winner,
            reason: 'CAUGHT',
          ),
        );
    seed(round(1, wanted: 11));
    await enter(tester);
    startRound(after(2, 12, wanted: 12));
    await advance(tester, second);
    expect(find.text(l10n(tester).wantedSceneCaught('참가자12')), findsOneWidget);

    startRound(after(3, 13, wanted: 11));
    await advance(tester, second);

    expect(find.byType(WantedRoundScene), findsOneWidget);
    expect(find.text(l10n(tester).wantedSceneCaught('참가자13')), findsOneWidget);
    // 두 번째 장면도 제 시간(4초)에 닫힌다
    await advance(tester, const Duration(seconds: 4));
    expect(find.byType(WantedRoundScene), findsNothing);
  });

  // ---- 순위 화면에서 나가기 ----

  /// 두 번째로 끝낸 판이고 순위 화면이 떠 있다. 이긴 판이면 나갈 때 리뷰를 부탁한다
  Future<void> finishSecondGame(
    WidgetTester tester, {
    required int myRank,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('review_prompt_finished_games', 1);
    // 화면이 닫히며 채팅을 정리할 때 provider가 먼저 없어진다(모든 모드가 같다). 이 테스트와 무관해 붙잡아 둔다
    container.listen(chatProvider, (_, _) {});
    seed(round(1, wanted: 11));
    await harness.mount(
      tester,
      team: 'POLICE',
      size: const Size(393, 852),
      canLeave: true,
    );
    resultApiAnswers({'title': ''}, status: 500);
    gameOver({
      'gameResultId': 7,
      'wanted': {
        'rankings': [
          {'userId': 77, 'nickname': '참가자5', 'bounty': 9, 'rank': myRank},
        ],
      },
    });
    await advance(tester, second);
    expect(find.byType(WantedResultView), findsOneWidget);
  }

  for (final (rank, isAsked) in [(1, true), (2, false)]) {
    testGame(
      'review_is_${isAsked ? '' : 'not_'}asked_when_leaving_after_rank_$rank',
      (tester) async {
        await finishSecondGame(tester, myRank: rank);

        await tester.tap(find.text(l10n(tester).buttonGoHome));
        await advance(tester, second);

        final prefs = await SharedPreferences.getInstance();
        expect(prefs.getInt('review_prompt_finished_games'), 2);
        expect(prefs.containsKey('review_prompt_last_requested_at'), isAsked);
      },
    );
  }

  testGame('home_opens_when_home_is_tapped_on_ranking', (tester) async {
    await finishSecondGame(tester, myRank: 2);

    await tester.tap(find.text(l10n(tester).buttonGoHome));
    await advance(tester, second);

    expect(find.text('/home'), findsOneWidget);
    expect(find.byType(WantedResultView), findsNothing);
    expect(container.read(gameParticipantProvider), isNull);
  });

  testGame('waiting_room_opens_when_play_again_is_tapped_on_ranking', (
    tester,
  ) async {
    await finishSecondGame(tester, myRank: 2);

    await tester.tap(find.text(l10n(tester).buttonPlayAgain));
    await advance(tester, second);

    expect(find.text('/waiting-room/1'), findsOneWidget);
    expect(find.byType(WantedResultView), findsNothing);
  });

  testGame('ranking_text_is_shared_when_share_is_tapped', (tester) async {
    // 공유 시트는 플랫폼 채널 경계
    const channel = MethodChannel('dev.fluttercommunity.plus/share');
    final messenger = tester.binding.defaultBinaryMessenger;
    final shared = <String>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      shared.add((call.arguments as Map)['text'] as String);
      return 'dev.fluttercommunity.plus/share/unavailable';
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    await finishSecondGame(tester, myRank: 2);

    await tester.tap(find.byTooltip(l10n(tester).buttonShare));
    await advance(tester, second);

    expect(shared.single.split('\n'), ['현상수배 순위', '2위 참가자5 · 현상금 9']);
    expect(find.byType(WantedResultView), findsOneWidget);
  });

  // 구역을 못 받아 판이 바뀔 때 규칙을 다시 물었는데, 응답보다 게임 종료가 먼저 왔다
  testGame('countdown_stays_closed_when_rules_arrive_after_game_over', (
    tester,
  ) async {
    final area = harness.game.areaGate = Completer<GameAreaModel>();
    await enterWithoutRules(tester, round(1, wanted: 11));
    area.completeError(Exception('area not available'));
    harness.session.settingsFail = false;
    final settings = harness.session.settingsGate = Completer<void>();
    startRound(round(2, wanted: 12, startedAgo: const Duration(seconds: 24)));
    await advance(tester, second);
    gameOver(rankingData);
    await advance(tester, second);

    settings.complete();
    await advance(tester, second);

    expect(find.byType(DispatchCountdown, skipOffstage: false), findsNothing);
  });
}

class _ResultServer implements HttpClientAdapter {
  _ResultServer(this.body, this.status, this.after);

  final Object body;
  final int status;

  /// 있으면 이 완료를 기다렸다가 답한다 — 느린 망
  final Future<void>? after;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    await after;
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
