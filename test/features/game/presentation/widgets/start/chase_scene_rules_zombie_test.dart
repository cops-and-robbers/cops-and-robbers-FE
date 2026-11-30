import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/start/chase_scene_rules.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final ko = lookupAppLocalizations(const Locale('ko'));

  // 좀비 출동을 기다리는 장면: 감염 규칙과 시야 규칙이 나온다
  test(
    'wait_rules_talk_about_infecting_and_sight_when_zombies_wait_to_move_out',
    () {
      final rules = chaseSceneRules(
        ko,
        mode: ChaseSceneMode.policeWait,
        gameMode: GameMode.zombie,
        isPolice: true,
        revealMinutes: 5,
      );
      expect(rules.first, '생존자의 QR을 스캔하면 감염시켜요');
      expect(rules, contains('위치는 5분마다 공개되고, 생존자는 내 시야에 들어와야 보여요'));
    },
  );

  test('survivor_rules_have_no_jailbreak_line_when_room_is_zombie_mode', () {
    for (final mode in [
      ChaseSceneMode.robberExplainer,
      ChaseSceneMode.rulesReplay,
    ]) {
      final rules = chaseSceneRules(
        ko,
        mode: mode,
        gameMode: GameMode.zombie,
        isPolice: false,
        revealMinutes: 5,
      );
      expect(rules.any((r) => r.contains('감옥') || r.contains('탈옥')), isFalse);
    }
  });

  test('robber_rules_are_unchanged_when_room_is_cops_and_robbers', () {
    final rules = chaseSceneRules(
      ko,
      mode: ChaseSceneMode.robberExplainer,
      gameMode: GameMode.copsAndRobbers,
      isPolice: false,
      revealMinutes: 5,
    );
    expect(rules, [
      ko.startRuleQrCaught,
      ko.startRuleMyReveal(5),
      ko.startRulePing,
      ko.startRuleJailbreak,
    ]);
  });
}
