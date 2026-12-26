import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/spacing_and_radius.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/ticket_pack.dart';
import 'ticket_motion.dart';
import 'ticket_price_format.dart';

/// 티켓 팩 한 줄: 이름, 한 장 값, 이득 표시, 가격
class TicketPackRow extends StatelessWidget {
  const TicketPackRow({
    super.key,
    required this.pack,
    required this.isDarkMode,
    required this.isSelected,
    required this.seconds,
    required this.onTap,
    this.badge,
    this.isBadgeStepUp = false,
    this.isBest = false,
  });

  final TicketPack pack;
  final bool isDarkMode;
  final bool isSelected;

  /// 마지막으로 팩을 고른 뒤 지난 시간(초)
  final double seconds;
  final VoidCallback onTap;

  /// 절약률이나 "+₩500에 2장 더". 없으면 그리지 않는다
  final String? badge;

  /// [badge]가 다른 팩을 고른 순간 바뀐 문구인지. 바뀔 때만 튀어 오른다
  final bool isBadgeStepUp;

  /// 가장 많이 담긴 팩. 이득 표시를 노란색으로 띄운다
  final bool isBest;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = isDarkMode ? AppColors.green : AppColors.blue;
    final surface = isDarkMode ? AppColors.black800 : AppColors.white;
    // 고른 줄은 색을 채운다. 초록 위에서는 흰 글자가 읽히지 않아 검정을 쓴다
    final ink = isSelected != isDarkMode ? AppColors.white : AppColors.black;
    final sub = isSelected
        ? ink
        : (isDarkMode ? AppColors.black400 : AppColors.black600);
    final text = badge;
    return Semantics(
      button: true,
      selected: isSelected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Transform.scale(
          scale: ticketPulse(isSelected ? seconds / 0.22 : 0, -0.03),
          child: Container(
            margin: EdgeInsets.only(bottom: AppSpacing.vertical8),
            // 낱장 줄은 글이 한 줄뿐이라 높이를 맞춘다
            constraints: BoxConstraints(minHeight: 62.h),
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.horizontal16,
              vertical: AppSpacing.vertical12,
            ),
            decoration: BoxDecoration(
              color: isSelected ? accent : surface,
              borderRadius: AppRadius.xlarge,
              border: Border.all(
                color: isSelected
                    ? accent
                    : (isDarkMode ? AppColors.black800 : AppColors.black100),
                width: 2,
              ),
            ),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.ticketPackName(pack.count),
                      style:
                          (isDarkMode
                                  ? AppTextStyles.robberLabel
                                  : AppTextStyles.label_16)
                              .copyWith(color: ink),
                    ),
                    // 낱장은 오른쪽 가격이 곧 한 장 값이다
                    if (pack.count > 1) ...[
                      SizedBox(height: AppSpacing.vertical4),
                      Text(
                        l10n.ticketPackUnitPrice(
                          formatTicketPrice(
                            context,
                            pack.product,
                            pack.unitPrice,
                          ),
                        ),
                        style: AppTextStyles.paragraph14Semibold.copyWith(
                          color: sub,
                        ),
                      ),
                    ],
                  ],
                ),
                SizedBox(width: AppSpacing.horizontal12),
                Expanded(
                  child: text == null
                      ? const SizedBox.shrink()
                      : FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Transform.scale(
                            scale: ticketPulse(
                              isBadgeStepUp ? (seconds - 0.7) / 0.3 : 0,
                              0.08,
                            ),
                            child: _badge(text),
                          ),
                        ),
                ),
                SizedBox(width: AppSpacing.horizontal8),
                Text(
                  pack.product.price,
                  style: AppTextStyles.subHeading_18.copyWith(color: ink),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _badge(String text) => Container(
    padding: EdgeInsets.symmetric(
      horizontal: AppSpacing.horizontal8,
      vertical: AppSpacing.vertical4,
    ),
    decoration: BoxDecoration(
      color: isBest
          ? AppColors.yellow
          : isDarkMode
          ? (isSelected ? AppColors.black : AppColors.black700)
          : (isSelected ? AppColors.white : AppColors.black100),
      borderRadius: AppRadius.pill,
    ),
    child: Text(
      text,
      style: AppTextStyles.tag12Semibold.copyWith(
        color: isBest || !isDarkMode ? AppColors.black : AppColors.white,
      ),
    ),
  );
}
