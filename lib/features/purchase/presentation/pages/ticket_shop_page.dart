import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/navigation/app_top_bar.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/purchase_outcome.dart';
import '../../domain/entities/ticket_pack.dart';
import '../providers/purchase_provider.dart';
import '../providers/purchase_session_provider.dart';
import '../widgets/purchase_result_dialog.dart';
import '../widgets/ticket_shop_view.dart';

/// 티켓 상점 (#786)
///
/// **주의**: 입구는 판매 스위치(`ticketShopEnabled`)로 연다. 서버가 구매를 확인하지
/// 못하는 동안 결제 창을 열면 돈만 나가고 티켓은 들어오지 않는다.
class TicketShopPage extends ConsumerStatefulWidget {
  const TicketShopPage({
    super.key,
    required this.isDarkMode,
    required this.onBack,
    required this.onBuy,
    required this.onContact,
  });

  /// 도둑 팀 방장이면 true
  final bool isDarkMode;
  final VoidCallback onBack;
  final ValueChanged<TicketPack> onBuy;

  /// 스토어에서 찾지 못한 결제를 문의하러 간다
  final VoidCallback onContact;

  @override
  ConsumerState<TicketShopPage> createState() => _TicketShopPageState();
}

class _TicketShopPageState extends ConsumerState<TicketShopPage> {
  /// 이 화면에서 산 뒤 아직 결과를 알리지 않았는지
  bool _isWaiting = false;

  /// 지금 떠 있는 결과 창
  PurchaseOutcome? _shown;

  void _buy(TicketPack pack) {
    _isWaiting = true;
    widget.onBuy(pack);
  }

  /// 앱으로 돌아올 때마다 미완료 거래가 다시 올라온다. 산 직후가 아니면
  /// 기다리던 결제가 결론 났을 때만 알린다. 승인 대기를 매번 알리면 성가시다.
  Future<void> _report(PurchaseOutcome outcome) async {
    final isSettled = switch (outcome) {
      PurchaseOutcome.granted ||
      PurchaseOutcome.paymentCanceled ||
      PurchaseOutcome.notFound => true,
      _ => false,
    };
    if (!_isWaiting && !isSettled) return;
    _isWaiting = false;
    if (outcome == PurchaseOutcome.canceled || outcome == _shown) return;

    // "확인 중"이 떠 있을 때 결론이 나면 바꿔 띄운다
    if (_shown != null) Navigator.of(context, rootNavigator: true).pop();
    _shown = outcome;
    await showPurchaseResultDialog(
      context,
      outcome: outcome,
      isDarkMode: widget.isDarkMode,
      onPlay: widget.onBack,
      onContact: widget.onContact,
    );
    if (_shown == outcome) _shown = null;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDarkMode = widget.isDarkMode;
    ref.listen(purchaseSessionProvider, (_, outcome) {
      if (outcome != null) _report(outcome);
    });

    Widget failed() => Center(
      child: EmptyState(
        message: l10n.ticketShopLoadFailed,
        iconWidth: 110,
        actionText: l10n.buttonRetry,
        onAction: () {
          ref.invalidate(ticketPacksProvider);
          ref.invalidate(ticketCountProvider);
        },
        isDarkMode: isDarkMode,
      ),
    );

    return Scaffold(
      backgroundColor: isDarkMode ? AppColors.black900 : AppColors.white,
      appBar: AppTopBar(
        title: l10n.ticketShopTitle,
        onBack: widget.onBack,
        isDarkMode: isDarkMode,
      ),
      body: ref
          .watch(ticketPacksProvider)
          .when(
            // 다시 시도를 눌렀을 때 실패 화면이 그대로면 눌린 줄 모른다
            skipLoadingOnRefresh: false,
            loading: () => Center(
              child: CircularProgressIndicator(
                color: isDarkMode ? AppColors.green : AppColors.blue,
              ),
            ),
            error: (_, _) => failed(),
            data: (packs) => packs.isEmpty
                ? Center(
                    child: EmptyState(
                      message: l10n.ticketShopPaused,
                      iconWidth: 110,
                      isDarkMode: isDarkMode,
                    ),
                  )
                : TicketShopView(
                    packs: packs,
                    balance: ref.watch(ticketCountProvider).value,
                    isDarkMode: isDarkMode,
                    onBuy: _buy,
                  ),
          ),
    );
  }
}
