import 'dart:async';

import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/core/network/dio_client.dart';
import 'package:cops_and_robbers/core/widgets/buttons/previous_button.dart';
import 'package:cops_and_robbers/core/widgets/map/zone_draw_layer.dart';
import 'package:cops_and_robbers/core/widgets/indicators/step_indicator.dart';
import 'package:cops_and_robbers/features/session/presentation/pages/session_creation_flow_page.dart';
import 'package:cops_and_robbers/router/route_paths.dart';
import 'package:cops_and_robbers/features/session/presentation/providers/game_participant_provider.dart';
import 'package:cops_and_robbers/features/session/presentation/pages/setup_playground_page.dart';
import 'package:cops_and_robbers/features/session/presentation/pages/setup_prison_page.dart';
import 'package:cops_and_robbers/features/session/presentation/widgets/radio_toggle_card.dart';
import 'package:cops_and_robbers/features/session/presentation/widgets/shrink_toggle_card.dart';
import 'package:cops_and_robbers/features/session/presentation/widgets/wanted_settings_editor.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'creation_flow_fakes.dart';
import '../../../../helpers/fake_mapbox.dart';

/// 생성 흐름을 열어 모드 화면에서 [mode]를 고르고 다음을 누른다.
Future<void> _openFlowAndPickMode(
  WidgetTester tester, {
  String mode = '경찰과 도둑',
  FakeCreateGameServer? server,
  Dio? dio,
  bool fromEventModal = false,
}) async {
  final serverDio = dio ?? server?.dio;
  await pumpCreationFlow(
    tester,
    overrides: [
      if (serverDio != null) dioProvider.overrideWithValue(serverDio),
    ],
  );
  if (fromEventModal) {
    // 행사 모달 버튼은 경로를 바로 열어 임시 저장이 남는다
    unawaited(
      GoRouter.of(tester.element(find.text('start')))
          .push(RoutePaths.sessionCreationFlow),
    );
  } else {
    await tester.tap(find.text('start'));
  }
  await tester.pumpAndSettle();
  await swipeToMode(tester, mode);
  await tester.tap(find.text('다음'));
  await tester.pumpAndSettle();
}

/// 폴리곤으로 플레이그라운드를 올가미로 그리고 완료한다.
Future<void> _drawPolygonPlayground(WidgetTester tester) async {
  await tester.tap(find.text('핀으로 설정'));
  await tester.pumpAndSettle();
  // 손가락으로 삼각형을 그린 것과 같은 화면 좌표 궤적
  await tester.runAsync(
    () async => tester
        .widget<ZoneDrawLayer>(find.byType(ZoneDrawLayer))
        .onDrawEnd(const [
          Offset(100, 300),
          Offset(200, 200),
          Offset(300, 100),
          Offset(300, 200),
          Offset(300, 300),
          Offset(200, 300),
          Offset(100, 300),
        ]),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text('완료'));
  await tester.pumpAndSettle();
}

/// 생성 흐름을 열고 플레이그라운드·감옥 지도의 완료를 차례로 누른다.
Future<void> _finishBothMaps(WidgetTester tester) async {
  await _openFlowAndPickMode(tester);
  await tester.tap(find.text('완료')); // 플레이그라운드
  await tester.pumpAndSettle();
  await tester.tap(find.text('완료')); // 감옥
  await tester.pumpAndSettle();
}

