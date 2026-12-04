import 'dart:math' as math;

/// 좀비 모드 시야 안개의 서버 반경을 화면에 옮기는 애니메이션 (#754, DEC-0214).
///
/// 서버 반경(감염·이탈로 바뀜)만 다룬다. 구역 축소 비율은 화면에서 곱한다 —
/// 둘을 따로 움직여야 "축소 중 감염" 같은 겹침을 따로 처리하지 않아도 된다.
/// null = 구역 전체가 보인다(안개 없음).
class VisionRadiusAnimator {
  static const resize = Duration(milliseconds: 800);
  static const fade = Duration(milliseconds: 400);

  bool _hasTarget = false;
  double? _target;

  // 지금 진행 중인 전환. 끝나면 [frameAt]이 목표값을 돌려준다
  DateTime? _startedAt;
  double? _fromRadius;
  double _fromOpacity = 1;
  // 사라지는 중에 그릴 반경 — 목표가 null이라 반경을 따로 들고 있다
  double? _fadingRadius;

  double? get target => _target;

  /// 서버가 새 반경을 줬을 때. [snap]이면 애니메이션 없이 바로 바꾼다(내가 감염됨 — 팀이 바뀌는 순간).
  /// 첫 값(입장·재접속)도 바로 그린다.
  void setTarget(double? meters, {required DateTime at, bool snap = false}) {
    if (_hasTarget && meters == _target) return;
    final current = _hasTarget ? frameAt(at) : null;
    final firstValue = !_hasTarget;
    _hasTarget = true;
    _target = meters;
    if (firstValue || snap) {
      _startedAt = null;
      return;
    }
    _startedAt = at;
    _fromRadius = current?.radius;
    _fromOpacity = current?.opacity ?? 0;
    _fadingRadius = meters == null ? current?.radius : null;
  }

  /// [now]에 그릴 반경과 진하기. null이면 안개를 그리지 않는다.
  ({double radius, double opacity})? frameAt(DateTime now) {
    final target = _target;
    final startedAt = _startedAt;
    if (startedAt == null) {
      return target == null ? null : (radius: target, opacity: 1.0);
    }
    final elapsed = now.difference(startedAt);
    // 안개가 생기거나 사라질 때(null ↔ 값)는 크기를 옮길 시작·끝이 없어 진하기만 바꾼다
    if (target == null) {
      final radius = _fadingRadius;
      final p = _progress(elapsed, fade);
      if (radius == null || p >= 1) return null;
      return (radius: radius, opacity: _fromOpacity * (1 - p));
    }
    final from = _fromRadius;
    if (from == null) {
      final p = _progress(elapsed, fade);
      return (radius: target, opacity: _fromOpacity + (1 - _fromOpacity) * p);
    }
    final p = _easeOutCubic(_progress(elapsed, resize));
    // 생기는 중에 반경이 또 바뀌면 진하기도 그 자리에서 이어 짙어진다 (평소엔 1 그대로)
    return (
      radius: from + (target - from) * p,
      opacity: _fromOpacity + (1 - _fromOpacity) * p,
    );
  }

  bool isAnimatingAt(DateTime now) {
    final startedAt = _startedAt;
    if (startedAt == null) return false;
    final span = _target == null || _fromRadius == null ? fade : resize;
    return now.difference(startedAt) < span;
  }

  static double _progress(Duration elapsed, Duration span) =>
      (elapsed.inMicroseconds / span.inMicroseconds).clamp(0.0, 1.0);

  // 처음엔 빠르게, 끝에선 천천히 — 구역 축소 원(easeOutCubic)과 같은 느낌
  static double _easeOutCubic(double p) => 1 - math.pow(1 - p, 3).toDouble();
}
