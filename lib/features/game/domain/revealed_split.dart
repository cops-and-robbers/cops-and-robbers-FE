import '../../../core/constants/game_team.dart';
import '../data/models/game_area_model.dart';

/// 현상수배의 공개 위치를 수배범과 보안관으로 나눈다. 팀을 모르는 위치는 수배범 쪽에 둔다.
({Map<int, LatLngModel> runners, Map<int, LatLngModel> chasers}) splitRevealed(
  Map<int, LatLngModel> locations,
  Map<int, String> teams,
) => (
  runners: {
    for (final MapEntry(:key, :value) in locations.entries)
      if (!GameTeam.isPolice(teams[key])) key: value,
  },
  chasers: {
    for (final MapEntry(:key, :value) in locations.entries)
      if (GameTeam.isPolice(teams[key])) key: value,
  },
);
