import 'package:cops_and_robbers/features/game/data/models/game_area_model.dart';
import 'package:cops_and_robbers/features/game/domain/revealed_split.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('splitRevealed_separates_sheriffs_from_wanted_when_teams_differ', () {
    const wanted = LatLngModel(latitude: 37.5, longitude: 126.9);
    const sheriff = LatLngModel(latitude: 37.6, longitude: 126.8);
    const unnamed = LatLngModel(latitude: 37.7, longitude: 126.7);

    final split = splitRevealed(
      {5: wanted, 12: sheriff, 13: unnamed},
      {5: 'ROBBER', 12: 'POLICE'},
    );

    // 팀을 모르는 위치는 지금처럼 쫓기는 쪽 발자국으로 둔다
    expect(split.runners, {5: wanted, 13: unnamed});
    expect(split.chasers, {12: sheriff});
  });
}
