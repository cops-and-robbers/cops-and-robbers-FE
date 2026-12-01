import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/text_styles.dart';

/// 좀비로 뽑힌 사람의 감염 경보. [progress]가 0에서 1로 가는 [duration] 동안
/// 사이렌과 경고 띠가 [survivor] 위에 울리고, [zombie]가 굵은 잡음 알갱이로 스며들어 화면을 차지한 뒤
/// 경고 띠가 들어온 방향 그대로 좌우로 빠진다.
///
/// 시간표(ms): 0 경보 시작 · 350/550 경고 띠 들어옴 · 800~1800 좀비 화면이 스며듦 · 1800~2300 띠가 빠지고 사이렌이 꺼짐.
/// 0에서는 [zombie]를 그리지 않고(상태와 애니메이션은 살아 있다), 1에서는 [zombie]만 남는다.
/// [zombie]는 어느 진행도에서나 같은 자리에 있어 State가 새로 만들어지지 않는다.
/// 알갱이·잡음은 진행도만으로 정해져 난수가 없고, 테스트와 캡처가 매번 같다.
class InfectionAlarm extends StatelessWidget {
  const InfectionAlarm({
    super.key,
    required this.progress,
    required this.survivor,
    required this.zombie,
    required this.tapeTop,
    required this.tapeBottom,
  });

  /// 0 = 시작 전, 1 = 끝. `AnimationController`도 `ValueNotifier<double>`도 넘길 수 있다.
  final ValueListenable<double> progress;
  final Widget survivor;
  final Widget zombie;

  /// 위·아래 경고 띠에 반복되는 문구
  final String tapeTop;
  final String tapeBottom;

  static const duration = Duration(milliseconds: 2300);

  static const _seepStart = 800.0;
  static const _seepEnd = 1800.0;
  static const _leaveStart = 1800.0;

  /// 알갱이 한 칸 크기(393 폭 기준)
  static const _grain = 8.0;

  static double _ms(double progress) => progress * duration.inMilliseconds;

  /// 좀비 화면이 스며든 정도 0~1. 처음엔 드문드문, 끝으로 갈수록 빠르게 늘어난다
  static double _seep(double progress) => math
      .pow(
        ((_ms(progress) - _seepStart) / (_seepEnd - _seepStart)).clamp(
          0.0,
          1.0,
        ),
        1.3,
      )
      .toDouble();

  /// 칸마다 고정된 0~1 값. 이 값이 스며든 정도보다 작은 칸부터 좀비 화면이 된다
  static double _grainValue(int column, int row) {
    var h = column * 374761393 + row * 668265263;
    h = (h ^ (h >> 13)) * 1274126177;
    h ^= h >> 16;
    return (h & 0xFFFF) / 0x10000;
  }

  /// [progress] 시점에 좀비 화면이 보이는 영역
  // ponytail: 칸마다 사각형 하나라 경로가 최대 수천 개 사각형이다. 저사양 폰에서 끊기면 셰이더 마스크로 바꾼다
  static Path reach(Size size, double progress) {
    final seep = _seep(progress);
    final path = Path();
    if (seep <= 0) return path;
    if (seep >= 1) return path..addRect(Offset.zero & size);
    final cell = _grain * size.width / 393;
    final columns = (size.width / cell).ceil();
    final rows = (size.height / cell).ceil();
    // 절반을 넘으면 화면 전체에서 아직 안 섞인 칸을 뚫는 쪽이 사각형이 적다
    final invert = seep > .5;
    if (invert) {
      path
        ..fillType = PathFillType.evenOdd
        ..addRect(Offset.zero & size);
    }
    for (var c = 0; c < columns; c++) {
      for (var r = 0; r < rows; r++) {
        if ((_grainValue(c, r) < seep) != invert) {
          path.addRect(Rect.fromLTWH(c * cell, r * cell, cell, cell));
        }
      }
    }
    return path;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<double>(
      valueListenable: progress,
      child: zombie,
      builder: (context, value, zombie) {
        final ms = _ms(value);
        // 다 스며들면 화면이 한 번 덜컹하고 멈춘다
        final settle = ((ms - _leaveStart) / 300).clamp(0.0, 1.0);
        final jolt = ms >= _leaveStart && settle < 1
            ? math.sin(ms / 10) * 5 * (1 - settle)
            : 0.0;
        // 배너는 화면 전체를 덮는다. LayoutBuilder 안에 GlobalKey가 달린 띠를 두면 화면을 닫을 때
        // 이미 떼어 낸 띠를 다시 붙이려다 단언이 난다
        final size = MediaQuery.sizeOf(context);
        final unit = size.width / 393;
        return Stack(
          fit: StackFit.expand,
          children: [
            // 덜컹이 화면을 옆으로 밀면 가장자리로 아래층(지도·장면)이 비친다 — 그동안만 좀비 화면 색으로 받친다.
            // 늘 깔면 배너가 들어오는 동안 비치던 아래층까지 가려진다
            ColoredBox(
              color: jolt != 0 ? AppColors.pureBlack : AppColors.transparent,
            ),
            Transform.translate(
              offset: Offset(jolt * unit, 0),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (value < 1)
                    ColorFiltered(
                      colorFilter: _saturation(
                        1 - .7 * (ms / 400).clamp(0.0, 1.0),
                      ),
                      child: survivor,
                    )
                  else
                    const SizedBox.shrink(),
                  Offstage(
                    offstage: _seep(value) <= 0,
                    child: ClipPath(
                      clipper: _ReachClipper(value),
                      child: zombie,
                    ),
                  ),
                ],
              ),
            ),
            InfectionAlarmOverlay(
              progress: progress,
              tapeTop: tapeTop,
              tapeBottom: tapeBottom,
            ),
          ],
        );
      },
    );
  }

  /// 채도를 [s]배로 맞추는 색 행렬(0 = 흑백, 1 = 그대로)
  static ColorFilter _saturation(double s) {
    const r = .2126, g = .7152, b = .0722;
    final i = 1 - s;
    return ColorFilter.matrix([
      i * r + s, i * g, i * b, 0, 0, //
      i * r, i * g + s, i * b, 0, 0,
      i * r, i * g, i * b + s, 0, 0,
      0, 0, 0, 1, 0,
    ]);
  }
}