/// 지금 보이는 화면 상단 바의 뒤로 버튼
Future<void> _tapBack(WidgetTester tester) async {
  await tester.tap(find.byType(PreviousButton).hitTestable());
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(loadAppFonts);

  setUp(() {
    // 생성 진입(startGameCreation)이 초안을 지우므로 늘 빈 상태에서 시작한다
    SharedPreferences.setMockInitialValues({});
    final oldLocation = GeolocatorPlatform.instance;
    GeolocatorPlatform.instance = FakeLocation();
    useFakeMapbox();
    addTearDown(() {
      GeolocatorPlatform.instance = oldLocation;
    });
  });

  // 방장이 지도 두 장만 마치면 추천값이 채워진 확인 화면에 도착한다
  testWidgets(
    'creation_flow_lands_on_confirm_with_recommended_values_when_both_maps_are_done',
    (tester) async {
      await _finishBothMaps(tester);

      expect(find.text('최종 설정을 확인해요'), findsOneWidget);
      expect(find.text('기본 정보를 설정해요'), findsNothing);
      expect(find.text('10명'), findsOneWidget);
      expect(find.text('30분'), findsOneWidget);
      expect(find.text('도둑 시작 후 5분 뒤'), findsOneWidget);
    },
  );

  // 플레이그라운드에서 감옥으로 넘어가는 동안 뒤로 버튼과 단계 표시는 제자리에
  // 하나만 있고 본문만 바뀐다 (#658 전환 B안)
  testWidgets('top_bar_stays_single_while_moving_from_playground_to_prison', (
    tester,
  ) async {
    await _openFlowAndPickMode(tester);
    final barTop = tester.getTopLeft(find.byType(StepIndicator));

    await tester.tap(find.text('완료'));
    await tester.pump(const Duration(milliseconds: 120)); // 전환 도중

    expect(find.byType(StepIndicator), findsOneWidget);
    expect(find.byType(PreviousButton), findsOneWidget);
    expect(tester.getTopLeft(find.byType(StepIndicator)), barTop);
    await tester.pumpAndSettle();
  });

  // 처음 만들 때 감옥에서 완료를 누르면 감옥은 왼쪽으로 밀려나고 확인이 오른쪽에서
  // 들어와야 한다. 감옥이 오른쪽으로 빠지면 뒤로 가는 것처럼 보인다
  testWidgets('prison_slides_left_when_done_on_first_pass_to_confirm', (
    tester,
  ) async {
    await _openFlowAndPickMode(tester);
    await tester.tap(find.text('완료')); // 플레이그라운드
    await tester.pumpAndSettle();

    await tester.tap(find.text('완료')); // 감옥
    await tester.pump(); // 전환 시작
    await tester.pump(const Duration(milliseconds: 150)); // 전환 도중

    expect(tester.getTopLeft(find.byType(SetupPrisonPage)).dx, lessThan(0));
    expect(
      tester.getTopLeft(find.text('최종 설정을 확인해요')).dx,
      greaterThan(tester.getTopLeft(find.byType(SetupPrisonPage)).dx),
    );
    await tester.pumpAndSettle();
  });

  // 방장은 단계 표시로 지금이 몇 번째 화면인지 본다.
  // 모드, 구역(플레이그라운드·감옥), 확인 세 칸이고 칸 수는 끝까지 같다
  testWidgets('step_indicator_advances_one_step_per_screen_out_of_three', (
    tester,
  ) async {
    (int, int) step() {
      final indicator = tester.widget<StepIndicator>(
        find.byType(StepIndicator).hitTestable(),
      );
      return (indicator.currentStep, indicator.totalSteps);
    }

    await pumpCreationFlow(tester);
    await tester.tap(find.text('start'));
    await tester.pumpAndSettle();
    expect(step(), (0, 3)); // 모드

    await tester.tap(find.text('다음'));
    await tester.pumpAndSettle();
    expect(step(), (1, 3)); // 플레이그라운드

    await tester.tap(find.text('완료'));
    await tester.pumpAndSettle();
    expect(step(), (1, 3)); // 감옥도 같은 구역 단계

    await tester.tap(find.text('완료'));
    await tester.pumpAndSettle();
    expect(step(), (2, 3)); // 확인
  });

  // 확인 화면에서 감옥 위치가 마음에 안 들어 뒤로 갔다가 다시 완료한다
  testWidgets(
    'back_on_confirm_reopens_prison_map_and_done_returns_to_confirm',
    (tester) async {
      await _finishBothMaps(tester);

      await _tapBack(tester);
      expect(find.byType(SetupPrisonPage), findsOneWidget);

      await tester.tap(find.text('완료'));
      await tester.pumpAndSettle();
      expect(find.text('최종 설정을 확인해요'), findsOneWidget);
    },
  );

  // 게임 시간을 고치러 들어갔다가 숫자만 바꾸고 확인 없이 뒤로 나온다
  testWidgets('row_edit_keeps_old_value_when_left_with_back', (tester) async {
    await _finishBothMaps(tester);

    await tester.tap(find.text('게임 시간'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('4'));
    await tester.tap(find.text('5'));
    await tester.pump();
    expect(find.text('45분'), findsOneWidget);

    await _tapBack(tester);
    expect(find.text('최종 설정을 확인해요'), findsOneWidget);
    expect(find.text('30분'), findsOneWidget);
  });

  // 확인 화면까지 왔다가 방을 만들지 않기로 하고 뒤로만 계속 눌러 나간다
  testWidgets('back_from_confirm_through_maps_and_mode_leaves_the_flow', (
    tester,
  ) async {
    await _finishBothMaps(tester);

    await _tapBack(tester); // 확인 → 감옥
    await _tapBack(tester); // 감옥 → 플레이그라운드
    expect(find.byType(SetupPlaygroundPage), findsOneWidget);
    await _tapBack(tester); // 플레이그라운드 → 모드
    expect(find.text('어떤 모드로 할까요?'), findsOneWidget);
    await _tapBack(tester); // 모드 → 흐름 종료

    expect(find.byType(SessionCreationFlowPage), findsNothing);
    expect(find.text('start'), findsOneWidget);
  });

  // 구역 축소 카드는 확인 화면 맨 위, 처음엔 꺼져 있다 (#668 시안)
  testWidgets('confirm_shows_shrink_card_above_zone_card_turned_off', (
    tester,
  ) async {
    await _finishBothMaps(tester);

    final shrink = find.text('구역 축소');
    expect(shrink, findsOneWidget);
    expect(find.text('구역이 점점 줄어들어요'), findsOneWidget);
    expect(
      tester.getTopLeft(shrink).dy,
      lessThan(tester.getTopLeft(find.text('플레이그라운드')).dy),
    );
  });

  testWidgets('turning_shrink_on_shows_how_far_it_shrinks', (tester) async {
    await _finishBothMaps(tester);

    // 확인 화면에 스위치가 둘(구역 축소·무전)이라 구역 축소 카드의 것으로 좁힌다 (#723)
    await tester.tap(
      find.descendant(
        of: find.byType(ShrinkToggleCard),
        matching: find.byType(Switch),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('→'), findsOneWidget);
    expect(find.text('구역이 점점 줄어들어요'), findsNothing);
  });

  final radioSwitch = find.descendant(
    of: find.byType(RadioToggleCard),
    matching: find.byType(Switch),
  );

  // 방장이 확인 화면까지 왔다 — 무전 카드는 구역 축소 카드 바로 아래에 꺼진 채로 있다
  testWidgets('confirm_shows_radio_card_turned_off_below_shrink_card', (
    tester,
  ) async {
    await _finishBothMaps(tester);

    expect(tester.widget<Switch>(radioSwitch).value, isFalse);
    final radioTop = tester.getTopLeft(find.byType(RadioToggleCard)).dy;
    expect(
      radioTop,
      greaterThan(tester.getBottomLeft(find.byType(ShrinkToggleCard)).dy),
    );
    expect(radioTop, lessThan(tester.getTopLeft(find.text('플레이그라운드')).dy));
  });

  // 방장이 무전을 켜도 구역 축소는 꺼진 채로 남는다 — 스위치가 서로 섞이지 않는다
  testWidgets(
    'turning_radio_on_leaves_shrink_off_when_host_taps_radio_switch',
    (tester) async {
      await _finishBothMaps(tester);

      await tester.tap(radioSwitch);
      await tester.pumpAndSettle();

      expect(tester.widget<Switch>(radioSwitch).value, isTrue);
      expect(find.text('구역이 점점 줄어들어요'), findsOneWidget);
    },
  );

  Future<Map<String, dynamic>> createRoom(
    WidgetTester tester, {
    required bool turnRadioOn,
    bool fromEventModal = false,
  }) async {
    final server = FakeCreateGameServer();
    await _openFlowAndPickMode(
      tester,
      server: server,
      fromEventModal: fromEventModal,
    );
    await tester.tap(find.text('완료'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('완료'));
    await tester.pumpAndSettle();
    if (turnRadioOn) {
      await tester.tap(radioSwitch);
      await tester.pumpAndSettle();
    }
    await tester.tap(find.text('방 생성하기'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('만들기')); // 확인 모달
    await tester.pumpAndSettle();
    return server.requestBodies.single['settings'] as Map<String, dynamic>;
  }

  // 방장이 확인 화면에서 무전을 켜고 방을 만든다
  testWidgets('create_request_sends_radio_on_when_host_turned_radio_on', (
    tester,
  ) async {
    final settings = await createRoom(tester, turnRadioOn: true);

    expect(settings['radioEnabled'], isTrue);
  });

  // 방장이 무전을 건드리지 않고 방을 만든다 — 기본 꺼짐
  testWidgets('create_request_sends_radio_off_when_host_left_it_off', (
    tester,
  ) async {
    final settings = await createRoom(tester, turnRadioOn: false);

    expect(settings['radioEnabled'], isFalse);
  });

  // 예전 앱에서 90분 방을 만들다 만 방장이 행사 모달 버튼으로 다시 들어온다.
  // 이 길은 임시 저장을 지우지 않는다
  testWidgets('create_request_sends_sixty_minutes_when_old_draft_had_ninety', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'session_creation_draft': '{"roundDurationMinutes": 90}',
    });

    final settings = await createRoom(
      tester,
      turnRadioOn: false,
      fromEventModal: true,
    );

    expect(settings['roundDurationMinutes'], 60);
  });

  // 술래잡기 방을 만들다 만 방장이 행사 모달 버튼으로 다시 들어온다 —
  // 저장해 둔 모드의 카드가 가운데 와 있어야 고른 것과 보이는 것이 같다
  testWidgets('mode_screen_shows_the_restored_card_when_draft_had_hide_seek', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'session_creation_draft':
          '{"gameMode": "${GameMode.hideAndSeek.toJson()}"}',
    });
    await pumpCreationFlow(tester);
    unawaited(
      GoRouter.of(tester.element(find.text('start')))
          .push(RoutePaths.sessionCreationFlow),
    );
    await tester.pumpAndSettle();

    expect(find.text('술래잡기').hitTestable(), findsOneWidget);
    expect(find.text('경찰과 도둑').hitTestable(), findsNothing);
  });

  // 확인 화면에서 모드를 바꾸려다 옆 카드가 넘어오는 도중에 바로 뒤로 간다
  testWidgets('confirm_keeps_the_old_mode_when_back_is_tapped_mid_slide', (
    tester,
  ) async {
    await _finishBothMaps(tester);
    await tester.tap(find.text('경찰과 도둑')); // 모드 행
    await tester.pumpAndSettle();
    final pager = tester.getRect(find.byType(PageView));
    await tester.tapAt(Offset(pager.right - 8, pager.center.dy));
    await tester.pump(const Duration(milliseconds: 40));
    await _tapBack(tester);

    expect(find.text('최종 설정을 확인해요'), findsOneWidget);
    expect(find.text('경찰과 도둑'), findsOneWidget);
    expect(find.text('술래잡기'), findsNothing);
  });

  // 핀으로 그린 뒤에야 잠긴 걸 알면 다시 그려야 하니 고르는 순간 알려 준다 (#668)
  testWidgets('choosing_pins_warns_that_shrinking_is_unavailable', (
    tester,
  ) async {
    await _openFlowAndPickMode(tester);
    expect(find.text('핀으로 그리면 구역 축소를 쓸 수 없어요'), findsNothing);

    await tester.tap(find.text('핀으로 설정'));
    await tester.pumpAndSettle();

    expect(find.text('핀으로 그리면 구역 축소를 쓸 수 없어요'), findsOneWidget);
  });

  // 술래잡기는 감옥이 없으니 플레이그라운드를 마치면 감옥 지도를 건너뛴다
  testWidgets('hide_and_seek_room_skips_jail_map_when_playground_is_done', (
    tester,
  ) async {
    await _openFlowAndPickMode(tester, mode: '술래잡기');

    await tester.tap(find.text('완료'));
    await tester.pumpAndSettle();

    expect(find.byType(SetupPrisonPage), findsNothing);
    expect(find.text('최종 설정을 확인해요'), findsOneWidget);
    expect(find.text('감옥'), findsNothing);
    expect(find.text('모드'), findsOneWidget);
    expect(find.text('술래잡기'), findsOneWidget);
  });

  // 방장이 술래잡기로 방을 만들면 서버에는 TAG와 함께 감옥 키 없는 구역이 간다
  testWidgets('hide_and_seek_room_sends_null_jail_when_host_taps_create', (
    tester,
  ) async {
    final server = FakeCreateGameServer();
    await _openFlowAndPickMode(tester, mode: '술래잡기', server: server);
    await tester.tap(find.text('완료'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('방 생성하기'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('만들기')); // 확인 모달
    await tester.pumpAndSettle();

    final body = server.requestBodies.single;
    expect(body['gameMode'], 'TAG');
    final circle = (body['area'] as Map)['circle'] as Map;
    expect(circle.containsKey('jailCenter'), isFalse);
    expect(circle.containsKey('jailRadiusInMeters'), isFalse);
  });

  // 플레이그라운드를 핀으로 그리다 뒤로 가면 묻지 않고 모드 선택으로 돌아간다 (#713)
  testWidgets('back_from_drawn_playground_returns_to_mode_without_dialog', (
    tester,
  ) async {
    await _openFlowAndPickMode(tester);
    await tester.tap(find.text('핀으로 설정'));
    await tester.pumpAndSettle();
    await tester.runAsync(
      () async => tester
          .widget<ZoneDrawLayer>(find.byType(ZoneDrawLayer))
          .onDrawEnd(const [
            Offset(100, 300),
            Offset(200, 200),
            Offset(300, 100),
            Offset(300, 200),
            Offset(300, 300),
            Offset(200, 300),
            Offset(100, 300),
          ]),
    );
    await tester.pumpAndSettle();

    await _tapBack(tester);

    expect(find.text('방 만들기를 그만할까요?'), findsNothing);
    expect(find.text('어떤 모드로 할까요?'), findsOneWidget);
  });

  // 방장이 방 생성하기를 누르면 방이 바로 만들어지지 않고 확인 모달이 먼저 뜬다
  testWidgets('create_button_asks_confirm_before_sending_request', (
    tester,
  ) async {
    final server = FakeCreateGameServer();
    await _openFlowAndPickMode(tester, mode: '술래잡기', server: server);
    await tester.tap(find.text('완료'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('방 생성하기'));
    await tester.pumpAndSettle();

    expect(find.text('이대로 방을 만들까요?'), findsOneWidget);
    expect(server.requestBodies, isEmpty);
  });

  Future<void> createRoomOnRejectingServer(
    WidgetTester tester,
    FakeRejectingGameServer server,
  ) async {
    await _openFlowAndPickMode(tester, mode: '술래잡기', dio: server.dio);
    await tester.tap(find.text('완료'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('방 생성하기'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('만들기')); // 확인 모달
    await tester.pumpAndSettle();
  }

  // 방을 만드는 순간 서버가 오류를 내면 앱 내부 영어 문구(server error)가 아니라
  // 번역된 안내가 뜨고, 확인 화면에 남아 다시 누를 수 있다 (#769)
  testWidgets('create_shows_translated_message_when_server_fails', (
    tester,
  ) async {
    await createRoomOnRejectingServer(
      tester,
      FakeRejectingGameServer(status: 500, errorCode: 'INTERNAL_SERVER_ERROR'),
    );

    expect(find.text('일시적인 오류가 생겼어요. 잠시 후 다시 시도해주세요'), findsOneWidget);
    expect(find.text('최종 설정을 확인해요'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3)); // 스낵바가 사라질 때까지
    await tester.pumpAndSettle();
  });

  // 다른 기기에서 이미 대기방에 들어가 있는 방장이 방을 또 만들면 그 방으로 보낸다
  testWidgets('create_moves_to_active_room_when_host_already_participates', (
    tester,
  ) async {
    await createRoomOnRejectingServer(
      tester,
      FakeRejectingGameServer(status: 409, errorCode: 'ALREADY_PARTICIPATING'),
    );

    expect(find.text('waiting-room'), findsOneWidget);
  });

  // 모달에서 닫기를 누르면 방을 만들지 않고 확인 화면에 남아 설정을 고칠 수 있다
  testWidgets('close_in_confirm_modal_stays_on_review_without_creating', (
    tester,
  ) async {
    final server = FakeCreateGameServer();
    await _openFlowAndPickMode(tester, mode: '술래잡기', server: server);
    await tester.tap(find.text('완료'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('방 생성하기'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('닫기'));
    await tester.pumpAndSettle();

    expect(find.text('이대로 방을 만들까요?'), findsNothing);
    expect(find.text('최종 설정을 확인해요'), findsOneWidget);
    expect(server.requestBodies, isEmpty);
  });

  // 확인 화면에서 모드 행을 눌러 술래잡기 → 경찰과 도둑으로 바꾸면 그려 둔 감옥이
  // 없으니 감옥 지도로 간다
  testWidgets(
    'switching_to_cops_and_robbers_on_confirm_opens_jail_map_when_no_jail_was_drawn',
    (tester) async {
      await _openFlowAndPickMode(tester, mode: '술래잡기');
      await tester.tap(find.text('완료'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('술래잡기')); // 모드 행
      await tester.pumpAndSettle();
      await swipeToMode(tester, '경찰과 도둑');
      await tester.tap(find.text('다음'));
      await tester.pumpAndSettle();

      expect(find.byType(SetupPrisonPage), findsOneWidget);
      await tester.tap(find.text('완료'));
      await tester.pumpAndSettle();
      expect(find.text('최종 설정을 확인해요'), findsOneWidget);
      expect(find.text('경찰과 도둑'), findsOneWidget);
    },
  );

  // 감옥을 그려 둔 경찰과 도둑 방에서 모드 행만 열었다 닫으면 그대로 확인으로 돌아온다
  testWidgets(
    'mode_row_keeps_jail_and_returns_to_confirm_when_mode_unchanged',
    (tester) async {
      await _finishBothMaps(tester);

      await tester.tap(find.text('경찰과 도둑')); // 모드 행
      await tester.pumpAndSettle();
      await tester.tap(find.text('다음'));
      await tester.pumpAndSettle();

      expect(find.text('최종 설정을 확인해요'), findsOneWidget);
      expect(find.text('감옥'), findsOneWidget);
    },
  );

  // 폴리곤으로 그린 술래잡기 방은 감옥 없이 만들어지고, 축소는 원형이 아니라 잠긴다
  testWidgets(
    'hide_and_seek_polygon_room_creates_without_jail_and_locks_shrink',
    (tester) async {
      final server = FakeCreateGameServer();
      final container = await pumpCreationFlow(
        tester,
        overrides: [dioProvider.overrideWithValue(server.dio)],
      );
      await tester.tap(find.text('start'));
      await tester.pumpAndSettle();
      await swipeToMode(tester, '술래잡기');
      await tester.tap(find.text('다음'));
      await tester.pumpAndSettle();
      await _drawPolygonPlayground(tester);

      expect(find.text('최종 설정을 확인해요'), findsOneWidget);
      expect(find.text('원형 구역에서만 쓸 수 있어요'), findsOneWidget);

      await tester.tap(find.text('방 생성하기'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('만들기')); // 확인 모달
      await tester.pumpAndSettle();

      final body = server.requestBodies.single;
      expect(body['gameMode'], 'TAG');
      final polygon = (body['area'] as Map)['polygon'] as Map;
      expect(polygon.keys, isNot(contains('jailPolygon')));
      expect(
        container.read(gameParticipantProvider)?.gameMode,
        GameMode.hideAndSeek,
      );
    },
  );

  /// −/+ 버튼은 글자의 접근성 이름으로 찾아 화면 안으로 끌어와 누른다
  Future<void> tapStepper(WidgetTester tester, String label) async {
    final button = find.byWidgetPredicate(
      (w) => w is Text && w.semanticsLabel == label,
    );
    await tester.ensureVisible(button);
    await tester.pumpAndSettle();
    await tester.tap(button);
    await tester.pumpAndSettle();
  }

  Future<Map<String, dynamic>> submitRoom(
    WidgetTester tester,
    FakeCreateGameServer server,
  ) async {
    await tester.tap(find.text('방 생성하기'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('만들기')); // 확인 모달
    await tester.pumpAndSettle();
    return server.requestBodies.single;
  }

  /// 모드를 고른 뒤 확인 화면에서 모드 행을 눌러 [to]로 바꾼다
  Future<void> switchModeOnConfirm(
    WidgetTester tester, {
    required String from,
    required String to,
  }) async {
    await tester.ensureVisible(find.text(from));
    await tester.pumpAndSettle();
    await tester.tap(find.text(from)); // 모드 행
    await tester.pumpAndSettle();
    await swipeToMode(tester, to);
    await tester.tap(find.text('다음'));
    await tester.pumpAndSettle();
  }

  /// 확인 화면의 세부 설정 카드를 눌러 연다
  Future<void> openWantedDetail(WidgetTester tester) async {
    await tester.ensureVisible(find.text('세부 설정'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('세부 설정'));
    await tester.pumpAndSettle();
  }

  Future<void> saveWantedDetail(WidgetTester tester) async {
    await tester.tap(find.text('저장'));
    await tester.pumpAndSettle();
  }

  // 현상수배 확인 화면 — 조절은 세부 설정 화면에서, 여기서는 요약만 본다
  testWidgets('wanted_confirm_shows_bounty_and_total_time', (tester) async {
    await _openFlowAndPickMode(tester, mode: '현상수배');
    await tester.tap(find.text('완료'));
    await tester.pumpAndSettle();

    expect(find.byType(WantedSettingsEditor), findsNothing);
    expect(find.text('판마다 같음'), findsOneWidget);
    expect(find.text('뒤 판으로 갈수록 구역이 좁아져요'), findsOneWidget);
    expect(find.text('7판이 끝나면 순위가 나와요'), findsOneWidget);
    expect(find.text('약 25분 소요'), findsOneWidget);
  });

  // 판 수를 늘려 보다가 저장하지 않고 뒤로 나간다
  testWidgets('wanted_detail_changes_are_dropped_when_closed_without_save', (
    tester,
  ) async {
    await _openFlowAndPickMode(tester, mode: '현상수배');
    await tester.tap(find.text('완료'));
    await tester.pumpAndSettle();
    await openWantedDetail(tester);
    await tapStepper(tester, '판 수 늘리기');

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.text('7판'), findsOneWidget);
    expect(find.text('8판'), findsNothing);
  });

  // 현상수배 방장은 세부 설정에서 인원을 한 명 줄여 저장하고 방을 만든다
  testWidgets('wanted_room_sends_editor_values_and_200m_playground', (
    tester,
  ) async {
    final server = FakeCreateGameServer();
    await _openFlowAndPickMode(tester, mode: '현상수배', server: server);
    await tester.tap(find.text('완료'));
    await tester.pumpAndSettle();
    expect(find.byType(SetupPrisonPage), findsNothing);
    expect(find.text('게임 시간'), findsNothing);

    await openWantedDetail(tester);
    await tapStepper(tester, '참여 인원 줄이기');
    await saveWantedDetail(tester);
    expect(find.text('9명'), findsOneWidget);
    final body = await submitRoom(tester, server);

    expect(body['gameMode'], 'WANTED');
    expect((body['area'] as Map)['circle']['playgroundRadiusInMeters'], 200);
    final settings = body['settings'] as Map<String, dynamic>;
    expect(settings['maxParticipants'], 9);
    expect(settings['wanted'], {
      'rounds': 7,
      'roundSeconds': 180,
      'headStartSeconds': 30,
      'revealIntervalSeconds': 60,
    });
  });

  // 작은 폰에서 글자를 키운 현상수배 방장이 확인 화면과 세부 설정을 오간다
  testWidgets('wanted_confirm_and_detail_fit_small_screen_with_large_text', (
    tester,
  ) async {
    await _openFlowAndPickMode(tester, mode: '현상수배');
    await tester.tap(find.text('완료'));
    await tester.pumpAndSettle();

    tester.view.physicalSize = const Size(1080, 2070); // 360x690
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpAndSettle();
    // 오버플로는 테스트 예외로 올라온다
    expect(tester.takeException(), isNull);

    await openWantedDetail(tester);

    expect(tester.takeException(), isNull);
    final buttons = find.descendant(
      of: find.byType(WantedSettingsEditor),
      matching: find.byType(IconButton),
    );
    expect(buttons, findsNWidgets(10));
    for (var i = 0; i < 10; i++) {
      await tester.ensureVisible(buttons.at(i));
      await tester.pumpAndSettle();
      expect(buttons.at(i).hitTestable(), findsOneWidget);
    }
  });

  testWidgets('classic_room_keeps_500m_playground_by_default', (tester) async {
    final server = FakeCreateGameServer();
    await _openFlowAndPickMode(tester, server: server);
    await tester.tap(find.text('완료'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('완료'));
    await tester.pumpAndSettle();

    final body = await submitRoom(tester, server);

    expect((body['area'] as Map)['circle']['playgroundRadiusInMeters'], 500);
    expect((body['settings'] as Map).containsKey('wanted'), isFalse);
  });

  // 현상수배 값을 만지다가 마음을 바꿔 술래잡기로 만든다
  testWidgets('wanted_values_stay_out_of_request_when_mode_switched_away', (
    tester,
  ) async {
    final server = FakeCreateGameServer();
    await _openFlowAndPickMode(tester, mode: '현상수배', server: server);
    await tester.tap(find.text('완료'));
    await tester.pumpAndSettle();
    await openWantedDetail(tester);
    await tapStepper(tester, '수배 시간 늘리기');
    await saveWantedDetail(tester);

    await switchModeOnConfirm(tester, from: '현상수배', to: '술래잡기');
    final body = await submitRoom(tester, server);

    final settings = body['settings'] as Map<String, dynamic>;
    expect(body['gameMode'], 'TAG');
    expect(settings.containsKey('wanted'), isFalse);
    expect(settings['roundDurationMinutes'], 30);
    expect(settings['maxParticipants'], 10);
  });

  // 게임 시간을 45분으로 고친 뒤 현상수배로 갈아타고, 인원은 3명까지 줄여 둔 상태였다
  testWidgets('other_mode_values_stay_out_of_wanted_request_when_switched', (
    tester,
  ) async {
    final server = FakeCreateGameServer();
    await _openFlowAndPickMode(tester, mode: '술래잡기', server: server);
    await tester.tap(find.text('완료'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('게임 시간'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('4'));
    await tester.tap(find.text('5'));
    await tester.tap(find.text('참여 인원'));
    await tester.pump();
    await tester.tap(find.text('3'));
    await tester.pump();
    await tester.tap(find.text('확인'));
    await tester.pumpAndSettle();

    await switchModeOnConfirm(tester, from: '술래잡기', to: '현상수배');
    final body = await submitRoom(tester, server);

    final settings = body['settings'] as Map<String, dynamic>;
    expect(settings['roundDurationMinutes'], 30);
    expect(settings['maxParticipants'], 4);
    expect(settings['wanted']['rounds'], 4);
  });

  // 모드 카드는 두 모드의 규칙 요약을 한 줄씩 보여 준다
  testWidgets('mode_screen_shows_both_modes_with_one_line_rules', (
    tester,
  ) async {
    await pumpCreationFlow(tester);
    await tester.tap(find.text('start'));
    await tester.pumpAndSettle();

    expect(find.text('어떤 모드로 할까요?'), findsOneWidget);
    expect(find.text('잡히면 감옥에 갇혀요'), findsOneWidget);
    expect(find.text('감옥 없이 잡히면 바로 끝나요'), findsOneWidget);
  });

  // 술래잡기 → 경찰과 도둑으로 바꿨다가 감옥 지도를 그리지 않고 닫으면 구역이 비어
  // 있다. 그래도 방장은 모드 행으로 술래잡기로 되돌릴 수 있어야 한다
  testWidgets(
    'host_can_switch_back_to_hide_and_seek_when_jail_map_was_abandoned_on_confirm',
    (tester) async {
      await _openFlowAndPickMode(tester, mode: '술래잡기');
      await tester.tap(find.text('완료'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('술래잡기')); // 모드 행
      await tester.pumpAndSettle();
      await swipeToMode(tester, '경찰과 도둑');
      await tester.tap(find.text('다음'));
      await tester.pumpAndSettle();
      await _tapBack(tester); // 감옥을 그리지 않고 닫는다

      expect(find.text('구역 정보를 먼저 설정해주세요'), findsOneWidget);
      await tester.tap(find.text('경찰과 도둑')); // 모드 행
      await tester.pumpAndSettle();
      await swipeToMode(tester, '술래잡기');
      await tester.tap(find.text('다음'));
      await tester.pumpAndSettle();

      expect(find.text('구역 정보를 먼저 설정해주세요'), findsNothing);
      expect(find.text('감옥'), findsNothing);
      expect(find.text('술래잡기'), findsOneWidget);
    },
  );
}
