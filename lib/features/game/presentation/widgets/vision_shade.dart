import 'dart:math' as math;

import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../core/constants/app_colors.dart';

/// 위경도 원을 [points]개 꼭짓점 다각형으로 근사
List<LatLng> approximateCircle(
  LatLng center,
  double radiusMeters, {
  int points = 64,
}) {
  const earthRadius = 6371000.0;
  final latOffset = (radiusMeters / earthRadius) * (180 / math.pi);
  final lngOffset = latOffset / math.cos(center.latitude * math.pi / 180);
  return List.generate(points, (i) {
    final angle = i * 2 * math.pi / points;
    return LatLng(
      center.latitude + latOffset * math.cos(angle),
      center.longitude + lngOffset * math.sin(angle),
    );
  });
}

/// 그림자 층 수와 층 간격. 경계에서 [_layers]×[_stepMeters]만큼 나가면 가장 어두워진다
const _layers = 5;
const _stepMeters = 60.0;

/// 좀비 모드 시야 그림자 — 시야 밖을 경계부터 점점 어둡게 덮는다. 시야 안은 지도 그대로다.
///
/// Google 지도에는 원형 그라데이션이 없어, 구멍이 조금씩 커지는 반투명 막을 겹쳐 만든다.
/// 첫 막이 경계에서 바로 [start]만큼 덮고, 나머지 막이 겹치며 멀리서 [end]가 된다.
/// 다크(좀비)는 25%→50%, 라이트(생존자)는 밝은 지도가 탁해지지 않게 8%→30%.
Set<Polygon> visionShadePolygons(
  LatLng center,
  double radiusMeters, {
  required bool isDark,
}) {
  final (start, end) = isDark ? (0.25, 0.50) : (0.08, 0.30);
  // 나머지 막 하나의 농도: 1 − (1−start)(1−step)^(층−1) = end
  final step = 1 - math.pow((1 - end) / (1 - start), 1 / (_layers - 1));
  // 구역 밖 딤과 같은 크기의 바깥 테두리 — 카메라가 구역 근처로 묶여 있어 화면을 다 덮는다
  const delta = 2.0;
  final outer = [
    LatLng(center.latitude + delta, center.longitude - delta),
    LatLng(center.latitude + delta, center.longitude + delta),
    LatLng(center.latitude - delta, center.longitude + delta),
    LatLng(center.latitude - delta, center.longitude - delta),
  ];
  return {
    for (var i = 0; i < _layers; i++)
      Polygon(
        polygonId: PolygonId('vision_shade_$i'),
        points: outer,
        // 구멍은 바깥과 반대 방향으로 감아야 뚫린다
        holes: [
          approximateCircle(
            center,
            radiusMeters + i * _stepMeters,
          ).reversed.toList(),
        ],
        fillColor: AppColors.pureBlack.withValues(
          alpha: i == 0 ? start : step.toDouble(),
        ),
        strokeWidth: 0,
        consumeTapEvents: false,
      ),
  };
}