/// 감염 경보의 겉옷: 사이렌과 경고 띠. [InfectionAlarm]이 위에 얹어 쓰고, 게임 도중 감염되는 순간에는
/// 게임 화면 위에 이것만 얹는다(화면이 한 장이라 스며드는 부분이 없다). 터치는 아래로 그대로 지나간다.
class InfectionAlarmOverlay extends StatelessWidget {
  const InfectionAlarmOverlay({
    super.key,
    required this.progress,
    required this.tapeTop,
    required this.tapeBottom,
    this.seepNoise = true,
  });

  /// 0 = 시작 전, 1 = 끝. 길이는 [InfectionAlarm.duration]과 같다고 본다
  final ValueListenable<double> progress;
  final String tapeTop;
  final String tapeBottom;

  /// 좀비 화면이 스며드는 구간(0.8~1.8초)에 잡음을 깐다. 스며드는 화면이 없으면 끈다
  final bool seepNoise;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<double>(
      valueListenable: progress,
      builder: (context, value, _) {
        final ms = InfectionAlarm._ms(value);
        final ringing = value > 0 && value < 1;
        final size = MediaQuery.sizeOf(context);
        final unit = size.width / 393;
        // 어느 진행도에서나 자식 수를 같게 둔다
        return IgnorePointer(
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (ringing)
                CustomPaint(painter: _AlarmPainter(value, seepNoise: seepNoise))
              else
                const SizedBox.shrink(),
              if (ringing && ms > 350)
                ..._tapes(ms, size, unit)
              else ...[
                const SizedBox.shrink(),
                const SizedBox.shrink(),
              ],
            ],
          ),
        );
      },
    );
  }

  /// 위 띠는 왼쪽에서 들어와 오른쪽으로, 아래 띠는 오른쪽에서 들어와 왼쪽으로 지나간다(역할 배너의 띠처럼)
  List<Widget> _tapes(double ms, Size size, double unit) {
    final leave =
        ((ms - InfectionAlarm._leaveStart) /
                (InfectionAlarm.duration.inMilliseconds -
                    InfectionAlarm._leaveStart))
            .clamp(0.0, 1.0);
    final inTop = ((ms - 350) / 250).clamp(0.0, 1.0);
    final inBottom = ((ms - 550) / 250).clamp(0.0, 1.0);
    final outTop = math.pow((leave / .8).clamp(0.0, 1.0), 2.2);
    final outBottom = math.pow(((leave - .2) / .8).clamp(0.0, 1.0), 2.2);
    final travel = size.width * 1.4;
    final scroll = ms * .175 * unit;
    return [
      _placeTape(
        size: size,
        unit: unit,
        centerY: size.height * .30,
        angle: -.16,
        dx: (inTop - 1) * travel + outTop * travel,
        child: _Tape(text: tapeTop, scroll: scroll, unit: unit),
      ),
      _placeTape(
        size: size,
        unit: unit,
        centerY: size.height * .64,
        angle: .12,
        dx: (1 - inBottom) * travel - outBottom * travel,
        child: _Tape(text: tapeBottom, scroll: -scroll, unit: unit),
      ),
    ];
  }

  static Widget _placeTape({
    required Size size,
    required double unit,
    required double centerY,
    required double angle,
    required double dx,
    required Widget child,
  }) {
    final height = _Tape.height * unit;
    return Positioned(
      left: -size.width / 2,
      width: size.width * 2,
      top: centerY - height / 2,
      height: height,
      child: Transform.translate(
        offset: Offset(dx, 0),
        child: Transform.rotate(angle: angle, child: child),
      ),
    );
  }
}

class _ReachClipper extends CustomClipper<Path> {
  const _ReachClipper(this.progress);

  final double progress;

  @override
  Path getClip(Size size) => InfectionAlarm.reach(size, progress);

