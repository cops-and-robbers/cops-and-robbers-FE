import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/spacing_and_radius.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../../core/services/vibration_service.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../router/route_paths.dart';
import '../providers/purchase_provider.dart';

/// 홈 상단의 남은 티켓 표시. 누르면 상점으로 간다
class HomeTicketButton extends ConsumerWidget {
  const HomeTicketButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    // 모르면 숫자 없이 둔다. 0장으로 적으면 산 티켓이 사라진 것처럼 보인다
    final count = ref.watch(ticketCountProvider).value;

    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () async {
          VibrationService.instance().buttonTap();
          await context.push(RoutePaths.ticketShop);
          if (!context.mounted) return;
          ref.invalidate(ticketCountProvider);
        },
        // 보이는 모양은 작아도 누르는 영역은 옆 공지 버튼과 같은 42로 둔다
        child: SizedBox(
          height: 42.w,
          child: Center(
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.horizontal12,
                vertical: AppSpacing.vertical6,
              ),
              decoration: BoxDecoration(
                color: AppColors.blue100,
                borderRadius: AppRadius.pill,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(AppIcons.ticket, width: 18.w),
                  SizedBox(width: AppSpacing.horizontal6),
                  Text(
                    count == null
                        ? l10n.ticketShopTitle
                        : l10n.ticketPackName(count),
                    style: AppTextStyles.paragraph14Semibold.copyWith(
                      color: AppColors.black,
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
