import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_shadows.dart';
import '../../constants/spacing_and_radius.dart';
import '../../constants/text_styles.dart';
import '../../services/vibration_service.dart';

/// −, 값, + 한 줄. 값을 누르면 [onTapValue]로 고르는 창을 연다.
///
/// 버튼 모양은 어디서나 같다(그림자 있는 흰 버튼). 카드 안([inCard], 현상수배
/// 세부 설정)에서는 버튼을 키우고 값 자리를 고정한다.
class AppStepper extends StatelessWidget {
  const AppStepper({
    super.key,
    required this.value,
    required this.decreaseLabel,
    required this.increaseLabel,
    required this.onDecrease,
    required this.onIncrease,
    required this.onTapValue,
    this.widestValue,
    this.inCard = false,
    this.isDarkMode = false,
  });

  final String value;

  /// 화면 낭독기가 읽는 −, + 버튼 이름
  final String decreaseLabel;
  final String increaseLabel;

  /// null이면 한계에 닿은 상태 — 버튼이 흐려진다
  final VoidCallback? onDecrease;
  final VoidCallback? onIncrease;
  final VoidCallback onTapValue;

  /// 화면 배경 위(모집글 작성)에서 값이 바뀌어도 +가 밀리지 않게 자리를 잡아 두는 가장 긴 값.
  /// 카드 안에서는 폭이 고정이라 쓰지 않는다.
  final String? widestValue;

  final bool inCard;
  final bool isDarkMode;

  @override
  Widget build(BuildContext context) {
    final valueColor = isDarkMode ? AppColors.white : AppColors.black;
    // tabularFigures — 숫자 폭이 같아야 값이 바뀔 때 좌우로 흔들리지 않는다
    final valueStyle = AppTextStyles.label16Medium.copyWith(
      color: valueColor,
      fontFeatures: const [FontFeature.tabularFigures()],
    );

    final label = Text(value, style: valueStyle);
    final Widget content = inCard
        // 폭을 고정해 −/+ 버튼이 카드마다 같은 자리에 오게 한다
        ? SizedBox(
            width: 66.w,
            height: 44,
            child: Center(
              child: FittedBox(fit: BoxFit.scaleDown, child: label),
            ),
          )
        : Stack(
            alignment: Alignment.center,
            children: [
              // 접미사가 로케일마다 달라 px 대신 가장 긴 값으로 폭을 잰다
              Visibility(
                visible: false,
                maintainSize: true,
                maintainAnimation: true,
                maintainState: true,
                child: Text(widestValue ?? value, style: valueStyle),
              ),
              label,
            ],
          );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _button('-', decreaseLabel, onDecrease),
        if (!inCard) SizedBox(width: AppSpacing.horizontal12),
        InkWell(
          onTap: () {
            VibrationService.instance().buttonTap();
            onTapValue();
          },
          borderRadius: AppRadius.large,
          child: content,
        ),
        if (!inCard) SizedBox(width: AppSpacing.horizontal12),
        _button('+', increaseLabel, onIncrease),
      ],
    );
  }

  Widget _button(String glyph, String semanticLabel, VoidCallback? onTap) {
    final size = Size.square(inCard ? 44 : 36.w);
    final fill = isDarkMode ? AppColors.black800 : AppColors.white;
    final color = onTap == null
        ? (isDarkMode ? AppColors.black600 : AppColors.black300)
        : (isDarkMode ? AppColors.white : AppColors.black);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: AppRadius.large,
        boxShadow: AppShadows.ver2,
      ),
      child: IconButton(
        onPressed: onTap == null
            ? null
            : () {
                VibrationService.instance().buttonTap();
                onTap();
              },
        icon: Text(
          glyph,
          semanticsLabel: semanticLabel,
          style:
              (inCard
                      ? AppTextStyles.subHeading_18
                      : AppTextStyles.label16Medium)
                  .copyWith(color: color),
        ),
        style: IconButton.styleFrom(
          fixedSize: size,
          minimumSize: size,
          padding: EdgeInsets.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(borderRadius: AppRadius.large),
          backgroundColor: fill,
          disabledBackgroundColor: fill,
        ),
      ),
    );
  }
}
