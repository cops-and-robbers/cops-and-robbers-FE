import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/features/game/domain/entities/area_shape.dart';
import 'package:cops_and_robbers/features/session/data/datasources/session_remote_datasource.dart';
import 'package:cops_and_robbers/features/session/data/models/game_create_request_model.dart';
import 'package:cops_and_robbers/features/session/data/models/game_settings_response.dart';
import 'package:cops_and_robbers/features/session/domain/entities/wanted_settings.dart';
import 'package:cops_and_robbers/features/session/presentation/pages/game_settings_edit_page.dart';
import 'package:cops_and_robbers/features/session/presentation/pages/game_settings_page.dart';
import 'package:cops_and_robbers/features/session/presentation/providers/game_participant_provider.dart';
import 'package:cops_and_robbers/features/session/presentation/providers/session_provider.dart';
import 'package:cops_and_robbers/features/session/presentation/widgets/wanted_settings_editor.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:flutter/cupertino.dart' show CupertinoPicker;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../pages/creation_flow_fakes.dart';

/// HTTP 경계만 가짜 — PUT /settings 본문을 기록한다.
class _FakeRemote extends Fake implements SessionRemoteDataSource {
  final sent = <GameSettingsRequestModel>[];

  @override
  Future<GameSettingsResponse> updateGameSettings(
    int gameId,
    GameSettingsRequestModel request,
  ) async {
    sent.add(request);
    return _room();
  }
}

/// 서버가 현상수배 방에 채워 보내는 분 필드(30/5/5)를 그대로 둔 응답
GameSettingsResponse _room({
  WantedSettings? wanted,
  int maxParticipants = 10,
}) => GameSettingsResponse(
  roundDurationMinutes: 30,
  locationRevealIntervalMinutes: 5,
  policeWaitMinutes: 5,
  maxParticipants: maxParticipants,
  gameMode: GameMode.wanted,
  wanted: wanted,
);

/// 위젯이 내보낸 값을 되먹여 주는 부모 — 화면들이 쓰는 방식과 같다
Future<List<(int, WantedSettings)>> _pumpEditor(
  WidgetTester tester, {
  int participants = 10,
  WantedSettings? settings,
}) async {
  final changes = <(int, WantedSettings)>[];
  var people = participants;
  var current =
      settings ?? WantedSettings.recommended(participants: participants);
  await _pumpApp(
    tester,
    Scaffold(
      body: SingleChildScrollView(
        child: StatefulBuilder(
          builder: (context, setState) => WantedSettingsEditor(
            participants: people,
            settings: current,
            onChanged: (nextPeople, nextSettings) {
              changes.add((nextPeople, nextSettings));
              setState(() {
                people = nextPeople;
                current = nextSettings;
              });
            },
          ),
        ),
      ),
    ),
  );
  return changes;
}