  @override
  bool shouldReclip(_ReachClipper oldClipper) =>
      oldClipper.progress != progress;
}

/// 사이렌(처음 두 번 화면 전체가 빨갛게 번쩍, 그 뒤로 가장자리가 빨갛게 돈다)과 스며드는 동안의 잡음
class _AlarmPainter extends CustomPainter {
  const _AlarmPainter(this.progress, {required this.seepNoise});

  final double progress;
  final bool seepNoise;

  static double _beat(double t, double at, double width) =>
      math.exp(-math.pow((t - at) / width, 2));

  @override
  void paint(Canvas canvas, Size size) {
    final ms = InfectionAlarm._ms(progress);
    final rect = Offset.zero & size;
    final leave =
        ((ms - InfectionAlarm._leaveStart) /
                (InfectionAlarm.duration.inMilliseconds -
                    InfectionAlarm._leaveStart))
            .clamp(0.0, 1.0);

    final seep = InfectionAlarm._seep(progress);
    if (seepNoise && seep > 0 && seep < 1) {
      _noise(canvas, size, ms, .12 * (1 - seep));
    }

    final flash = _beat(ms, 80, 50) + _beat(ms, 260, 50);
    canvas.drawRect(
      rect,
      Paint()
        ..color = AppColors.red.withValues(
          alpha: (.55 * flash).clamp(0.0, 1.0),
        ),
    );
    final siren = .5 + .5 * math.sin(ms / 95);
    final edge = (.25 + .4 * siren) * (1 - leave);
    canvas.drawRect(
      rect,
      Paint()
        ..shader = ui.Gradient.radial(
          rect.center,
          size.height * .7,
          [
            AppColors.red.withValues(alpha: 0),
            AppColors.red.withValues(alpha: edge),
          ],
          [.25 / .7, 1],
        ),
    );
  }

  /// 40ms마다 바뀌는 회색 알갱이. 좀비 화면이 섞여 드는 동안 신호가 오염된 느낌을 준다
  void _noise(Canvas canvas, Size size, double ms, double alpha) {
    final cell = InfectionAlarm._grain * size.width / 393;
    final step = ms ~/ 40;
    final paint = Paint();
    for (var c = 0; c * cell < size.width; c++) {
      for (var r = 0; r * cell < size.height; r++) {
        final v = InfectionAlarm._grainValue(c + step * 7, r + step * 13);
        paint.color = Color.lerp(
          AppColors.pureBlack,
          AppColors.white,
          v,
        )!.withValues(alpha: alpha);
        canvas.drawRect(Rect.fromLTWH(c * cell, r * cell, cell, cell), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_AlarmPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.seepNoise != seepNoise;
}

/// 노랑·검정 사선 무늬 위에 [text]가 흘러가는 경고 띠. 폭은 놓인 자리 전체를 쓴다
class _Tape extends StatelessWidget {
  const _Tape({required this.text, required this.scroll, required this.unit});

  final String text;

  /// 무늬와 글이 옆으로 흘러간 거리
  final double scroll;
  final double unit;

  /// 393 폭 기준 띠·글줄 높이와 문구 한 칸 폭
  static const height = 60.0;
  static const _textBand = 34.0;
  static const _slot = 160.0;

  @override
  Widget build(BuildContext context) {
    final slot = _slot * unit;
    // 문구 칸 폭 단위로 되감아 흘러가도 이어져 보인다
    final shift = (scroll * 1.6) % slot;
    return ClipRect(
      child: Stack(
        fit: StackFit.expand,
        children: [
          CustomPaint(painter: _StripePainter(scroll, unit)),
          Center(
            child: SizedBox(
              height: _textBand * unit,
              width: double.infinity,
              child: ColoredBox(
                color: AppColors.black900,
                child: ClipRect(
                  child: OverflowBox(
                    maxWidth: double.infinity,
                    alignment: Alignment.centerLeft,
                    child: Transform.translate(
                      offset: Offset(shift - slot, 0),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // 띠 폭(화면 두 배)을 덮을 만큼 되풀이한다
                          for (var i = 0; i < 6; i++)
                            SizedBox(
                              width: slot,
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  text,
                                  maxLines: 1,
                                  style: AppTextStyles.subHeading_18.copyWith(
                                    color: AppColors.yellow,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StripePainter extends CustomPainter {
  const _StripePainter(this.scroll, this.unit);

  final double scroll;
  final double unit;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = AppColors.yellow);
    final gap = 60 * unit;
    final dark = Paint()..color = AppColors.black900;
    for (var x = -gap + scroll % gap; x < size.width + gap; x += gap) {
      canvas.drawPath(
        Path()
          ..moveTo(x, 0)
          ..lineTo(x + 25 * unit, 0)
          ..lineTo(x + 5 * unit, size.height)
          ..lineTo(x - 20 * unit, size.height)
          ..close(),
        dark,
      );
    }
  }

  @override
  bool shouldRepaint(_StripePainter oldDelegate) =>
      oldDelegate.scroll != scroll || oldDelegate.unit != unit;
}
