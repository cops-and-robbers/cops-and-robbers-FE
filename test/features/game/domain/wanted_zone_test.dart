import 'package:cops_and_robbers/features/game/domain/entities/area_shape.dart';
import 'package:cops_and_robbers/features/game/domain/wanted_zone.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const start = CircleShape(
    center: GeoPoint(latitude: 37.5665, longitude: 126.9780),
    radiusInMeters: 200,
  );

  CircleShape circle(double radius) =>
      CircleShape(center: start.center, radiusInMeters: radius);

  CircleShape playground(int round, {int? finalRadius = 100, int total = 7}) =>
      wantedPlayground(
        start: start,
        finalRadiusInMeters: finalRadius,
        round: round,
        totalRounds: total,
      );

  test('radius_is_start_when_first_round', () {
    expect(playground(1), circle(200));
  });

  test('radius_is_halfway_when_middle_round', () {
    expect(playground(4), circle(150));
  });

  test('radius_is_final_when_last_round', () {
    expect(playground(7), circle(100));
  });

  test('radius_is_start_when_shrink_is_off', () {
    expect(playground(4, finalRadius: null), circle(200));
  });

  test('radius_is_start_when_only_one_round', () {
    expect(playground(1, total: 1), circle(200));
  });

  test('radius_is_clamped_when_round_exceeds_total', () {
    expect(playground(9), circle(100));
  });
}