Future<void> _pumpApp(
  WidgetTester tester,
  Widget home, {
  Size size = const Size(375, 812),
  double textScale = 1,
  Locale locale = const Locale('ko'),
  ProviderContainer? container,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = GoRouter(
    initialLocation: '/start/page',
    routes: [
      GoRoute(
        path: '/start',
        builder: (_, _) => const Text('start'),
        routes: [GoRoute(path: 'page', builder: (_, _) => home)],
      ),
    ],
  );
  addTearDown(router.dispose);
  final scope = container ?? ProviderContainer();
  if (container == null) addTearDown(scope.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: scope,
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (context, _) => MaterialApp.router(
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          routerConfig: router,
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<_FakeRemote> _pumpRoomPage(
  WidgetTester tester,
  Widget page, {
  GameSettingsResponse? room,
  Size size = const Size(375, 812),
  double textScale = 1,
  Locale locale = const Locale('ko'),
}) async {
  final remote = _FakeRemote();
  final container = ProviderContainer(
    overrides: [
      sessionRemoteDataSourceProvider.overrideWithValue(remote),
      fetchGameSettingsProvider(7).overrideWith((ref) async => room ?? _room()),
      fetchGameAreaProvider(7).overrideWith(
        (ref) async => const GameAreaEntity(
          playground: AreaShape.circle(
            center: GeoPoint(latitude: 37.55, longitude: 127.07),
            radiusInMeters: 200,
          ),
        ),
      ),
    ],
  );
  addTearDown(container.dispose);
  container
      .read(gameParticipantProvider.notifier)
      .setGameInfo(
        gameId: 7,
        nickname: '방장',
        isHost: true,
        gameMode: GameMode.wanted,
      );
  await _pumpApp(
    tester,
    page,
    size: size,
    textScale: textScale,
    locale: locale,
    container: container,
  );
  return remote;
}

/// −/+ 버튼은 글자의 접근성 이름으로 찾는다
Finder _button(String label) => find.ancestor(
  of: find.byWidgetPredicate((w) => w is Text && w.semanticsLabel == label),
  matching: find.byType(IconButton),
);

bool _enabled(WidgetTester tester, String label) =>
    tester.widget<IconButton>(_button(label)).onPressed != null;

Future<void> _tap(WidgetTester tester, String label) async {
  await tester.ensureVisible(_button(label));
  await tester.pumpAndSettle();
  await tester.tap(_button(label));
  await tester.pumpAndSettle();
}

/// 값을 눌러 휠을 열고 [steps]칸 뒤(음수면 앞)의 값으로 굴린다
Future<void> _spin(WidgetTester tester, String value, int steps) async {
  await tester.tap(find.text(value));
  await tester.pumpAndSettle();
  final wheel = find.byType(CupertinoPicker);
  final extent = tester.widget<CupertinoPicker>(wheel).itemExtent;
  // 첫 터치 슬롭은 끌기로 치지 않는다
  await tester.drag(
    wheel,
    Offset(0, -steps * extent),
    touchSlopY: 0,
    warnIfMissed: false,
  );
  await tester.pumpAndSettle();
}

Future<void> _done(WidgetTester tester) async {
  await tester.tap(find.text('완료'));
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(loadAppFonts);

  // 10명 방에서 한 사람이 한 판씩 — 10판보다 늘릴 수 없다
  testWidgets('editor_disables_plus_when_value_is_at_upper_limit', (
    tester,
  ) async {
    await _pumpEditor(
      tester,
      settings: WantedSettings.recommended(participants: 10)
          .copyWith(rounds: 10),
    );

    expect(find.text('10판'), findsOneWidget);
    expect(_enabled(tester, '판 수 늘리기'), isFalse);
    expect(_enabled(tester, '판 수 줄이기'), isTrue);
  });

  // 추천값(30초 도망)에서는 도망 시간을 더 줄일 수 없다
  testWidgets('editor_disables_minus_when_value_is_at_lower_limit', (
    tester,
  ) async {
    await _pumpEditor(tester);

    expect(_enabled(tester, '도망 시간 줄이기'), isFalse);
    expect(_enabled(tester, '도망 시간 늘리기'), isTrue);
  });

  // 3분 판·1분 30초 도망에서 수배 시간을 2분 30초로 줄인다
  testWidgets('editor_reports_fitted_values_when_round_time_shrinks', (
    tester,
  ) async {
    final changes = await _pumpEditor(
      tester,
      settings: WantedSettings.recommended(participants: 10)
          .copyWith(headStartSeconds: 90),
    );
    expect(find.text('1분 30초'), findsOneWidget);

    await _tap(tester, '수배 시간 줄이기');

    expect(changes.single, (
      10,
      const WantedSettings(
        rounds: 7,
        roundSeconds: 150,
        headStartSeconds: 60,
        revealIntervalSeconds: 30,
      ),
    ));
    expect(find.text('2분 30초'), findsOneWidget);
    expect(find.text('1분'), findsOneWidget);
    expect(find.text('30초'), findsOneWidget);
  });

  // 7명 방의 7판에서 인원을 6명으로 줄이면 판 수도 따라 줄어든다
  testWidgets('editor_refits_rounds_when_participants_shrink', (tester) async {
    final changes = await _pumpEditor(tester, participants: 7);

    await _tap(tester, '참여 인원 줄이기');

    expect(changes.single.$1, 6);
    expect(changes.single.$2.rounds, 6);
  });

  // 현상수배는 4명부터 한다
  testWidgets('editor_disables_participant_minus_when_four_people', (
    tester,
  ) async {
    await _pumpEditor(tester, participants: 4);

    expect(_enabled(tester, '참여 인원 줄이기'), isFalse);
    expect(_enabled(tester, '참여 인원 늘리기'), isTrue);
  });

  // 방장이 수배 시간만 4분으로 늘려 뒀다 — 어느 값이 추천과 다른지 보여야 한다
  testWidgets('editor_shows_recommended_value_when_item_differs', (
    tester,
  ) async {
    await _pumpEditor(
      tester,
      settings: WantedSettings.recommended(participants: 10)
          .copyWith(roundSeconds: 240),
    );

    expect(find.text('추천 3분'), findsOneWidget);
    // 나머지 판 수·도망 시간·위치 공개는 추천값 그대로다. 인원에는 추천이 없다
    expect(find.text('추천'), findsNWidgets(3));
  });

  // 2분 판에서는 1분 공개를 할 수 없으니, 고를 수 있는 30초가 추천이다
  testWidgets('editor_recommends_reachable_value_when_round_is_short', (
    tester,
  ) async {
    await _pumpEditor(
      tester,
      settings: const WantedSettings(
        rounds: 7,
        roundSeconds: 120,
        headStartSeconds: 30,
        revealIntervalSeconds: 30,
      ),
    );

    expect(find.text('추천 1분'), findsNothing);
    expect(find.text('추천'), findsNWidgets(3));
  });

  // −를 두 번 누르는 대신 휠에서 5판을 고른다
  testWidgets('editor_applies_picked_rounds_when_value_is_tapped', (
    tester,
  ) async {
    final changes = await _pumpEditor(tester);

    await _spin(tester, '7판', -2);
    await _done(tester);

    expect(changes.single.$2.rounds, 5);
    expect(find.text('5판'), findsOneWidget);
    expect(find.byType(CupertinoPicker), findsNothing);
  });

  // 시간은 30초 단위로 돌아간다 — 3분에서 두 칸이면 4분
  testWidgets('editor_applies_picked_time_when_time_is_tapped', (tester) async {
    final changes = await _pumpEditor(tester);

    await _spin(tester, '3분', 2);
    await _done(tester);

    expect(changes.single.$2.roundSeconds, 240);
    expect(find.text('4분'), findsOneWidget);
  });

  // 10명 방은 10판까지다 — 휠에 11판이 아예 없어야 한다
  testWidgets('editor_wheel_offers_only_allowed_values_when_opened', (
    tester,
  ) async {
    await _pumpEditor(
      tester,
      settings: WantedSettings.recommended(participants: 10)
          .copyWith(rounds: 9),
    );

    await tester.tap(find.text('9판'));
    await tester.pumpAndSettle();
    final wheel = find.byType(CupertinoPicker);

    expect(
      find.descendant(of: wheel, matching: find.text('10판')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: wheel, matching: find.text('11판')),
      findsNothing,
    );
  });

  // 참여 인원도 같은 휠로 고른다
  testWidgets('editor_applies_picked_participants_when_count_is_tapped', (
    tester,
  ) async {
    final changes = await _pumpEditor(tester);

    await _spin(tester, '10명', 2);
    await _done(tester);

    expect(changes.single.$1, 12);
    expect(find.text('12명'), findsOneWidget);
  });

  // 휠을 굴려 보다가 바깥을 눌러 닫았다
  testWidgets('editor_keeps_value_when_wheel_is_dismissed', (tester) async {
    final changes = await _pumpEditor(tester);

    await _spin(tester, '7판', -2);
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    expect(changes, isEmpty);
    expect(find.text('7판'), findsOneWidget);
    expect(find.byType(CupertinoPicker), findsNothing);
  });

  testWidgets('editor_buttons_are_large_and_labelled_for_screen_readers', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await _pumpEditor(tester);

    expect(find.byType(IconButton), findsNWidgets(10));
    for (final element in find.byType(IconButton).evaluate()) {
      final size = element.size!;
      expect(size.width, greaterThanOrEqualTo(44));
      expect(size.height, greaterThanOrEqualTo(44));
    }
    expect(
      tester.getSemantics(_button('판 수 늘리기')),
      isSemantics(label: '판 수 늘리기', isButton: true),
    );
    semantics.dispose();
  });

  // 작은 폰에서 글자를 키운 방장 — 다섯 줄과 저장 버튼이 한 화면에 다 보여야 한다
  for (final locale in const ['ko', 'en', 'ja', 'es']) {
    testWidgets('edit_page_fits_small_screen_with_large_text_when_$locale', (
      tester,
    ) async {
      const screen = Rect.fromLTWH(0, 0, 360, 690);
      final room = _room(
        wanted: const WantedSettings(
          rounds: 7,
          roundSeconds: 570,
          headStartSeconds: 270,
          revealIntervalSeconds: 150,
        ),
        maxParticipants: 50,
      );
      await _pumpRoomPage(
        tester,
        GameSettingsEditPage(sessionId: '7', initialSettings: room),
        room: room,
        size: screen.size,
        textScale: 1.3,
        locale: Locale(locale),
      );

      // 오버플로는 테스트 예외로 올라온다
      expect(tester.takeException(), isNull);
      final editorButtons = find.descendant(
        of: find.byType(WantedSettingsEditor),
        matching: find.byType(IconButton),
      );
      expect(editorButtons, findsNWidgets(10));
      for (var i = 0; i < 10; i++) {
        await tester.ensureVisible(editorButtons.at(i));
        await tester.pumpAndSettle();
        expect(editorButtons.at(i).hitTestable(), findsOneWidget);
        final rect = tester.getRect(editorButtons.at(i));
        expect(rect.left, greaterThanOrEqualTo(screen.left));
        expect(rect.right, lessThanOrEqualTo(screen.right));
        expect(rect.width, greaterThanOrEqualTo(44));
      }
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('settings_page_shows_wanted_values_when_room_is_wanted', (
    tester,
  ) async {
    await _pumpRoomPage(
      tester,
      const GameSettingsPage(sessionId: '7'),
      room: _room(wanted: WantedSettings.recommended(participants: 10)),
    );

    expect(find.text('7판'), findsOneWidget);
    expect(find.text('3분'), findsOneWidget);
    expect(find.text('30초'), findsOneWidget);
    expect(find.text('1분마다'), findsOneWidget);
    expect(find.text('추천'), findsNWidgets(4));
    expect(find.text('판마다 같음'), findsOneWidget);
    expect(find.text('7판이 끝나면 순위가 나와요'), findsOneWidget);
    expect(find.text('약 27분 소요'), findsOneWidget);
    expect(find.text('30분'), findsNothing);
    expect(find.text('게임 시간'), findsNothing);
    // 보기 화면은 읽기 전용이다
    expect(find.byType(WantedSettingsEditor), findsNothing);
  });

  // 방장이 인원과 판 수를 바꿔 저장한다. 분 필드는 서버가 준 값 그대로다
  testWidgets('edit_page_saves_wanted_and_participants_when_host_changes', (
    tester,
  ) async {
    final room = _room(wanted: WantedSettings.recommended(participants: 10));
    final remote = await _pumpRoomPage(
      tester,
      GameSettingsEditPage(sessionId: '7', initialSettings: room),
      room: room,
    );

    await _tap(tester, '참여 인원 늘리기');
    await _tap(tester, '판 수 늘리기');
    await tester.tap(find.text('저장'));
    await tester.pumpAndSettle();

    final sent = remote.sent.single;
    expect(sent.maxParticipants, 11);
    expect(
      sent.wanted,
      WantedSettings.recommended(participants: 10).copyWith(rounds: 8),
    );
    expect(
      (
        sent.roundDurationMinutes,
        sent.locationRevealIntervalMinutes,
        sent.policeWaitMinutes,
      ),
      (30, 5, 5),
    );
  });

  // 판 수를 8판으로 늘리면 아래 예상 시간이 바로 따라간다 (29분 50초 → 약 30분)
  testWidgets('edit_page_updates_total_time_when_value_changes', (
    tester,
  ) async {
    final room = _room(wanted: WantedSettings.recommended(participants: 10));
    await _pumpRoomPage(
      tester,
      GameSettingsEditPage(sessionId: '7', initialSettings: room),
      room: room,
    );
    expect(find.text('약 27분'), findsOneWidget);

    await _tap(tester, '판 수 늘리기');

    expect(find.text('약 30분'), findsOneWidget);
  });

  // 모드를 막 현상수배로 바꿔 서버에 wanted가 아직 없는 방 — 화면에 보이는 추천값을 저장한다
  testWidgets('edit_page_saves_recommended_when_server_has_no_wanted', (
    tester,
  ) async {
    final remote = await _pumpRoomPage(
      tester,
      GameSettingsEditPage(sessionId: '7', initialSettings: _room()),
    );

    expect(find.text('7판'), findsOneWidget);
    await tester.tap(find.text('저장'));
    await tester.pumpAndSettle();

    expect(
      remote.sent.single.wanted,
      WantedSettings.recommended(participants: 10),
    );
  });

  testWidgets('edit_page_closes_without_request_when_nothing_changed', (
    tester,
  ) async {
    final room = _room(wanted: WantedSettings.recommended(participants: 10));
    final remote = await _pumpRoomPage(
      tester,
      GameSettingsEditPage(sessionId: '7', initialSettings: room),
      room: room,
    );

    await tester.tap(find.text('저장'));
    await tester.pumpAndSettle();

    expect(remote.sent, isEmpty);
    expect(find.text('start'), findsOneWidget);
  });

  // PUT /settings는 통째로 덮어쓴다 — 설정을 다시 실을 때 wanted가 빠지면 서버에서 지워진다
  test('settings_requests_keep_wanted_when_built_from_wanted_response', () {
    final wanted = WantedSettings.recommended(participants: 10);
    final room = _room(wanted: wanted);

    expect(room.toRequest(shrinkFinalRadiusInMeters: 100).wanted, wanted);
    expect(
      room
          .toEditRequest(
            maxParticipants: 12,
            roundDurationMinutes: 30,
            locationRevealIntervalMinutes: 5,
            policeWaitMinutes: 5,
          )
          .wanted,
      wanted,
    );
  });
}
