import 'package:cops_and_robbers/core/constants/app_colors.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/infection_alarm.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const phone = Size(393, 852);

  // 진행도 = 경보가 시작된 뒤 지난 시간 / 2.3초
  double at(int ms) => ms / InfectionAlarm.duration.inMilliseconds;

  group('InfectionAlarm.reach', () {
    final probes = [
      for (var x = 4.0; x < 393; x += 37)
        for (var y = 4.0; y < 852; y += 71) Offset(x, y),
    ];

    test('zombie_screen_shows_nowhere_while_alarm_only_rings', () {
      final reach = InfectionAlarm.reach(phone, at(700));
      expect(probes.where(reach.contains), isEmpty);
    });

    test('zombie_screen_covers_every_point_once_seeping_ends', () {
      final reach = InfectionAlarm.reach(phone, at(1800));
      expect(probes.where(reach.contains).length, probes.length);
    });

    // 알갱이가 화면 곳곳에서 섞여 들어와야 "오염되는" 느낌이 난다(한쪽에서 번지면 번짐 효과와 같다)
    test('zombie_grains_appear_all_over_screen_half_way_through', () {
      final reach = InfectionAlarm.reach(phone, at(1300));
      final hit = probes.where(reach.contains).toList();
      expect(
        hit.length,
        inInclusiveRange(probes.length * .2, probes.length * .8),
      );
      expect(hit.any((p) => p.dy < 852 / 3), isTrue, reason: '위쪽');
      expect(hit.any((p) => p.dy > 852 * 2 / 3), isTrue, reason: '아래쪽');
    });

    // 한 번 좀비 화면이 된 알갱이가 다시 생존자로 돌아오면 깜빡여 보인다
    test('seeped_grain_stays_zombie_as_seeping_goes_on', () {
      final seepedAt = <Offset, int>{};
      for (var ms = 800; ms <= 1800; ms += 25) {
        final reach = InfectionAlarm.reach(phone, at(ms));
        for (final p in probes) {
          if (reach.contains(p)) {
            seepedAt.putIfAbsent(p, () => ms);
          } else {
            expect(
              seepedAt.containsKey(p),
              isFalse,
              reason: '$p: ${seepedAt[p]}ms에 섞였다가 ${ms}ms에 풀렸다',
            );
          }
        }
      }
    });
  });

  group('InfectionAlarm', () {
    final zombieKey = GlobalKey();

    Future<void> pumpAlarm(
      WidgetTester tester,
      ValueNotifier<double> progress,
    ) async {
      tester.view.physicalSize = phone * 3;
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      // 앱처럼 ScreenUtil(글자 크기)과 화면 크기가 주어진 자리에 띄운다
      await tester.pumpWidget(
        ScreenUtilInit(
          designSize: phone,
          builder: (_, _) => MaterialApp(
            home: InfectionAlarm(
              progress: progress,
              tapeTop: '감염자 발생',
              tapeBottom: '격리 불가',
              survivor: const Text('생존자'),
              zombie: Text('좀비', key: zombieKey),
            ),
          ),
        ),
      );
    }

    testWidgets('alarm_rings_over_survivor_before_zombie_seeps_in', (
      tester,
    ) async {
      final progress = ValueNotifier<double>(0);
      addTearDown(progress.dispose);
      await pumpAlarm(tester, progress);
      expect(find.text('생존자'), findsOneWidget);
      expect(find.text('좀비'), findsNothing);
      expect(find.text('감염자 발생'), findsNothing);

      progress.value = at(700);
      await tester.pump();
      expect(find.text('생존자'), findsOneWidget);
      expect(find.text('좀비'), findsNothing);
      expect(find.text('감염자 발생'), findsWidgets);
      expect(find.text('격리 불가'), findsWidgets);

      progress.value = at(1300);
      await tester.pump();
      expect(find.text('생존자'), findsOneWidget);
      expect(find.text('좀비'), findsOneWidget);
    });

    testWidgets('only_zombie_screen_remains_when_alarm_ends', (tester) async {
      final progress = ValueNotifier<double>(0);
      addTearDown(progress.dispose);
      await pumpAlarm(tester, progress);
      progress.value = 1;
      await tester.pump();
      expect(find.text('좀비'), findsOneWidget);
      expect(find.text('생존자'), findsNothing);
      expect(find.text('감염자 발생'), findsNothing);
      expect(find.text('격리 불가'), findsNothing);
    });

    // 좀비 공개 띠가 효과 도중이나 끝에 새로 만들어지면 들어오기 연출이 처음부터 다시 돈다
    testWidgets('zombie_screen_keeps_its_state_through_whole_alarm', (
      tester,
    ) async {
      final progress = ValueNotifier<double>(0);
      addTearDown(progress.dispose);
      await pumpAlarm(tester, progress);
      final before = tester.element(find.byKey(zombieKey, skipOffstage: false));
      for (final ms in [700, 1300, 1900, 2300]) {
        progress.value = at(ms);
        await tester.pump();
        expect(
          tester.element(find.byKey(zombieKey, skipOffstage: false)),
          same(before),
          reason: '${ms}ms',
        );
      }
    });

    // 게임 시작 때 좀비로 뽑힌 사람 — 덜컹하며 밀린 화면 옆으로 아래층(흰 장면)이 비치면 안 된다
    testWidgets('alarm_backs_screen_with_black_only_while_it_jolts', (
      tester,
    ) async {
      final progress = ValueNotifier<double>(0);
      addTearDown(progress.dispose);
      await pumpAlarm(tester, progress);
      Color backing() => tester
          .widget<ColoredBox>(
            find
                .descendant(
                  of: find.byType(InfectionAlarm),
                  matching: find.byType(ColoredBox),
                )
                .first,
          )
          .color;

      progress.value = at(700);
      await tester.pump();
      expect(backing(), AppColors.transparent);

      progress.value = at(1900);
      await tester.pump();
      expect(backing(), AppColors.pureBlack);
    });
  });

  // 게임 도중 감염되면 게임 화면 위에 경보만 얹는다. 지도는 계속 눌려야 한다
  group('InfectionAlarmOverlay', () {
    Future<void> pumpOverlay(
      WidgetTester tester,
      ValueNotifier<double> progress,
      VoidCallback onMapTap,
    ) async {
      tester.view.physicalSize = phone * 3;
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        ScreenUtilInit(
          designSize: phone,
          builder: (_, _) => MaterialApp(
            home: Stack(
              fit: StackFit.expand,
              children: [
                GestureDetector(
                  onTap: onMapTap,
                  child: const ColoredBox(color: Colors.white),
                ),
                InfectionAlarmOverlay(
                  progress: progress,
                  tapeTop: '감염자가 생겼어요',
                  tapeBottom: '모두 대피해요',
                  seepNoise: false,
                ),
              ],
            ),
          ),
        ),
      );
    }

    testWidgets('alarm_tapes_cross_game_screen_only_while_alarm_rings', (
      tester,
    ) async {
      final progress = ValueNotifier<double>(0);
      addTearDown(progress.dispose);
      await pumpOverlay(tester, progress, () {});
      expect(find.text('감염자가 생겼어요'), findsNothing);

      progress.value = at(1000);
      await tester.pump();
      expect(find.text('감염자가 생겼어요'), findsWidgets);
      expect(find.text('모두 대피해요'), findsWidgets);

      progress.value = 1;
      await tester.pump();
      expect(find.text('감염자가 생겼어요'), findsNothing);
      expect(find.text('모두 대피해요'), findsNothing);
    });

    testWidgets('map_under_alarm_still_takes_taps_while_alarm_rings', (
      tester,
    ) async {
      final progress = ValueNotifier<double>(0);
      addTearDown(progress.dispose);
      var taps = 0;
      await pumpOverlay(tester, progress, () => taps++);
      progress.value = at(1000);
      await tester.pump();
      // 경고 띠가 지나가는 자리(화면 30% 높이)를 눌러도 아래 지도가 받는다
      await tester.tapAt(const Offset(196, 852 * .30));
      expect(taps, 1);
    });
  });
}
