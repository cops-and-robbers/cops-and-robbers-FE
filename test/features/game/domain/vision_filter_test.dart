import 'package:cops_and_robbers/features/game/domain/entities/area_shape.dart';
import 'package:cops_and_robbers/features/game/domain/vision_filter.dart';
import 'package:flutter_test/flutter_test.dart';

/// 구역 반경 500m 방. 서버는 아무도 감염되지 않았을 때 좀비 null·생존자 100m,
/// 생존자 8명 중 2명 감염이면 양쪽 300m, 4명 감염이면 좀비 100m·생존자 null을 준다.
/// 위도 0.0005° ≈ 55.7m, 0.002° ≈ 223m.
void main() {
  const me = GeoPoint(latitude: 37.5500, longitude: 127.0700);
  const near = GeoPoint(latitude: 37.5505, longitude: 127.0700); // 약 55.7m
  const far = GeoPoint(latitude: 37.5520, longitude: 127.0700); // 약 223m

  // 나는 생존자 22. 좀비 11(가까움)·12(멂), 같은 편 생존자 33(멂)
  final reveals = <int, RevealedPoint>{
    11: (team: 'POLICE', point: near),
    12: (team: 'POLICE', point: far),
    33: (team: 'ROBBER', point: far),
    22: (team: 'ROBBER', point: me),
  };

  Map<int, GeoPoint> seenBySurvivor({GeoPoint? at = me, int? radius = 100}) =>
      visibleReveals(
        reveals: reveals,
        myParticipantId: 22,
        myTeam: 'ROBBER',
        myPosition: at,
        visionRadiusMeters: radius,
      );

  test(
    'survivor_sees_zombie_56m_away_but_not_one_223m_away_when_sight_is_100m',
    () {
      expect(seenBySurvivor().keys.toSet(), {11, 33});
    },
  );

  test('teammate_stays_on_map_when_they_are_outside_my_sight', () {
    expect(seenBySurvivor(), containsPair(33, far));
  });

  test('my_own_reveal_is_not_drawn_when_server_lists_me', () {
    expect(seenBySurvivor().containsKey(22), isFalse);
  });

  test(
    'every_zombie_shows_when_survivor_sight_turns_unlimited_after_half_are_infected',
    () {
      expect(seenBySurvivor(radius: null).keys.toSet(), {11, 12, 33});
    },
  );

  test('zombies_are_hidden_but_teammates_stay_when_my_location_is_unknown', () {
    expect(seenBySurvivor(at: null).keys.toSet(), {33});
  });

  test('far_zombie_appears_when_i_walk_toward_it_using_the_same_reveal', () {
    const closer = GeoPoint(
      latitude: 37.5515,
      longitude: 127.0700,
    ); // 12번까지 약 55.7m
    expect(seenBySurvivor(at: closer).keys.toSet(), {
      12,
      33,
    }); // 11은 약 111m로 벗어난다
  });

  // 경계: 거리 ≤ 반경이면 보인다. 55.7m 떨어진 좀비는 반경 56m에서 보이고 55m에서 안 보인다.
  test(
    'zombie_is_visible_when_distance_is_within_or_exactly_on_the_radius',
    () {
      expect(seenBySurvivor(radius: 56).containsKey(11), isTrue);
      expect(seenBySurvivor(radius: 55).containsKey(11), isFalse);
      // 거리와 반경이 똑같은 경우: 같은 자리에 선 좀비(거리 0)는 반경 0에서도 보인다
      final onMe = visibleReveals(
        reveals: {11: (team: 'POLICE', point: me)},
        myParticipantId: 22,
        myTeam: 'ROBBER',
        myPosition: me,
        visionRadiusMeters: 0,
      );
      expect(onMe.containsKey(11), isTrue);
    },
  );

  test('zombie_sees_every_survivor_when_nobody_is_infected_yet', () {
    final seen = visibleReveals(
      reveals: reveals,
      myParticipantId: 11,
      myTeam: 'POLICE',
      myPosition: near,
      visionRadiusMeters: visionRadiusFor(
        isPolice: true,
        chaserRadiusMeters: null,
        runnerRadiusMeters: 100,
      ),
    );
    expect(seen.keys.toSet(), {12, 33, 22});
  });

  test('vision_radius_follows_my_side_when_both_radii_are_set', () {
    expect(
      visionRadiusFor(
        isPolice: true,
        chaserRadiusMeters: 300,
        runnerRadiusMeters: 100,
      ),
      300,
    );
    expect(
      visionRadiusFor(
        isPolice: false,
        chaserRadiusMeters: 300,
        runnerRadiusMeters: 100,
      ),
      100,
    );
  });
}
