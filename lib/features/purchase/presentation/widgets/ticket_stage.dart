import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/spacing_and_radius.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/ticket_pack.dart';
import 'ticket_motion.dart';
import 'ticket_saving_summary.dart';

/// 고른 팩의 티켓이 펼쳐지는 무대
///
/// 장수가 많을수록 티켓이 더 넓게 펼쳐지고 캐릭터가 더 크게 뛴다.
class TicketStage extends StatelessWidget {
  const TicketStage({
    super.key,
    required this.pack,
    required this.isShort,
    required this.saving,
    required this.isBest,
    required this.seconds,
    required this.isDarkMode,
  });

  /// 아직 고르지 않았으면 null
  final TicketPack? pack;

  /// 환불로 장수가 마이너스인지. 산 만큼 다 놀 수 없으니 판 수를 말하지 않는다
  final bool isShort;
  final TicketSaving? saving;
  final bool isBest;

  /// 마지막으로 팩을 고른 뒤 지난 시간(초)
  final double seconds;
  final bool isDarkMode;

  /// 펼쳐 그리는 최대 장수. 더 많으면 화면 밖으로 나간다
  static const _maxDrawn = 5;

  static const _character = 'assets/characters/home/default.svg';

  @override
  Widget build(BuildContext context) {
    // 작은 화면에서는 줄인다
    return LayoutBuilder(
      builder: (context, box) => FittedBox(
        fit: BoxFit.scaleDown,
        child: SizedBox(
          width: box.maxWidth,
          child: pack == null ? _ask(context) : _show(context, pack!),
        ),
      ),
    );
  }

  TextStyle get _titleStyle =>
      (isDarkMode ? AppTextStyles.robberHeading24 : AppTextStyles.heading_24)
          .copyWith(color: isDarkMode ? AppColors.white : AppColors.black);

  Widget _ask(BuildContext context) => Column(
    children: [
      SvgPicture.asset(_character, width: 280.w),
      SizedBox(height: AppSpacing.vertical16),
      Text(AppLocalizations.of(context).ticketShopAsk, style: _titleStyle),
    ],
  );

  Widget _show(BuildContext context, TicketPack pack) {
    final drawn = math.min(pack.count, _maxDrawn);
    // 마지막 티켓이 내려앉는 순간. 캐릭터와 금액은 여기서부터 움직인다
    final land = 0.09 * (drawn - 1) + 0.35;
    final saving = this.saving;
    // 펼친 폭이 화면을 채우는 크기. 장수가 적을수록 한 장이 크다
    final size = (drawn == 1 ? 210 : (drawn <= 3 ? 170 : 136)).r;

    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: size,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              for (var i = 0; i < drawn; i++)
                if (seconds > 0.09 * i) _ticket(i, drawn, size),
            ],
          ),
        ),
        TicketSquash(
          progress: (seconds - land) / (isBest ? 0.8 : 0.5),
          child: SvgPicture.asset(_character, width: isBest ? 220.w : 180.w),
        ),
        SizedBox(height: AppSpacing.vertical12),
        if (saving == null)
          Text(
            isShort
                ? AppLocalizations.of(context).ticketPackName(pack.count)
                : AppLocalizations.of(context).ticketShopGames(pack.count),
            style: _titleStyle,
          )
        else
          TicketSavingSummary(
            pack: pack,
            saving: saving,
            reveal: ticketPhase(seconds, land, land + 0.5),
            isDarkMode: isDarkMode,
          ),
        SizedBox(height: AppSpacing.vertical8),
      ],
    );
  }

  /// 위에서 떨어져 부채꼴로 펼쳐지는 티켓 한 장
  Widget _ticket(int index, int drawn, double size) {
    final start = 0.09 * index;
    final fall = ticketPhase(seconds, start, start + 0.35, Curves.easeOutBack);
    final spread = ticketPhase(seconds, start, start + 0.35);
    // 장수가 적으면 다섯 색 중 가운데부터 쓴다
    final tone = index + (_maxDrawn - drawn) ~/ 2;

    return Transform.translate(
      offset: Offset(0, -220.h * (1 - fall)),
      child: Transform.rotate(
        alignment: const Alignment(0, 2.2),
        angle: (index - (drawn - 1) / 2) * 0.36 * spread,
        child: SvgPicture.asset(
          AppIcons.ticket,
          width: size,
          colorMapper: TicketColors(tone: tone, isDarkMode: isDarkMode),
        ),
      ),
    );
  }
}

/// 티켓 색. 이웃한 티켓이 한 덩어리로 보이지 않게 노란색과 번갈아 쓴다
class TicketColors extends ColorMapper {
  const TicketColors({required this.tone, required this.isDarkMode});

  final int tone;
  final bool isDarkMode;

  static const _police = [
    AppColors.blueVer2Strong,
    AppColors.yellow,
    AppColors.blueVer2Basic,
    AppColors.yellow,
    AppColors.blueVer2Strong,
  ];
  static const _robber = [
    AppColors.deepGreen,
    AppColors.yellow,
    AppColors.green,
    AppColors.yellow,
    AppColors.deepGreen,
  ];

  // icon_ticket.svg 원본에서 몸통은 blueVer2Basic, 별과 점선은 흰색이다
  @override
  Color substitute(
    String? id,
    String elementName,
    String attributeName,
    Color color,
  ) => switch (color) {
    AppColors.blueVer2Basic => (isDarkMode ? _robber : _police)[tone],
    AppColors.white => isDarkMode ? AppColors.black : AppColors.white,
    _ => color,
  };

  // 색이 다른 티켓이 같은 그림 캐시를 나눠 쓰지 않게 한다
  @override
  bool operator ==(Object other) =>
      other is TicketColors &&
      other.tone == tone &&
      other.isDarkMode == isDarkMode;

  @override
  int get hashCode => Object.hash(tone, isDarkMode);
}
