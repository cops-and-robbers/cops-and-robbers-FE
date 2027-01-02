import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/character_assets.dart';
import '../../../../core/constants/game_mode.dart';
import '../../../../core/constants/spacing_and_radius.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../../l10n/app_localizations.dart';

/// 대기방 위쪽 안내 — 그림, 제목, 이기는 법, 규칙 링크. 네 모드가 같이 쓴다 (#832)
class LobbyIntro extends StatelessWidget {
  const LobbyIntro({
    required this.gameMode,
    this.startChaserCount = 1,
    this.isDarkMode = false,
    this.onShowRules,
    super.key,
  });

  final GameMode gameMode;

  /// 시작할 때 뽑는 좀비 수 (좀비 모드만 쓴다)
  final int startChaserCount;

  /// 팀을 고르는 모드에서 내가 도둑이면 어두운 화면이다
  final bool isDarkMode;
  final VoidCallback? onShowRules;

  @override
  Widget build(BuildContext context) {
    final mode = gameMode;
    // 현상수배 안내만 시안(#832)에 맞춰 여백과 글자색이 다르다
    final isWanted = mode == GameMode.wanted;
    final l10n = AppLocalizations.of(context);
    final isDark = isDarkMode;
    final onShowRules = this.onShowRules;
    final linkColor = isDark ? AppColors.green800 : AppColors.blueVer2Basic;
    final bodyStyle = AppTextStyles.paragraph_14.copyWith(
      color: isDark
          ? AppColors.black200
          : (isWanted ? AppColors.black700 : AppColors.black800),
    );
    // 모르는 모드는 팀 이름처럼 경찰과 도둑으로 읽는다
    final (title, subtitle, howToWin) = switch (mode) {
      GameMode.copsAndRobbers || GameMode.unknown => (
        l10n.gameModeCopsAndRobbers,
        null,
        [l10n.modeCardCopsAndRobbersWin],
      ),
      GameMode.hideAndSeek => (
        l10n.gameModeHideAndSeek,
        null,
        [l10n.modeCardHideAndSeekWin],
      ),
      GameMode.zombie => (
        l10n.lobbyZombieWhoLabel,
        '${l10n.lobbyZombieTitle} · '
            '${l10n.lobbyZombieRandomCount(startChaserCount)}',
        [l10n.modeCardZombieDescription, l10n.modeCardZombieWin],
      ),
      GameMode.wanted => (
        l10n.wantedLobbyTitle,
        l10n.wantedLobbySubtitle,
        [l10n.wantedLobbyHowToWin],
      ),
    };

    return Container(
      width: double.infinity,
      color: isDark ? AppColors.black800 : AppColors.black100,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.horizontal24,
          // 시안의 닫기 버튼 자리만큼 그림 위를 비운다 (버튼은 두지 않는다)
          isWanted ? AppSpacing.vertical58 : AppSpacing.vertical12,
          AppSpacing.horizontal24,
          isWanted ? AppSpacing.vertical12 : AppSpacing.vertical8,
        ),
        child: Column(
          children: [
            _Scene(gameMode: mode),
            SizedBox(
              height: isWanted ? AppSpacing.vertical16 : AppSpacing.vertical12,
            ),
            Text(
              title,
              textAlign: TextAlign.center,
              style:
                  (isDark
                          ? AppTextStyles.robberHeading
                          : AppTextStyles.heading_20)
                      .copyWith(
                        height: 1.3,
                        color: isDark ? AppColors.white : AppColors.black,
                      ),
            ),
            if (subtitle != null) ...[
              SizedBox(
                height: isWanted ? AppSpacing.vertical4 : AppSpacing.vertical8,
              ),
              Text(subtitle, textAlign: TextAlign.center, style: bodyStyle),
            ],
            SizedBox(
              height: isWanted ? AppSpacing.vertical24 : AppSpacing.vertical12,
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.horizontal12,
                vertical: AppSpacing.vertical8,
              ),
              decoration: BoxDecoration(
                color: isDark ? AppColors.black900 : AppColors.white,
                borderRadius: AppRadius.xlarge,
              ),
              child: Column(
                children: [
                  Text(
                    l10n.lobbyHowToWinTitle,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.tag_12.copyWith(
                      color: isDark ? AppColors.black400 : AppColors.black600,
                    ),
                  ),
                  SizedBox(height: AppSpacing.vertical4),
                  for (final line in howToWin)
                    Text(line, textAlign: TextAlign.center, style: bodyStyle),
                ],
              ),
            ),
            if (onShowRules != null)
              TextButton(
                onPressed: onShowRules,
                style: TextButton.styleFrom(
                  foregroundColor: linkColor,
                  minimumSize: const Size(44, 44),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(
                      AppIcons.book,
                      width: 14.w,
                      height: 14.w,
                      colorFilter: ColorFilter.mode(linkColor, BlendMode.srcIn),
                    ),
                    SizedBox(width: AppSpacing.horizontal4),
                    Flexible(
                      child: Text(
                        l10n.lobbyRulesLink,
                        style: AppTextStyles.tag_12.copyWith(color: linkColor),
                      ),
                    ),
                    SizedBox(width: AppSpacing.horizontal4),
                    Transform.rotate(
                      angle: math.pi,
                      child: SvgPicture.asset(
                        AppIcons.previous,
                        width: 10.w,
                        height: 10.w,
                        colorFilter: ColorFilter.mode(
                          linkColor,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// 안내 맨 위 그림 자리 (폭 전체 × 141)
///
/// 움직이는 장면(벡터·영상)은 이 위젯 안만 바꾸면 네 모드에 들어간다.
class _Scene extends StatelessWidget {
  const _Scene({required this.gameMode});

  final GameMode gameMode;

  @override
  Widget build(BuildContext context) {
    final height = 141.w;
    return SizedBox(
      width: double.infinity,
      height: height,
      child: switch (gameMode) {
        GameMode.wanted => SvgPicture.asset(wantedLobbyAssetPath),
        GameMode.zombie => SvgPicture.asset(
          modeCharacterAssetPath(gameMode, isPolice: true),
        ),
        // 둘 다 오른쪽을 보는 그림이라 왼쪽 경찰이 오른쪽 도둑을 쫓는 모양이 된다
        GameMode.copsAndRobbers ||
        GameMode.hideAndSeek ||
        GameMode.unknown => Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (final team in ['police', 'robber'])
              SvgPicture.asset(
                startChaseCharacterAssetPath(team: team),
                width: height,
                height: height,
              ),
          ],
        ),
      },
    );
  }
}
