import 'dart:math' as math;

import 'package:cops_and_robbers/features/game/presentation/widgets/vision_shade.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

/// 좀비 모드 시야 그림자 — 시야 안은 비우고, 경계에서 시작해 멀어질수록 어두워진다.
void main() {
  const me = LatLng(37.5600, 126.9970); // 을지로 근처, 시안 캡처 자리

  double metersFrom(LatLng a, LatLng b) => Geolocator.distanceBetween(
    a.latitude,
    a.longitude,
    b.latitude,
    b.longitude,
  );

  /// [meters] 떨어진 곳을 덮는 층들의 불투명도를 겹쳐 계산한다
  double darknessAt(Set<Polygon> layers, double meters) {
    var clear = 1.0;
    for (final p in layers) {
      final holeRadius = metersFrom(me, p.holes.single.first);
      if (meters > holeRadius) clear *= 1 - p.fillColor.a;
    }
    return 1 - clear;
  }

  // 감염 3명 — 좀비 시야 200m. 시야 안(150m)에 서 있는 생존자 쪽 지도는 가리면 안 된다
  test('zombie_shade_leaves_inside_of_200m_sight_clear', () {
    final layers = visionShadePolygons(me, 200, isDark: true);
    expect(darknessAt(layers, 150), 0);
  });

  test('zombie_shade_starts_at_25_percent_right_outside_the_sight', () {
    final layers = visionShadePolygons(me, 200, isDark: true);
    expect(darknessAt(layers, 205), closeTo(0.25, 0.01));
  });

  test('zombie_shade_reaches_50_percent_far_outside_the_sight', () {
    final layers = visionShadePolygons(me, 200, isDark: true);
    expect(darknessAt(layers, 2000), closeTo(0.50, 0.01));
  });

  // 생존자(라이트 지도)는 밝은 지도가 탁해지지 않게 더 옅다
  test('survivor_shade_goes_from_8_to_30_percent_on_light_map', () {
    final layers = visionShadePolygons(me, 400, isDark: false);
    expect(darknessAt(layers, 405), closeTo(0.08, 0.01));
    expect(darknessAt(layers, 4000), closeTo(0.30, 0.01));
  });

  test('first_hole_follows_my_position_and_sight_radius', () {
    final layers = visionShadePolygons(me, 200, isDark: true);
    final distances = [
      for (final p in layers) metersFrom(me, p.holes.single.first),
    ]..sort();
    expect(distances.first, closeTo(200, 1));
  });

  test('approximate_circle_keeps_every_point_at_the_radius', () {
    final points = approximateCircle(me, 300);
    final worst = points
        .map((p) => (metersFrom(me, p) - 300).abs())
        .reduce(math.max);
    expect(worst, lessThan(1.5));
  });
}
