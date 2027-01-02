import 'entities/area_shape.dart';
import 'shrink_schedule.dart' show lerpCircle;

/// 현상수배의 이번 판 플레이그라운드. 판 안에서는 줄지 않고, 판이 넘어갈 때만 중심은 그대로 둔 채
/// 반경이 첫 판의 처음 구역에서 마지막 판의 최종 반경까지 고르게 줄어든다.
/// 축소를 껐거나([finalRadiusInMeters]가 null) 판이 하나면 처음 구역 그대로다.
CircleShape wantedPlayground({
  required CircleShape start,
  required int? finalRadiusInMeters,
  required int round,
  required int totalRounds,
}) {
  if (finalRadiusInMeters == null || totalRounds <= 1) return start;
  final last = start.copyWith(radiusInMeters: finalRadiusInMeters.toDouble());
  return lerpCircle(
    start,
    last,
    ((round - 1) / (totalRounds - 1)).clamp(0.0, 1.0),
  );
}
