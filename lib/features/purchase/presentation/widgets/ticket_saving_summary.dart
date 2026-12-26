import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/spacing_and_radius.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/ticket_pack.dart';
import 'ticket_price_format.dart';

/// 아낀 돈을 크게, 그 아래에 낱장으로 살 때의 값을 줄 그어 보여 준다
class TicketSavingSummary extends StatelessWidget {
  const TicketSavingSummary({
    super.key,
    required this.pack,
    required this.saving,
    required this.reveal,
    required this.isDarkMode,
  });

  final TicketPack pack;
  final TicketSaving saving;

  /// 금액이 올라간 정도 (0~1). 0이면 "₩0 절약"으로 읽히지 않게 숨긴다
  final double reveal;
  final bool isDarkMode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final sub = AppTextStyles.label_16.copyWith(
      color: isDarkMode ? AppColors.black400 : AppColors.black600,
    );
    String money(double amount) =>
        formatTicketPrice(context, pack.product, amount);

    return Opacity(
      opacity: reveal,
      child: Column(
        children: [
          Text(
            l10n.ticketShopSaved(money(saving.amount * reveal)),
            style: AppTextStyles.semibold_44.copyWith(
              color: isDarkMode ? AppColors.white : AppColors.black,
            ),
          ),
          SizedBox(height: AppSpacing.vertical4),
          // 줄 그은 값만 두면 예전 가격으로 오해할 수 있어 무엇인지 함께 적는다
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(l10n.ticketShopSingles(pack.count), style: sub),
              SizedBox(width: AppSpacing.horizontal8),
              Text(
                money(saving.singlesTotal),
                style: sub.copyWith(
                  decoration: TextDecoration.lineThrough,
                  decorationColor: sub.color,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
