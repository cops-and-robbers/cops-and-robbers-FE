import 'package:intl/intl.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/character_assets.dart';
import '../../../../core/constants/game_mode.dart';
import '../../../../core/i18n/role_names.dart';
import '../../../../core/services/background/lock_screen_status.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/reveal_schedule.dart';

/// 게임 값과 언어로 잠금 화면 현황을 만든다. 시각·네트워크에 닿지 않는 순수 함수.
LockScreenStatus buildLockScreenStatus({
  required DateTime start,
  required Duration roundLength,
  required Duration? chaserWait,
  required Duration? interval,
  required DateTime now,
  required int? aliveRobbers,
  required int? totalRobbers,
  required bool isEventGame,
  required bool isRobberTeam,
  required GameMode gameMode,
  required AppLocalizations l10n,
  DateTime? nextShrinkAt,
}) {
  final nextReveal = nextRevealAt(
    start: start,
    chaserWait: chaserWait,
    interval: interval,
    now: now,
  );
  // 이벤트 모드는 체포해도 수감되지 않아 도주 중 수가 줄지 않는다 — 보여 주면 오해를 부른다.
  final showRobbers =
      !isEventGame && aliveRobbers != null && totalRobbers != null;
  // 감염 모드는 잡힌 생존자가 명단에서 빠져 전체 수가 늘 남은 수와 같다 — 분모를 보내지 않는다.
  // iOS 카드는 전체 수가 없으면 이 줄을 숨긴다.
  final showTotal = showRobbers && !gameMode.infectsOnCatch;
  // 테마는 앱 게임 화면(역할 공개 배너)과 같은 규칙: 밝은 판은 파랑, 어두운 판은 초록(좀비 모드는 좀비 색).
  final isDark = gameMode.isDarkFor(isPolice: !isRobberTeam);
  final accent = !isDark
      ? AppColors.blue
      : (gameMode == GameMode.zombie ? AppColors.zombie : AppColors.green);

  return LockScreenStatus(
    startAt: start,
    endAt: start.add(roundLength),
    nextRevealAt: nextReveal,
    aliveRobbers: showRobbers ? aliveRobbers : null,
    totalRobbers: showTotal ? totalRobbers : null,
    title: l10n.appTitle,
    robbersText: showRobbers
        ? byMode(
            gameMode,
            classic: l10n.lockScreenRemainingRobbers(
              aliveRobbers,
              totalRobbers,
            ),
            tag: l10n.lockScreenRemainingRobbersTag(aliveRobbers, totalRobbers),
            zombie: l10n.lockScreenRemainingRobbersZombie(aliveRobbers),
            wanted: l10n.lockScreenRemainingRobbersWanted(
              aliveRobbers,
              totalRobbers,
            ),
          )
        : null,
    revealText: nextReveal == null
        ? null
        : l10n.lockScreenRevealAt(
            DateFormat.Hm(l10n.localeName).format(nextReveal.toLocal()),
          ),
    remainingTimeLabel: l10n.lockScreenRemainingTime,
    remainingRobbersLabel: byMode(
      gameMode,
      classic: l10n.lockScreenRobbersLabel,
      tag: l10n.lockScreenHidersLabel,
      zombie: l10n.lockScreenSurvivorsLabel,
      wanted: l10n.lockScreenRobbersLabelWanted,
    ),
    locationRevealLabel: l10n.lockScreenLocationReveal,
    gameOverLabel: l10n.lockScreenGameOver,
    isRobberTeam: isRobberTeam,
    teamLabel: roleLabel(l10n, gameMode, isPolice: !isRobberTeam),
    localeCode: l10n.localeName,
    characterKey: characterTeamKey(gameMode, isPolice: !isRobberTeam),
    isDark: isDark,
    accentArgb: accent.toARGB32(),
    nextShrinkAt: nextShrinkAt,
    shrinkText: nextShrinkAt == null
        ? null
        : l10n.lockScreenShrinkAt(
            DateFormat.Hm(l10n.localeName).format(nextShrinkAt.toLocal()),
          ),
    shrinkLabel: nextShrinkAt == null ? null : l10n.lockScreenShrink,
  );
}
