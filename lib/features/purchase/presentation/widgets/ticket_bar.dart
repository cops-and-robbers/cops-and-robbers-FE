import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/spacing_and_radius.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../core/widgets/snackbars/app_snackbar.dart';
import '../../../../l10n/app_localizations.dart';
import '../providers/ad_ticket_provider.dart';
import '../providers/purchase_provider.dart';

/// 대기방에서 내 광고 티켓을 보고 광고로 1장을 받는 자리 (#816)
///
/// 장수는 본인에게만 보인다. 다른 참가자는 카드의 "티켓 없음" 표시만 본다.
class TicketBar extends ConsumerWidget {
  const TicketBar({
    required this.gameId,
    required this.ready,
    required this.canShowAd,
    this.trialMinutes,
    this.isDarkMode = false,
    super.key,
  });

  final int gameId;

  /// 내가 다음 판을 시작할 수 있는지 (티켓이 있거나 이번 판을 통과)
  final bool ready;

  /// 광고를 불러온 뒤 띄우기 직전에 묻는다. 게임이 시작되는 중이면 false
  final bool Function() canShowAd;

  /// 모두 맛보기 티켓이 있어 바로 할 수 있는 게임 시간(분). 맛보기를 못 쓰면 null (#818)
  final int? trialMinutes;
  final bool isDarkMode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final phase = ref.watch(adTicketProvider(gameId));
    // 모르면 장수를 적지 않는다. 0장으로 적으면 모은 티켓이 사라진 것처럼 보인다
    final balance = ref.watch(ticketBalanceProvider).value;
    final isFull = balance != null && balance.adCount >= balance.adMax;

    final label = switch (phase) {
      AdTicketPhase.loadingAd => l10n.ticketAdLoading,
      AdTicketPhase.granting => l10n.ticketGranting,
      AdTicketPhase.idle when isFull => l10n.ticketFull(balance.adMax),
      AdTicketPhase.idle => l10n.ticketWatchAd,
    };
    final trialMinutes = this.trialMinutes;
    final status = [
      if (ready && balance != null) l10n.ticketMine(balance.adCount),
      // 방장이 맛보기를 고르면 참가자의 맛보기도 줄어드니 모두에게 미리 알린다
      if (trialMinutes != null)
        l10n.ticketTrialReady(trialMinutes)
      else if (!ready)
        l10n.ticketNeedOne,
    ];
    // 지금 바로 시작할 수 있으면 광고는 더 모으는 선택이다
    final isOptional = ready || trialMinutes != null;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final line in status) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(AppIcons.ticket, width: 18.w),
              SizedBox(width: AppSpacing.horizontal6),
              Flexible(
                child: Text(
                  line,
                  style: AppTextStyles.paragraph14Semibold.copyWith(
                    color: isDarkMode ? AppColors.white : AppColors.black,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.vertical8),
        ],
        AppButton(
          text: label,
          onPressed: phase == AdTicketPhase.idle && !isFull
              ? () => _watchAd(context, ref)
              : null,
          height: 48.h,
          backgroundColor: isOptional
              ? (isDarkMode ? AppColors.black800 : AppColors.blue100)
              : (isDarkMode ? AppColors.green : AppColors.blue),
          foregroundColor: isOptional
              ? (isDarkMode ? AppColors.white : AppColors.blue)
              : (isDarkMode ? AppColors.black : AppColors.white),
          disabledBackgroundColor: isDarkMode
              ? AppColors.black800
              : AppColors.black100,
          disabledForegroundColor: isDarkMode
              ? AppColors.black400
              : AppColors.black500,
          textStyle: AppTextStyles.label_16,
        ),
      ],
    );
  }

  Future<void> _watchAd(BuildContext context, WidgetRef ref) async {
    final route = ModalRoute.of(context);
    final outcome = await ref
        .read(adTicketProvider(gameId).notifier)
        .watchAd(
          // 설정 화면이나 강퇴 안내가 대기방을 덮고 있으면 그 위로 광고를 띄우지 않는다
          canShow: () => (route?.isCurrent ?? true) && canShowAd(),
        );
    if (!context.mounted) return;
    final l10n = AppLocalizations.of(context);
    final message = switch (outcome) {
      AdTicketOutcome.delayed => l10n.ticketDelayed,
      AdTicketOutcome.waived => l10n.ticketWaived,
      AdTicketOutcome.noAd => l10n.ticketNoAd,
      AdTicketOutcome.failed => l10n.ticketFailed,
      // 화면의 장수와 버튼이 바뀌는 것으로 충분하다
      AdTicketOutcome.granted ||
      AdTicketOutcome.dismissed ||
      AdTicketOutcome.full ||
      null => null,
    };
    if (message == null) return;
    AppSnackbar.show(context, message: message, isDarkMode: isDarkMode);
  }
}
