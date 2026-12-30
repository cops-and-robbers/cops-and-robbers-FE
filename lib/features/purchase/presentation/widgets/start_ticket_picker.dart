import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/spacing_and_radius.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../../core/constants/ticket_type.dart';
import '../../../../l10n/app_localizations.dart';

/// 시작 확인창에서 방장이 쓸 티켓을 고르는 자리 (#818)
///
/// 고를 것이 있거나 맛보기를 못 쓰는 이유를 알릴 때만 목록이 된다. 맛보기뿐이면 몇 분 게임인지만 알리고,
/// 광고나 프리미엄 하나뿐이면 물을 것이 없어 비운다.
class StartTicketPicker extends StatelessWidget {
  const StartTicketPicker({
    required this.usable,
    required this.showsChoices,
    required this.selected,
    required this.missingAdTickets,
    required this.missingTrials,
    required this.trialMinutes,
    required this.onSelected,
    this.isDarkMode = false,
    super.key,
  });

  final List<TicketType> usable;

  /// 목록으로 보여 줄지. 이 창에서 한 번 보여 줬으면 계속 보여 준다
  final bool showsChoices;
  final TicketType? selected;

  /// 광고 티켓이 없는 참가자 수. 0보다 크면 광고 줄을 끄고 이유를 적는다
  final int missingAdTickets;

  /// 맛보기 티켓이 없는 참가자 수. 0보다 크면 맛보기 줄을 끄고 이유를 적는다
  final int missingTrials;

  /// 맛보기로 시작하면 하게 될 게임 시간(분)
  final int trialMinutes;
  final ValueChanged<TicketType> onSelected;
  final bool isDarkMode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (!showsChoices) {
      if (selected != TicketType.trial) return const SizedBox.shrink();
      return Padding(
        padding: EdgeInsets.only(top: AppSpacing.vertical16),
        child: Text(
          l10n.ticketTrialStart(trialMinutes),
          textAlign: TextAlign.center,
          style: AppTextStyles.paragraph_14.copyWith(color: _subColor),
        ),
      );
    }
    return Padding(
      padding: EdgeInsets.only(top: AppSpacing.vertical16),
      child: Column(
        children: [
          for (final type in TicketType.values)
            if (usable.contains(type) ||
                (type == TicketType.ad && missingAdTickets > 0) ||
                (type == TicketType.trial && missingTrials > 0))
              _buildRow(l10n, type),
        ],
      ),
    );
  }

  Color get _subColor => isDarkMode ? AppColors.black400 : AppColors.black600;

  Widget _buildRow(AppLocalizations l10n, TicketType type) {
    final enabled = usable.contains(type);
    final isSelected = type == selected;
    final (label, hint) = switch (type) {
      TicketType.ad => (
        l10n.ticketTypeAd,
        enabled
            ? l10n.ticketTypeAdHint
            : l10n.ticketStartBlocked(missingAdTickets),
      ),
      TicketType.premium => (
        l10n.ticketTypePremium,
        l10n.ticketTypePremiumHint,
      ),
      TicketType.trial => (
        l10n.ticketTypeTrial,
        enabled
            ? l10n.ticketTypeTrialHint(trialMinutes)
            : l10n.ticketTrialBlocked(missingTrials),
      ),
    };
    return MergeSemantics(
      child: Semantics(
        button: true,
        enabled: enabled,
        selected: isSelected,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: enabled ? () => onSelected(type) : null,
          child: Opacity(
            opacity: enabled ? 1 : 0.4,
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.vertical8),
              child: Row(
                children: [
                  // 꺼진 체크 아이콘은 흰 원이라 어두운 화면에서 고른 것처럼 보인다
                  if (isSelected)
                    SvgPicture.asset(AppIcons.checkCircleTrue, width: 20.w)
                  else
                    Container(
                      width: 20.w,
                      height: 20.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.black400),
                      ),
                    ),
                  SizedBox(width: AppSpacing.horizontal12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          label,
                          style: AppTextStyles.paragraph14Semibold.copyWith(
                            color: isDarkMode
                                ? AppColors.white
                                : AppColors.black,
                          ),
                        ),
                        Text(
                          hint,
                          style: AppTextStyles.paragraph_14.copyWith(
                            color: _subColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
