import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/spacing_and_radius.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../../core/widgets/cards/info_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/wanted_settings.dart';

/// 현상금 규칙 안내 카드 — 고를 것이 없는 고정 규칙이다
class WantedBountyCard extends StatelessWidget {
  const WantedBountyCard({super.key, this.isDarkMode = false});

  final bool isDarkMode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final titleColor = isDarkMode ? AppColors.white : AppColors.black;
    return InfoCard(
      backgroundColor: isDarkMode ? AppColors.black900 : null,
      borderColor: isDarkMode ? AppColors.black800 : null,
      padding: EdgeInsets.symmetric(
        vertical: AppSpacing.vertical20,
        horizontal: AppSpacing.horizontal24,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.wantedResultBounty,
                  style: AppTextStyles.label_16.copyWith(color: titleColor),
                ),
                SizedBox(height: AppSpacing.vertical8),
                Text(
                  l10n.wantedBountyDesc,
                  style: AppTextStyles.tag_12.copyWith(
                    color: isDarkMode ? AppColors.black400 : AppColors.black600,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: AppSpacing.horizontal12),
          Text(
            l10n.wantedBountyValue,
            style: AppTextStyles.paragraph14Semibold.copyWith(
              color: titleColor,
            ),
          ),
        ],
      ),
    );
  }
}

/// 판이 몇 번이고 얼마나 걸리는지 알리는 상자
class WantedEstimateCard extends StatelessWidget {
  const WantedEstimateCard({
    super.key,
    required this.settings,
    this.isDarkMode = false,
  });

  final WantedSettings settings;
  final bool isDarkMode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return InfoCard(
      backgroundColor: isDarkMode ? AppColors.black800 : AppColors.blueVer2_50,
      showBorder: false,
      padding: EdgeInsets.symmetric(
        vertical: AppSpacing.vertical16,
        horizontal: AppSpacing.horizontal24,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.wantedEstimateTitle(settings.rounds),
                  style: AppTextStyles.paragraph14Semibold.copyWith(
                    color: isDarkMode ? AppColors.white : AppColors.black,
                  ),
                ),
                SizedBox(height: AppSpacing.vertical8),
                Text(
                  l10n.wantedEstimateHint,
                  style: AppTextStyles.tag_12.copyWith(
                    color: isDarkMode ? AppColors.black400 : AppColors.black600,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: AppSpacing.horizontal12),
          Text(
            l10n.wantedTakesAboutMinutes(settings.estimatedMinutes),
            style: AppTextStyles.paragraph14Semibold.copyWith(
              color: isDarkMode ? AppColors.green : AppColors.blue,
            ),
          ),
        ],
      ),
    );
  }
}
