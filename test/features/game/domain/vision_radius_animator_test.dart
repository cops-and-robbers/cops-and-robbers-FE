import 'package:cops_and_robbers/features/game/domain/vision_radius_animator.dart';
import 'package:flutter_test/flutter_test.dart';

/// 구역 500m, 생존자 8명 방. 서버 반경: 감염 0명이면 좀비 null·생존자 100m,
/// 1명이면 좀비 400m·생존자 200m, 2명이면 양쪽 300m, 4명이면 좀비 100m·생존자 null.
void main() {
  final t0 = DateTime(2026, 12, 4, 15);
  DateTime at(int ms) => t0.add(Duration(milliseconds: ms));

  test('fog_is_drawn_at_once_when_game_screen_opens_with_a_radius', () {
    final a = VisionRadiusAnimator()..setTarget(200, at: t0);

    expect(a.frameAt(t0), (radius: 200.0, opacity: 1.0));
    expect(a.isAnimatingAt(t0), isFalse);
  });

  test(
    'survivor_sight_grows_from_200m_to_300m_over_800ms_when_second_survivor_is_infected',
    () {
      final a = VisionRadiusAnimator()
        ..setTarget(200, at: t0)
        ..setTarget(300, at: t0);

      expect(a.frameAt(t0)!.radius, 200);
      final mid = a.frameAt(at(400))!.radius;
      expect(mid, greaterThan(200));
      expect(mid, lessThan(300));
      expect(a.frameAt(at(800)), (radius: 300.0, opacity: 1.0));
      expect(a.isAnimatingAt(at(800)), isFalse);
    },
  );

  test(
    'zombie_fog_appears_at_400m_and_only_fades_in_when_first_survivor_is_infected',
    () {
      final a = VisionRadiusAnimator()
        ..setTarget(null, at: t0)
        ..setTarget(400, at: t0);

      expect(a.frameAt(t0), (radius: 400.0, opacity: 0.0));
      expect(a.frameAt(at(200))!.radius, 400);
      expect(a.frameAt(at(400)), (radius: 400.0, opacity: 1.0));
    },
  );

  test(
    'survivor_fog_fades_out_where_it_was_when_half_of_survivors_are_infected',
    () {
      final a = VisionRadiusAnimator()
        ..setTarget(100, at: t0)
        ..setTarget(null, at: t0);

      final mid = a.frameAt(at(200))!;
      expect(mid.radius, 100);
      expect(mid.opacity, inExclusiveRange(0, 1));
      expect(a.frameAt(at(400)), isNull);
    },
  );

  test('fog_jumps_to_zombie_radius_without_growing_when_i_am_infected', () {
    final a = VisionRadiusAnimator()
      ..setTarget(200, at: t0)
      ..setTarget(400, at: t0, snap: true);

    expect(a.frameAt(t0), (radius: 400.0, opacity: 1.0));
  });

  test(
    'fog_keeps_moving_from_where_it_is_when_another_infection_arrives_mid_animation',
    () {
      final a = VisionRadiusAnimator()
        ..setTarget(400, at: t0)
        ..setTarget(300, at: t0);
      final shownAt400 = a.frameAt(at(400))!.radius;

      a.setTarget(200, at: at(400));

      expect(a.frameAt(at(400))!.radius, shownAt400);
      expect(a.frameAt(at(1200))!.radius, 200);
    },
  );

  test('same_radius_again_does_not_restart_animation_on_next_reveal', () {
    final a = VisionRadiusAnimator()
      ..setTarget(200, at: t0)
      ..setTarget(300, at: t0);

    a.setTarget(300, at: at(400));

    expect(a.frameAt(at(800)), (radius: 300.0, opacity: 1.0));
  });

  // 첫 감염으로 좀비 안개가 생기는 중(200ms, 진하기 절반)에 두 번째 감염(300m)이 오면
  // 진하기가 한 번에 짙어지지 않고 그 자리에서 이어 짙어진다
  test(
    'fog_keeps_fading_in_from_half_when_second_infection_arrives_mid_fade',
    () {
      final a = VisionRadiusAnimator()
        ..setTarget(null, at: t0)
        ..setTarget(400, at: t0);
      final half = a.frameAt(at(200))!.opacity;

      a.setTarget(300, at: at(200));

      expect(a.frameAt(at(200))!.opacity, closeTo(half, 0.001));
      expect(a.frameAt(at(1000)), (radius: 300.0, opacity: 1.0));
    },
  );
}
