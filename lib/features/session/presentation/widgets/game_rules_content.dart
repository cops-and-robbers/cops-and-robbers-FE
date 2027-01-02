import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/game_mode.dart';
import '../../../../core/constants/spacing_and_radius.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../../core/i18n/role_names.dart';
import '../../../../core/widgets/dialogs/app_dialog.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/wanted_settings.dart';
import '../pages/wanted_rules_page.dart';

/// 게임 규칙 다이얼로그 내용 위젯
///
/// AppDialog.show의 customContent로 사용됩니다.
/// [showAsDialog]를 통해 다크모드 포함 다이얼로그를 한 줄로 호출할 수 있습니다.
class GameRulesContent extends StatelessWidget {
  const GameRulesContent({
    this.locationRevealIntervalMinutes,
    this.isDarkMode = false,
    required this.gameMode,
    super.key,
  });

  /// 위치 공개 주기 (분). null이면 기본값 5 사용.
  final int? locationRevealIntervalMinutes;

  /// 다크 모드 여부
  final bool isDarkMode;
  final GameMode gameMode;

  /// 게임 규칙 다이얼로그를 다크모드 포함하여 표시
  ///
  /// 현상수배는 규칙이 길고 달라 [WantedRulesPage]를 연다. 뒤의 값들은 그 방 설정.
  static void showAsDialog(
    BuildContext context, {
    bool isDarkMode = false,
    int? locationRevealIntervalMinutes,
    required GameMode gameMode,
    WantedSettings? wanted,
    int? maxParticipants,
    bool radioEnabled = false,
    bool shrinkEnabled = false,
  }) {
    if (gameMode == GameMode.wanted) {
      Navigator.of(context, rootNavigator: true).push(
        MaterialPageRoute<void>(
          builder: (_) => WantedRulesPage(
            settings: wanted,
            maxParticipants: maxParticipants,
            radioEnabled: radioEnabled,
            shrinkEnabled: shrinkEnabled,
            isDarkMode: isDarkMode,
          ),
        ),
      );
      return;
    }
    final l10n = AppLocalizations.of(context);
    AppDialog.show(
      context: context,
      isDarkMode: isDarkMode,
      backgroundColor: isDarkMode ? AppColors.black : null,
      title: l10n.titleGameRules,
      customContent: GameRulesContent(
        locationRevealIntervalMinutes: locationRevealIntervalMinutes,
        isDarkMode: isDarkMode,
        gameMode: gameMode,
      ),
      confirmText: l10n.buttonConfirm,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildRule(number: '1.', content: _rule1(l10n)),
        SizedBox(height: AppSpacing.vertical12),
        _buildRule(number: '2.', content: _rule2(l10n)),
        SizedBox(height: AppSpacing.vertical12),
        _buildRule(number: '3.', content: _rule3(l10n)),
        SizedBox(height: AppSpacing.vertical12),
        _buildRule(number: '4.', content: _rule4(l10n)),
      ],
    );
  }

  Widget _buildRule({required String number, required InlineSpan content}) {
    final textColor = isDarkMode ? AppColors.black400 : AppColors.black600;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          number,
          style: AppTextStyles.paragraph_14.copyWith(color: textColor),
        ),
        SizedBox(width: AppSpacing.horizontal4),
        Expanded(
          child: Text.rich(
            TextSpan(children: [content]),
            style: AppTextStyles.paragraph_14.copyWith(color: textColor),
          ),
        ),
      ],
    );
  }

  InlineSpan _rule1(AppLocalizations l10n) {
    return TextSpan(
      children: [
        TextSpan(
          text: byMode(
            gameMode,
            classic: l10n.gameRulesCopGoalPrefix,
            tag: l10n.gameRulesCopGoalPrefixTag,
            zombie: l10n.gameRulesCopGoalPrefixZombie,
          ),
        ),
        _highlight(
          byMode(
            gameMode,
            classic: l10n.gameRulesCopGoalSuffix,
            tag: l10n.gameRulesCopGoalSuffixTag,
            zombie: l10n.gameRulesCopGoalSuffixZombie,
          ),
        ),
        TextSpan(
          text: byMode(
            gameMode,
            classic: l10n.gameRulesRobberGoalPrefix,
            tag: l10n.gameRulesRobberGoalPrefixTag,
            zombie: l10n.gameRulesRobberGoalPrefixZombie,
          ),
        ),
        _highlight(l10n.gameRulesRobberGoalCondition),
        TextSpan(text: l10n.gameRulesWinSuffix),
      ],
    );
  }

  InlineSpan _rule2(AppLocalizations l10n) {
    final minutes = locationRevealIntervalMinutes ?? 5;
    return TextSpan(
      children: [
        TextSpan(
          text: byMode(
            gameMode,
            classic: l10n.gameRulesLocationShareLine1,
            tag: l10n.gameRulesLocationShareLine1Tag,
            zombie: l10n.gameRulesLocationShareLine1Zombie,
          ),
        ),
        _highlight(
          byMode(
            gameMode,
            classic: l10n.gameRulesLocationShareLine2(minutes),
            tag: l10n.gameRulesLocationShareLine2Tag(minutes),
            zombie: l10n.gameRulesLocationShareLine2Zombie(minutes),
          ),
        ),
        TextSpan(
          text: byMode(
            gameMode,
            classic: l10n.gameRulesLocationShareLine3,
            tag: l10n.gameRulesLocationShareLine3Tag,
            zombie: l10n.gameRulesLocationShareLine3Zombie,
          ),
        ),
      ],
    );
  }

  InlineSpan _rule3(AppLocalizations l10n) {
    return TextSpan(
      children: [
        _highlight(l10n.gameRulesZoneRuleLine1),
        TextSpan(text: l10n.gameRulesZoneRuleLine2),
      ],
    );
  }

  /// 대기실에서만 쓰인다 — 게임 화면 ⓘ는 시작 장면으로 다시 보여 준다.
  InlineSpan _rule4(AppLocalizations l10n) {
    return TextSpan(
      children: [
        TextSpan(text: l10n.gameRulesPingPrefix),
        _highlight(l10n.gameRulesPingHighlight),
        TextSpan(text: l10n.gameRulesPingSuffix),
      ],
    );
  }

  InlineSpan _highlight(String text) {
    final highlightColor = isDarkMode
        ? AppColors.green800.withValues(alpha: 0.3)
        : AppColors.blue800.withValues(alpha: 0.3);
    final textStyle = AppTextStyles.paragraph14Semibold.copyWith(
      color: isDarkMode ? AppColors.black100 : AppColors.black800,
      height: 1.4,
    );

    return WidgetSpan(
      alignment: PlaceholderAlignment.baseline,
      baseline: TextBaseline.alphabetic,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // 하이라이트 배경 (3px 아래로)
          Positioned(
            left: 0,
            right: 0,
            top: 7.h,
            bottom: 0,
            child: DecoratedBox(
              decoration: BoxDecoration(color: highlightColor),
            ),
          ),
          // 텍스트 (위치 고정)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.w),
            child: Text(text, style: textStyle),
          ),
        ],
      ),
    );
  }
}
