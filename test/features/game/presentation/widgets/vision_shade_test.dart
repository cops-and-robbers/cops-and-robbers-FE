import 'dart:math' as math;

import 'package:cops_and_robbers/features/game/presentation/widgets/vision_shade.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

/// 좀비 모드 시야 안개 (#754) — 시야 안은 비우고, 시야 밖은 안개 그림과 같은 색 단색으로 덮는다.
void main() {
  const me = LatLng(37.5600, 126.9970); // 을지로 근처, 시안 캡처 자리

  double metersFrom(LatLng a, LatLng b) => Geolocator.distanceBetween(
    a.latitude,
    a.longitude,
    b.latitude,
    b.longitude,
  );

  // 감염 3명 — 좀비 시야 200m. 안개 그림 가운데 구멍(반 폭의 [fogHoleFraction])이 정확히 200m여야
  // 시야 안에 선 생존자 쪽 지도가 안 가려진다
  test('fog_picture_hole_matches_200m_sight_around_me', () {
    final b = fogBounds(me, 200);
    final halfWidth = metersFrom(
      me,
      LatLng(me.latitude, b.northeast.longitude),
    );
    final halfHeight = metersFrom(
      me,
      LatLng(b.northeast.latitude, me.longitude),
    );
    expect(halfWidth * fogHoleFraction, closeTo(200, 1));
    // 미터로 정사각형이어야 구멍이 찌그러지지 않는다
    expect(halfHeight, closeTo(halfWidth, 1));
  });

  test('flat_fog_outside_picture_leaves_exactly_the_picture_area_open', () {
    final outer = fogOuterPolygon(me, 200, isDark: true, opacity: 1);
    final b = fogBounds(me, 200);
    expect(outer.holes.single.toSet(), {
      b.southwest,
      LatLng(b.southwest.latitude, b.northeast.longitude),
      b.northeast,
      LatLng(b.northeast.latitude, b.southwest.longitude),
    });
  });

  // 앱을 켠 직후 안개 그림을 굽는 동안(또는 실패) — 단색이 시야 원 바로 밖부터 덮어야
  // 200m 시야인데 300m 떨어진 곳이 그대로 보이지 않는다
  test(
    'flat_fog_covers_from_the_sight_edge_while_fog_picture_is_not_ready',
    () {
      final outer = fogOuterPolygon(
        me,
        200,
        isDark: true,
        opacity: 1,
        pictureReady: false,
      );
      final farthest = outer.holes.single
          .map((p) => metersFrom(me, p))
          .reduce(math.max);
      expect(farthest, closeTo(200, 1.5));
    },
  );

  // 첫 감염으로 좀비 안개가 생기는 중간 — 단색도 그림과 같이 옅어져야 이음매가 안 보인다
  test('flat_fog_is_half_as_dense_when_fog_is_half_faded_in', () {
    final full = fogOuterPolygon(me, 400, isDark: true, opacity: 1);
    final half = fogOuterPolygon(me, 400, isDark: true, opacity: 0.5);
    expect(half.fillColor.a, closeTo(full.fillColor.a / 2, 0.01));
  });

  test('3d_fog_puffs_stand_just_outside_the_sight_not_inside', () {
    final spots = fogPuffSpots(me, 200);
    final nearest = spots.map((s) => metersFrom(me, s.at)).reduce(math.min);
    expect(nearest, greaterThan(200));
    expect(nearest, lessThan(260));
  });

  // 경계 가까운 줄이 먼저 솟고, 바깥 줄은 늦게 솟는다 — 한꺼번에 튀어나오지 않게
  test('inner_puffs_rise_before_outer_puffs_while_camera_tilts', () {
    expect(fogPuffRise(0.3, 0.0), greaterThan(fogPuffRise(0.3, 0.25)));
    expect(fogPuffRise(0, 0), 0);
    expect(fogPuffRise(1, 0.25), 1);
  });

  test('approximate_circle_keeps_every_point_at_the_radius', () {
    final points = approximateCircle(me, 300);
    final worst = points
        .map((p) => (metersFrom(me, p) - 300).abs())
        .reduce(math.max);
    expect(worst, lessThan(1.5));
  });
}
