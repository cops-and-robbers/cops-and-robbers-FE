import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';

/// 감염되는 순간의 "지직거림". [progress]가 0~1 사이일 때만 [child] 전체를 가로로 밀고 밝기·색을 흔든다.
///
/// 진행도를 [_steps]칸으로 나눠 고정 표에서 값을 읽으므로 난수가 없고, 테스트와 캡처가 매번 같다.
/// 0과 1에서는 [child]를 그대로 그려 효과가 없을 때 비용도 없다.
/// 그 사이엔 [child]를 한 겹 감싸므로, 상태를 가진 [child]는 GlobalKey를 달아야 효과 도중 상태가 사라지지 않는다.
class InfectionGlitch extends StatelessWidget {
  const InfectionGlitch({
    super.key,
    required this.progress,
    required this.child,
  });

  /// 0 = 시작 전, 1 = 끝. `AnimationController`도 `ValueNotifier<double>`도 넘길 수 있다.
  final ValueListenable<double> progress;
  final Widget child;

  static const _steps = 12;

  /// 칸마다 (가로 밀림 = 폭 대비 비율, 밝기 배율, 덧칠 색, 덧칠 농도). 한가운데(6칸)가 가장 세다.
  static const List<({double dx, double light, Color? tint, double mix})>
  _table = [
    (dx: 0.02, light: 1.0, tint: null, mix: 0),
    (dx: -0.035, light: 1.1, tint: AppColors.white, mix: .2),
    (dx: 0.05, light: .9, tint: AppColors.zombie, mix: .3),
    (dx: -0.02, light: 1.0, tint: null, mix: 0),
    (dx: 0.065, light: .85, tint: AppColors.zombie, mix: .45),
    (dx: -0.055, light: 1.2, tint: AppColors.white, mix: .3),
    (dx: 0.07, light: .8, tint: AppColors.zombie, mix: .55),
    (dx: -0.04, light: 1.0, tint: AppColors.zombie, mix: .35),
    (dx: 0.045, light: 1.15, tint: AppColors.white, mix: .25),
    (dx: -0.025, light: .9, tint: AppColors.zombie, mix: .2),
    (dx: 0.015, light: 1.0, tint: null, mix: 0),
    (dx: -0.01, light: 1.0, tint: null, mix: 0),
  ];

  /// 밝기 배율 [light]를 곱하고 [tint]를 [mix]만큼 섞는 색 행렬
  static ColorFilter _filter(double light, Color? tint, double mix) {
    final keep = light * (1 - mix);
    double add(double channel) => tint == null ? 0 : channel * 255 * mix;
    return ColorFilter.matrix([
      keep, 0, 0, 0, add(tint?.r ?? 0), //
      0, keep, 0, 0, add(tint?.g ?? 0),
      0, 0, keep, 0, add(tint?.b ?? 0),
      0, 0, 0, 1, 0,
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<double>(
      valueListenable: progress,
      child: child,
      builder: (context, value, child) {
        if (value <= 0 || value >= 1) return child!;
        final step = _table[(value * _steps).floor().clamp(0, _steps - 1)];
        return LayoutBuilder(
          builder: (context, constraints) => Transform.translate(
            offset: Offset(step.dx * constraints.maxWidth, 0),
            child: ColorFiltered(
              colorFilter: _filter(step.light, step.tint, step.mix),
              child: child,
            ),
          ),
        );
      },
    );
  }
}
