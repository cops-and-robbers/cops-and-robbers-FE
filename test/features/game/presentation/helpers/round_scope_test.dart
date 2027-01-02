import 'dart:async';

import 'package:clock/clock.dart';
import 'package:cops_and_robbers/features/game/domain/entities/area_shape.dart';
import 'package:cops_and_robbers/features/game/domain/shrink_schedule.dart';
import 'package:cops_and_robbers/features/game/domain/zone_exit_detector.dart';
import 'package:cops_and_robbers/features/game/presentation/helpers/round_scope.dart';
import 'package:cops_and_robbers/features/game/presentation/helpers/shrink_controller.dart';
import 'package:cops_and_robbers/features/game/presentation/helpers/start_intro_controller.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // 다음 판으로 넘어간 뒤 이전 판의 타이머(축소·진동·출동·공지)가 새 판 화면을 건드리면 안 된다
  test('dispose_cancels_every_round_timer_when_round_is_replaced', () {
    fakeAsync((async) {
      withClock(async.getClock(DateTime(2026, 12, 31, 12)), () {
        var fired = 0;
        void fire() => fired++;
        Timer once() => Timer(const Duration(minutes: 1), fire);
        Timer every() =>
            Timer.periodic(const Duration(seconds: 1), (_) => fire());

        final round =
            RoundScope(
                zoneExitDetector: ZoneExitDetector(
                  onExitZone: () {},
                  onEnterZone: () {},
                ),
              )
              ..zoneExitVibrationTimer = every()
              ..shrinkTweenTimer = every()
              ..shrinkRetryTimer = once()
              ..zoneWarningTicker = every()
              ..policeReleaseTimer = once()
              ..dispatchCountdownTimer = once()
              ..roleBannerTimer = once()
              ..rulesHintTimer = once();
        round.noticeTimers.addAll([once(), once()]);
        final intro = StartIntroController(steps: [], hasPoliceWait: false);
        round.intro = intro;
        // 축소 컨트롤러는 다음 축소 시각에 타이머를 건다 — 시각이 되면 onChange가 불린다
        final nextAt = clock.now().add(const Duration(minutes: 1));
        const circle = CircleShape(
          center: GeoPoint(latitude: 37.55, longitude: 127.07),
          radiusInMeters: 100,
        );
        round.shrinkController = ShrinkController(
          stateAt: (now) => ShrinkState(
            stage: now.isBefore(nextAt) ? 0 : 1,
            current: circle,
            nextAt: now.isBefore(nextAt) ? nextAt : null,
            next: null,
          ),
          onChange: (_, {required animate}) => fire(),
        )..start();
        fired = 0; // start()의 첫 그리기는 타이머가 아니다
        // 타이머가 실제로 걸렸는지 먼저 확인 — 없으면 아래 0건이 아무것도 증명하지 못한다
        expect(async.pendingTimers, hasLength(11));

        round.dispose();
        async.elapse(const Duration(hours: 1));

        expect(fired, 0);
        // 시작 흐름은 타이머가 아니라 따로 확인한다 — 정리된 notifier는 구독을 거부한다
        expect(() => intro.addListener(() {}), throwsFlutterError);
      });
    });
  });
}
