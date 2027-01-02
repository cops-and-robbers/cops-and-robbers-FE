import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/features/session/presentation/widgets/game_rules_content.dart';
import 'package:cops_and_robbers/features/session/presentation/widgets/team_section.dart';
import 'package:flutter_test/flutter_test.dart';

import 'creation_flow_fakes.dart' show loadAppFonts;
import 'waiting_room_fakes.dart';

void main() {
  setUpAll(loadAppFonts);

  // 처음 온 방장이 참가자를 기다리며 "이 모드는 어떻게 이기지?"를 확인한다
  for (final (mode, title, win) in [
    (GameMode.copsAndRobbers, '경찰과 도둑', '끝까지 한 명이라도 남으면 도둑 승리'),
    (GameMode.hideAndSeek, '술래잡기', '끝까지 한 명이라도 남으면 도망자 승리'),
    (GameMode.zombie, '누가 될까요?', '끝까지 한 명이라도 남으면 생존자 승리'),
  ]) {
    testWidgets('host_reads_the_win_rule_when_a_${mode.name}_room_opens', (
      tester,
    ) async {
      await pumpRoom(tester, players: 7, gameMode: mode);
      expect(find.text(title), findsOneWidget);
      expect(find.text('어떻게 이기나요?'), findsOneWidget);
      expect(find.text(win), findsOneWidget);
      expect(find.text('게임 규칙 보기'), findsOneWidget);
    });
  }

  testWidgets('host_sees_the_intro_above_both_teams_when_seven_players_wait', (
    tester,
  ) async {
    await pumpRoom(tester, players: 7, gameMode: GameMode.copsAndRobbers);
    expect(find.byType(TeamSection), findsNWidgets(2));
    expect(
      tester.getBottomLeft(find.text('게임 규칙 보기')).dy,
      lessThan(tester.getTopLeft(find.byType(TeamSection).first).dy),
    );
  });

  // 12번은 도둑이다 — 내 팀이 어디든 추격자가 위, 도망자가 아래
  testWidgets('police_team_stays_on_top_when_i_am_a_robber', (tester) async {
    await pumpRoom(
      tester,
      players: 7,
      gameMode: GameMode.copsAndRobbers,
      me: 12,
    );
    expect(
      tester.getTopLeft(find.text('경찰팀')).dy,
      lessThan(tester.getTopLeft(find.text('도둑팀')).dy),
    );
  });

  testWidgets('host_reads_the_rules_when_tapping_the_link_in_a_tag_room', (
    tester,
  ) async {
    await pumpRoom(tester, players: 5, gameMode: GameMode.hideAndSeek);
    await tester.tap(find.text('게임 규칙 보기'));
    await tester.pumpAndSettle();

    expect(find.byType(GameRulesContent), findsOneWidget);
  });
}
