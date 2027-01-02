import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/start/dispatch_countdown.dart';
import 'package:cops_and_robbers/features/session/presentation/widgets/mode_select_step.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';

import '../pages/creation_flow_fakes.dart' show loadAppFonts;

Future<void> _pump(
  WidgetTester tester, {
  GameMode selected = GameMode.copsAndRobbers,
  ValueChanged<GameMode>? onSelected,
  Locale locale = const Locale('ko'),
  Size size = const Size(393, 852),
  bool reduceMotion = false,
  double textScale = 1,
}) async {
  tester.view.physicalSize = size * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  var current = selected;
  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(393, 852),
      builder: (_, _) => MaterialApp(
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
              disableAnimations: reduceMotion,
              textScaler: TextScaler.linear(textScale),
            ),
            child: Scaffold(
              body: StatefulBuilder(
                builder: (context, setState) => ModeSelectStep(
                  selected: current,
                  onSelected: (mode) {
                    setState(() => current = mode);
                    onSelected?.call(mode);
                  },
                  onNext: () {},
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

/// 옆 카드로 한 칸 넘긴다 (양수 = 다음 모드)
Future<void> _swipe(WidgetTester tester, int direction) async {
  await tester.drag(find.byType(PageView), Offset(-280.0 * direction, 0));
  await tester.pumpAndSettle();
}

List<String> _assetsShown(WidgetTester tester) => [
  for (final svg in tester.widgetList<SvgPicture>(find.byType(SvgPicture)))
    if (svg.bytesLoader case final SvgAssetLoader loader) loader.assetName,
];

void main() {
  setUpAll(loadAppFonts);

  group('ModeSelectStep', () {
    testWidgets('picks_hide_and_seek_when_swiped_from_the_first_card', (
      tester,
    ) async {
      // 방장이 기본값(경찰과 도둑)에서 한 칸 넘겨 술래잡기를 고른다
      GameMode? picked;
      await _pump(tester, onSelected: (mode) => picked = mode);
      await tester.pumpAndSettle();

      await _swipe(tester, 1);

      expect(picked, GameMode.hideAndSeek);
    });

    testWidgets('moves_to_the_next_mode_when_its_peeking_edge_is_tapped', (
      tester,
    ) async {
      // 오른쪽에 살짝 보이는 다음 카드를 누른다
      GameMode? picked;
      await _pump(tester, onSelected: (mode) => picked = mode);
      await tester.pumpAndSettle();

      await tester.tapAt(
        Offset(385, tester.getCenter(find.byType(PageView)).dy),
      );
      await tester.pumpAndSettle();

      expect(picked, GameMode.hideAndSeek);
    });

    testWidgets('opens_on_the_current_mode_when_changing_from_zombie', (
      tester,
    ) async {
      // 좀비 방의 방장이 대기실에서 모드 변경을 연다
      await _pump(tester, selected: GameMode.zombie);
      await tester.pumpAndSettle();

      expect(find.text('좀비').hitTestable(), findsOneWidget);
      expect(find.text('술래잡기').hitTestable(), findsNothing);
    });

    testWidgets('shows_the_win_condition_of_the_centered_mode', (tester) async {
      await _pump(tester);
      await tester.pumpAndSettle();

      expect(find.text('끝까지 한 명이라도 남으면 도둑 승리').hitTestable(), findsOneWidget);
    });

    testWidgets('shows_police_and_robber_on_the_cops_card', (tester) async {
      await _pump(tester);
      await tester.pumpAndSettle();

      expect(
        _assetsShown(tester),
        containsAll([
          'assets/characters/police/start/default/chase.svg',
          'assets/characters/robber/start/default/chase.svg',
        ]),
      );
    });

    testWidgets('counts_down_on_entry_and_then_reveals_the_card', (
      tester,
    ) async {
      await _pump(tester);
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('3'), findsOneWidget);

      await tester.pumpAndSettle();

      expect(find.byType(DispatchCountdown), findsNothing);
    });

    testWidgets('counts_down_again_when_the_cops_card_comes_back', (
      tester,
    ) async {
      await _pump(tester);
      await tester.pumpAndSettle();
      await _swipe(tester, 1);

      await tester.drag(find.byType(PageView), const Offset(280, 0));
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.byType(DispatchCountdown), findsOneWidget);
    });

    testWidgets('raises_the_infection_alarm_then_leaves_only_the_zombie', (
      tester,
    ) async {
      await _pump(tester, selected: GameMode.zombie);
      await tester.pump(const Duration(milliseconds: 1000));
      expect(find.text('모두 대피해요'), findsWidgets);

      await tester.pumpAndSettle();

      expect(find.text('모두 대피해요'), findsNothing);
      expect(
        _assetsShown(tester),
        contains('assets/characters/zombie/start/default/role.svg'),
      );
    });

    testWidgets('skips_every_effect_when_animations_are_disabled', (
      tester,
    ) async {
      // 동작 줄이기를 켠 사람에게는 마지막 장면만 보여 준다
      await _pump(tester, reduceMotion: true);
      expect(find.byType(DispatchCountdown), findsNothing);

      await tester.pumpAndSettle();
      await _swipe(tester, 1);
      await _swipe(tester, 1);

      expect(find.text('모두 대피해요'), findsNothing);
      expect(
        _assetsShown(tester),
        contains('assets/characters/zombie/start/default/role.svg'),
      );
    });

    testWidgets('shows_the_wanted_card_when_swiped_past_zombie', (
      tester,
    ) async {
      GameMode? picked;
      await _pump(
        tester,
        selected: GameMode.zombie,
        onSelected: (mode) => picked = mode,
        size: const Size(360, 690),
      );
      await tester.pumpAndSettle();

      await _swipe(tester, 1);

      expect(picked, GameMode.wanted);
      expect(find.text('현상수배').hitTestable(), findsOneWidget);
      expect(
        find.text('현상금을 가장 많이 모으면 1등').hitTestable(),
        findsOneWidget,
      );
      // 그림은 #825 전까지 도둑 그림을 빌려 쓰고 연출이 없다
      expect(
        _assetsShown(tester),
        contains('assets/characters/robber/start/default/chase.svg'),
      );
      expect(
        _assetsShown(tester),
        isNot(contains('assets/characters/police/start/default/chase.svg')),
      );
      expect(find.byType(DispatchCountdown), findsNothing);
      expect(tester.takeException(), isNull);
    });

    for (final locale in const [
      Locale('ko'),
      Locale('en'),
      Locale('ja'),
      Locale('es'),
    ]) {
      testWidgets('fits_a_small_phone_in_${locale.languageCode}', (
        tester,
      ) async {
        await _pump(tester, locale: locale, size: const Size(320, 568));
        await tester.pumpAndSettle();
        await _swipe(tester, 1);
        await _swipe(tester, 1);
        await _swipe(tester, 1);

        expect(tester.takeException(), isNull);
      });
    }

    for (final locale in const [
      Locale('ko'),
      Locale('en'),
      Locale('ja'),
      Locale('es'),
    ]) {
      testWidgets(
        'fits_the_card_with_the_largest_system_text_in_${locale.languageCode}',
        (tester) async {
          // 눈이 침침해 폰 글씨를 가장 크게 켠 방장이 네 모드를 차례로 넘긴다
          await _pump(tester, locale: locale, textScale: 3);
          await tester.pumpAndSettle();
          await _swipe(tester, 1);
          await _swipe(tester, 1);
          await _swipe(tester, 1);

          expect(tester.takeException(), isNull);
        },
      );
    }
  });
}
