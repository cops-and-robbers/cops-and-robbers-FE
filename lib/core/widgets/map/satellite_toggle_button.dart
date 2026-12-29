import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_icons.dart';
import '../buttons/svg_icon_button.dart';

/// 위성 지도로 보는 중인지. 모든 지도가 함께 쓴다 — 구역을 잡을 때 켰으면 감옥 화면과 게임에서도
/// 이어진다. 저장하지 않아 앱을 새로 켜면 일반 지도로 시작한다 (#813)
final satelliteMap = ValueNotifier<bool>(false);

/// 일반 지도와 위성 지도를 바꾸는 버튼. 지도 위에 얹어 쓴다
class SatelliteToggleButton extends StatelessWidget {
  const SatelliteToggleButton({
    super.key,
    this.activeColor = AppColors.blue,
    this.containerSize = 40,
    this.iconSize = 24,
    this.borderRadius = 12,
    this.isDarkMode = false,
  });

  /// 위성이 켜졌을 때 아이콘 색
  final Color activeColor;
  final double containerSize;
  final double iconSize;
  final double borderRadius;
  final bool isDarkMode;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: satelliteMap,
      builder: (context, on, _) => Semantics(
        container: true,
        button: true,
        toggled: on,
        label: AppLocalizations.of(context).gameMenuSatellite,
        child: SvgIconButton(
          assetPath: AppIcons.satellite,
          onPressed: () => satelliteMap.value = !on,
          containerSize: containerSize,
          iconSize: iconSize,
          borderRadius: borderRadius,
          iconColor: on ? activeColor : AppColors.black400,
          backgroundColor: isDarkMode ? AppColors.black : null,
          isDarkMode: isDarkMode,
        ),
      ),
    );
  }
}
