import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/navigation/app_top_bar.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/ticket_pack.dart';
import '../providers/purchase_provider.dart';
import '../widgets/ticket_shop_view.dart';

/// 티켓 상점 (#786)
///
/// **주의**: 아직 라우트가 없다. 서버가 구매를 확인하지 못하는 동안 결제 창을
/// 열면 돈만 나가고 티켓은 들어오지 않는다. 구매 스트림 구독까지 붙인 뒤
/// [onBuy]를 연결하고 입구를 연다.
class TicketShopPage extends ConsumerWidget {
  const TicketShopPage({
    super.key,
    required this.isDarkMode,
    required this.onBack,
    required this.onBuy,
  });

  /// 도둑 팀 방장이면 true
  final bool isDarkMode;
  final VoidCallback onBack;
  final ValueChanged<TicketPack> onBuy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);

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
        onBack: onBack,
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
                ? failed()
                : TicketShopView(
                    packs: packs,
                    balance: ref.watch(ticketCountProvider).value,
                    isDarkMode: isDarkMode,
                    onBuy: onBuy,
                  ),
          ),
    );
  }
}
