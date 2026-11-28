import 'package:cops_and_robbers/features/game/presentation/widgets/infection_glitch.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const childKey = ValueKey('glitchChild');

  Future<void> pumpGlitch(
    WidgetTester tester, {
    required ValueNotifier<double> progress,
  }) async {
    tester.view.physicalSize = const Size(393, 852) * 3;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: InfectionGlitch(
          progress: progress,
          child: const SizedBox.expand(key: childKey),
        ),
      ),
    );
  }

  // 효과가 시작되기 전과 끝난 뒤에는 화면이 제자리다
  testWidgets(
    'glitch_leaves_screen_untouched_when_effect_has_not_started_or_has_finished',
    (tester) async {
      final progress = ValueNotifier<double>(0);
      await pumpGlitch(tester, progress: progress);
      expect(tester.getTopLeft(find.byKey(childKey)), Offset.zero);
      progress.value = 1;
      await tester.pump();
      expect(tester.getTopLeft(find.byKey(childKey)), Offset.zero);
    },
  );

  // 지직거림 한가운데: 가로로만 밀리고, 몇 번을 띄워도 같은 자리다
  testWidgets(
    'glitch_shakes_screen_sideways_the_same_way_every_time_when_effect_is_halfway',
    (tester) async {
      await pumpGlitch(tester, progress: ValueNotifier<double>(0.5));
      final first = tester.getTopLeft(find.byKey(childKey));
      expect(first.dx, isNot(0));
      expect(first.dy, 0);
      await pumpGlitch(tester, progress: ValueNotifier<double>(0.5));
      expect(tester.getTopLeft(find.byKey(childKey)), first);
    },
  );

  // 진행하는 동안 칸마다 다른 만큼 밀려 화면이 계단식으로 흔들린다
  testWidgets(
    'glitch_moves_screen_by_different_amounts_when_effect_progresses',
    (tester) async {
      final progress = ValueNotifier<double>(0.1);
      await pumpGlitch(tester, progress: progress);
      final offsets = <double>{};
      for (final p in [0.1, 0.2, 0.3, 0.4, 0.5, 0.6]) {
        progress.value = p;
        await tester.pump();
        offsets.add(tester.getTopLeft(find.byKey(childKey)).dx);
      }
      expect(offsets.length, 6);
    },
  );
}
