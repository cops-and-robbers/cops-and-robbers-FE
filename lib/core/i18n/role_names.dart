import '../../l10n/app_localizations.dart';
import '../constants/game_mode.dart';

/// 팀/역할 표시 이름의 단일 출처. 서버 팀 값(POLICE/ROBBER)은 그대로 두고
/// 화면에 보이는 이름만 모드별로 바꾼다.
String teamName(
  AppLocalizations l10n,
  GameMode mode, {
  required bool isPolice,
}) {
  // 수배범은 늘 1명이라 "팀"을 붙이지 않는다
  if (mode == GameMode.wanted) return roleLabel(l10n, mode, isPolice: isPolice);
  if (mode == GameMode.zombie) {
    return isPolice ? l10n.gameTeamZombie : l10n.gameTeamSurvivor;
  }
  if (mode == GameMode.hideAndSeek) {
    return isPolice ? l10n.gameTeamSeeker : l10n.gameTeamHider;
  }
  return isPolice ? l10n.gameTeamCop : l10n.gameTeamRobber;
}

String roleLabel(
  AppLocalizations l10n,
  GameMode mode, {
  required bool isPolice,
}) {
  if (mode == GameMode.wanted) {
    return isPolice ? l10n.gameRoleSheriffLabel : l10n.gameRoleWantedLabel;
  }
  if (mode == GameMode.zombie) {
    return isPolice ? l10n.gameRoleZombieLabel : l10n.gameRoleSurvivorLabel;
  }
  if (mode == GameMode.hideAndSeek) {
    return isPolice ? l10n.gameRoleSeekerLabel : l10n.gameRoleHiderLabel;
  }
  return isPolice ? l10n.gameRoleCopLabel : l10n.gameRoleRobberLabel;
}

String modeName(AppLocalizations l10n, GameMode mode) => switch (mode) {
  GameMode.hideAndSeek => l10n.gameModeHideAndSeek,
  GameMode.zombie => l10n.gameModeZombie,
  GameMode.wanted => l10n.gameModeWanted,
  _ => l10n.gameModeCopsAndRobbers,
};

/// 술래잡기면 `tag`, 좀비면 `zombie`, 현상수배면 `wanted`,
/// 그 외(알 수 없는 모드와 `wanted`를 안 준 현상수배 포함)는 `classic` 문구를 쓴다.
String byMode(
  GameMode mode, {
  required String classic,
  required String tag,
  required String zombie,
  String? wanted,
}) => switch (mode) {
  GameMode.hideAndSeek => tag,
  GameMode.zombie => zombie,
  GameMode.wanted => wanted ?? classic,
  _ => classic,
};
