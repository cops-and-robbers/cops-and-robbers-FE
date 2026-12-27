import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/spacing_and_radius.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../core/widgets/mvp_confetti.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/ticket_pack.dart';
import 'ticket_pack_row.dart';
import 'ticket_price_format.dart';
import 'ticket_stage.dart';

/// 티켓 팩을 고르는 화면 본문
///
/// 팩을 미리 골라 두지 않는다. 산다는 결정은 방장이 직접 한다.
class TicketShopView extends StatefulWidget {
  const TicketShopView({
    super.key,
    required this.packs,
    required this.balance,
    required this.isDarkMode,
    required this.onBuy,
  });

  /// 적은 장수부터 정렬된 팩. 비어 있으면 안 된다
  final List<TicketPack> packs;

  /// 남은 장수. 아직 모르거나 조회에 실패했으면 null이고 표시하지 않는다
  final int? balance;
  final bool isDarkMode;
  final ValueChanged<TicketPack> onBuy;

  @override
  State<TicketShopView> createState() => _TicketShopViewState();
}

class _TicketShopViewState extends State<TicketShopView>
    with SingleTickerProviderStateMixin {
  static const _seconds = 2;

  late final AnimationController _time = AnimationController(
    vsync: this,
    duration: const Duration(seconds: _seconds),
  );
  String? _selectedId;

  @override
  void dispose() {
    _time.dispose();
    super.dispose();
  }

  void _select(TicketPack pack) {
    if (_selectedId == pack.product.id) return;
    setState(() => _selectedId = pack.product.id);
    if (MediaQuery.disableAnimationsOf(context)) {
      _time.value = 1;
    } else {
      _time.forward(from: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final packs = widget.packs;
    final selected = packs
        .where((p) => p.product.id == _selectedId)
        .firstOrNull;
    final single = packs.where((p) => p.count == 1).firstOrNull;
    final best = packs.last;
    final isBestSelected = selected == best && best.count > 1;

    TicketSaving? savingOf(TicketPack pack) =>
        single == null ? null : pack.savingOver(single);

    return Stack(
      children: [
        if (isBestSelected && !MediaQuery.disableAnimationsOf(context))
          const Positioned.fill(child: MvpConfetti()),
        SafeArea(
          top: false,
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.horizontal20,
              AppSpacing.vertical8,
              AppSpacing.horizontal20,
              AppSpacing.vertical20,
            ),
            child: AnimatedBuilder(
              animation: _time,
              builder: (context, _) {
                final seconds = _time.value * _seconds;
                return Column(
                  children: [
                    if (widget.balance case final balance?) _balance(balance),
                    Expanded(
                      child: TicketStage(
                        pack: selected,
                        isShort: (widget.balance ?? 0) < 0,
                        saving: selected == null ? null : savingOf(selected),
                        isBest: isBestSelected,
                        seconds: seconds,
                        isDarkMode: widget.isDarkMode,
                      ),
                    ),
                    SizedBox(height: AppSpacing.vertical16),
                    for (final pack in packs)
                      _row(
                        pack,
                        selected: selected,
                        isBest: pack == best && best.count > 1,
                        saving: savingOf(pack),
                        seconds: seconds,
                      ),
                    // 색을 채운 줄과 버튼이 한 덩어리로 보이지 않게 띄운다
                    SizedBox(height: AppSpacing.vertical20),
                    _buyButton(selected),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _balance(int balance) => Container(
    padding: EdgeInsets.symmetric(
      horizontal: AppSpacing.horizontal14,
      vertical: AppSpacing.vertical8,
    ),
    decoration: BoxDecoration(
      color: widget.isDarkMode ? AppColors.black800 : AppColors.blue100,
      borderRadius: AppRadius.pill,
    ),
    child: Text(
      balance < 0
          ? AppLocalizations.of(context).ticketShopShort(-balance)
          : AppLocalizations.of(context).ticketShopBalance(balance),
      style: AppTextStyles.paragraph14Semibold.copyWith(
        color: widget.isDarkMode ? AppColors.white : AppColors.black,
      ),
    ),
  );

  Widget _row(
    TicketPack pack, {
    required TicketPack? selected,
    required bool isBest,
    required TicketSaving? saving,
    required double seconds,
  }) {
    final l10n = AppLocalizations.of(context);
    // 더 작은 팩을 고르면 가장 큰 팩에 "조금만 더 내면"을 보여 준다
    final stepUp = isBest ? selected?.stepUpTo(pack) : null;
    return TicketPackRow(
      key: ValueKey(pack.product.id),
      pack: pack,
      isDarkMode: widget.isDarkMode,
      isSelected: pack == selected,
      isBest: isBest,
      seconds: seconds,
      isBadgeStepUp: stepUp != null,
      badge: stepUp != null
          ? l10n.ticketPackStepUp(
              formatTicketPrice(context, pack.product, stepUp.price),
              stepUp.count,
            )
          : saving == null
          ? null
          : l10n.ticketPackSavePercent(saving.percent),
      onTap: () => _select(pack),
    );
  }

  Widget _buyButton(TicketPack? selected) {
    final l10n = AppLocalizations.of(context);
    final dark = widget.isDarkMode;
    return AppButton(
      width: double.infinity,
      text: selected == null
          ? l10n.ticketShopPickPack
          : l10n.ticketShopBuy(selected.count),
      onPressed: selected == null ? null : () => widget.onBuy(selected),
      backgroundColor: dark ? AppColors.green : AppColors.blue,
      foregroundColor: dark ? AppColors.black : AppColors.white,
      disabledBackgroundColor: dark ? AppColors.black800 : null,
      // 기본 비활성 글자색은 흰색이라 안내 문구가 읽히지 않는다
      disabledForegroundColor: dark ? AppColors.black400 : AppColors.black500,
    );
  }
}
