import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../../core/widgets/dialogs/app_dialog.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/purchase_outcome.dart';
import '../providers/purchase_provider.dart';
import 'ticket_stage.dart';

/// 구매 결과를 알린다. 티켓을 받으면 [onPlay], 거래를 찾지 못하면
/// [onContact]로 이어지는 버튼이 있다
///
/// 돈이 나갔을 수 있는 결과를 "실패"라고 쓰지 않는다. 다시 결제하게 된다.
Future<void> showPurchaseResultDialog(
  BuildContext context, {
  required PurchaseOutcome outcome,
  required bool isDarkMode,
  required VoidCallback onPlay,
  required VoidCallback onContact,
}) {
  final l10n = AppLocalizations.of(context);
  final (title, message) = switch (outcome) {
    PurchaseOutcome.granted => (l10n.purchaseGrantedTitle, null),
    PurchaseOutcome.grantedToOwner => (
      l10n.purchaseOtherAccountTitle,
      l10n.purchaseOtherAccountMessage,
    ),
    PurchaseOutcome.refunded => (
      l10n.purchaseRefundedTitle,
      l10n.purchaseRefundedMessage,
    ),
    PurchaseOutcome.paymentCanceled => (
      l10n.purchaseCanceledTitle,
      l10n.purchaseCanceledMessage,
    ),
    PurchaseOutcome.notFound => (
      l10n.purchaseNotFoundTitle,
      l10n.purchaseNotFoundMessage,
    ),
    PurchaseOutcome.closed => (
      l10n.purchaseClosedTitle,
      l10n.purchaseClosedMessage,
    ),
    PurchaseOutcome.pending => (
      l10n.purchasePendingTitle,
      l10n.purchasePendingMessage,
    ),
    PurchaseOutcome.confirmationDelayed => (
      l10n.purchaseDelayedTitle,
      l10n.purchaseDelayedMessage,
    ),
    PurchaseOutcome.failed => (
      l10n.purchaseFailedTitle,
      l10n.purchaseFailedMessage,
    ),
    // 직접 닫은 사람에게 닫았다고 알리지 않는다
    PurchaseOutcome.canceled => (null, null),
  };
  if (title == null) return Future.value();

  final isGranted = outcome == PurchaseOutcome.granted;
  final (actionText, onAction) = switch (outcome) {
    PurchaseOutcome.granted => (l10n.purchaseGrantedPlay, onPlay),
    PurchaseOutcome.notFound => (l10n.purchaseNotFoundContact, onContact),
    _ => (null, null),
  };
  return AppDialog.show<void>(
    context: context,
    title: title,
    message: message,
    isDarkMode: isDarkMode,
    showAvatar: isGranted,
    avatarWidget: isGranted
        ? SvgPicture.asset(
            AppIcons.ticket,
            colorMapper: TicketColors(tone: 2, isDarkMode: isDarkMode),
          )
        : null,
    customContent: isGranted ? _Balance(isDarkMode: isDarkMode) : null,
    confirmText: actionText,
    cancelText: actionText == null ? null : l10n.buttonClose,
    onConfirm: onAction,
  );
}

/// 서버가 다시 알려 준 장수. 받기 전에는 자리만 비워 둔다
class _Balance extends ConsumerWidget {
  const _Balance({required this.isDarkMode});

  final bool isDarkMode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(ticketCountProvider);
    return Text(
      count.hasValue && !count.isLoading
          ? AppLocalizations.of(context).ticketShopBalance(count.requireValue)
          : '',
      textAlign: TextAlign.center,
      style: AppTextStyles.paragraph_14.copyWith(
        color: isDarkMode ? AppColors.black400 : AppColors.black600,
      ),
    );
  }
}
