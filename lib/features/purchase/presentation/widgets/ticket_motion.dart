import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// [seconds]가 [from]~[to] 사이에서 얼마나 지났는지 (0~1)
double ticketPhase(
  double seconds,
  double from,
  double to, [
  Curve curve = Curves.easeOutCubic,
]) => curve.transform(((seconds - from) / (to - from)).clamp(0.0, 1.0));

/// 제자리에서 한 번 커졌다(또는 작아졌다) 돌아오는 배율
///
/// 글자가 든 줄은 뛰면 옆 줄을 가려서, 자리를 옮기지 않는 이 움직임을 쓴다.
double ticketPulse(double progress, double amount) =>
    1 + amount * math.sin(math.pi * progress.clamp(0.0, 1.0));

/// 말랑하게 눌렸다 튀어 오르는 등장. MVP 공개 화면과 같은 움직임이다
///
/// [progress]가 0 이하이거나 1 이상이면 가만히 있다.
class TicketSquash extends StatelessWidget {
  const TicketSquash({super.key, required this.progress, required this.child});

  final double progress;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final p = progress;
    var wobble = 0.0, hop = 0.0;
    if (p > 0 && p < 1) {
      wobble = -0.38 * math.exp(-4.2 * p) * math.cos(15 * p);
      final t = (p / 0.45).clamp(0.0, 1.0);
      hop = -38 * math.sin(math.pi * t) * (1 - t);
    }
    return Transform.translate(
      offset: Offset(0, hop.h),
      child: Transform(
        alignment: Alignment.bottomCenter,
        transform: Matrix4.diagonal3Values(1 - wobble * 0.75, 1 + wobble, 1),
        child: child,
      ),
    );
  }
}
