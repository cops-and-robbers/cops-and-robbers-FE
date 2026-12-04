import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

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

// ---------------------------------------------------------------------------
// 좀비 모드 시야 안개 (#754, DEC-0214)
//
// 안개는 지도 SDK가 직접 그린다 — 지도 위 Flutter 층은 끌 때 반 박자 늦게 따라온다(DEC-0213).
// - 바닥 안개: 가운데가 뚫린 안개 그림 한 장(GroundOverlay). 반경이 바뀌면 그림의 땅 위 크기만 바꾼다.
// - 그림 바깥: 같은 색 단색 다각형. 그림 가장자리는 무늬가 옅어져 단색과 이어진다.
// - 3D 안개: 구역 축소 연출(기울기) 동안만 서 있는 구름 마커를 시야 경계 둘레에 세운다.
// 무늬는 고정이다. 가만히 있으면 다시 그릴 것이 없다.
// ---------------------------------------------------------------------------

/// 안개 그림 한 변의 픽셀
const fogTexturePx = 1024;

/// 그림 반 폭 중 뚫린 구멍(시야) 반경의 비율. 그림은 땅 위에서 시야 반경 ÷ 이 값만큼 퍼진다
const fogHoleFraction = 0.2;

/// 시야 경계에서 안개가 다 짙어지기까지(반경 대비). 경계선 대신 부드럽게 시작한다
const _fogSoftEdge = 0.25;

/// 테마별 안개 색. 좀비(다크)는 회청색 안개, 생존자(라이트)는 흰 안개 — 시안 값(DEC-0214)을 단색+무늬로 옮겼다
({ui.Color base, ui.Color puff}) fogColors({required bool isDark}) => isDark
    ? (
        base: AppColors.black900.withValues(alpha: 0.40),
        puff: AppColors.black400,
      )
    : (base: AppColors.black300.withValues(alpha: 0.30), puff: AppColors.white);

/// 안개 그림이 땅 위에 깔리는 범위. 미터로 정사각형이라 구멍이 원으로 남는다
LatLngBounds fogBounds(LatLng center, double radiusMeters) {
  final half = radiusMeters / fogHoleFraction;
  const earthRadius = 6371000.0;
  final dLat = (half / earthRadius) * (180 / math.pi);
  final dLng = dLat / math.cos(center.latitude * math.pi / 180);
  return LatLngBounds(
    southwest: LatLng(center.latitude - dLat, center.longitude - dLng),
    northeast: LatLng(center.latitude + dLat, center.longitude + dLng),
  );
}

/// 안개 그림 바깥을 덮는 단색 다각형 — 그림 범위와 똑같은 사각 구멍.
/// 그림이 아직 없으면([pictureReady] false — 굽는 중·실패) 시야 원 바로 밖부터 단색으로 덮는다
Polygon fogOuterPolygon(
  LatLng center,
  double radiusMeters, {
  required bool isDark,
  required double opacity,
  bool pictureReady = true,
}) {
  final b = fogBounds(center, radiusMeters);
  // 구역 밖 딤과 같은 크기의 바깥 테두리 — 카메라가 구역 근처로 묶여 있어 화면을 다 덮는다
  const delta = 2.0;
  final base = fogColors(isDark: isDark).base;
  return Polygon(
    polygonId: const PolygonId('vision_fog_outer'),
    points: [
      LatLng(center.latitude + delta, center.longitude - delta),
      LatLng(center.latitude + delta, center.longitude + delta),
      LatLng(center.latitude - delta, center.longitude + delta),
      LatLng(center.latitude - delta, center.longitude - delta),
    ],
    // 구멍은 바깥과 반대 방향으로 감아야 뚫린다
    holes: [
      if (pictureReady)
        [
          b.southwest,
          LatLng(b.southwest.latitude, b.northeast.longitude),
          b.northeast,
          LatLng(b.northeast.latitude, b.southwest.longitude),
        ]
      else
        approximateCircle(center, radiusMeters).reversed.toList(),
    ],
    fillColor: base.withValues(alpha: base.a * opacity),
    strokeWidth: 0,
    zIndex: 1,
    consumeTapEvents: false,
  );
}

/// 3D 안개 구름 한 개의 자리. [delay]는 기울기 진행(0~1) 중 솟기 시작하는 지점 —
/// 경계에 가까운 구름부터 솟아 한꺼번에 튀어나오지 않는다
typedef FogPuffSpot = ({LatLng at, double delay});

/// 시야 경계 바깥 두 줄로 구름 자리를 잡는다
List<FogPuffSpot> fogPuffSpots(LatLng center, double radiusMeters) => [
  for (final (ring, count, scale, delay) in const [
    (0, 18, 1.08, 0.0),
    (1, 22, 1.35, 0.25),
  ])
    for (var i = 0; i < count; i++)
      (
        at: _offset(
          center,
          radiusMeters * scale,
          // 두 줄이 같은 방향에 겹치지 않게 반 칸 어긋낸다
          2 * math.pi * (i + ring * 0.5) / count,
        ),
        delay: delay,
      ),
];

/// 구름이 솟은 정도(0~1). [tilt]는 기울기 진행(0 평면 ~ 1 다 기욺)
double fogPuffRise(double tilt, double delay) {
  final u = ((tilt - delay) / 0.6).clamp(0.0, 1.0);
  return u * u * (3 - 2 * u);
}

LatLng _offset(LatLng center, double meters, double angle) {
  const earthRadius = 6371000.0;
  final dLat = (meters / earthRadius) * (180 / math.pi);
  final dLng = dLat / math.cos(center.latitude * math.pi / 180);
  return LatLng(
    center.latitude + dLat * math.cos(angle),
    center.longitude + dLng * math.sin(angle),
  );
}

/// 바닥 안개 그림(PNG). 가운데 구멍이 시야, 가장자리는 단색([fogColors].base)으로 끝난다
Future<Uint8List> paintFogTexture({required bool isDark}) async {
  const size = fogTexturePx;
  final colors = fogColors(isDark: isDark);
  final recorder = ui.PictureRecorder();
  final canvas = ui.Canvas(recorder);
  const rect = ui.Rect.fromLTWH(0, 0, size + 0.0, size + 0.0);
  canvas.saveLayer(rect, ui.Paint());
  canvas.drawRect(rect, ui.Paint()..color = colors.base);
  // 고정 시드 — 매번 같은 무늬
  final random = math.Random(7);
  const holeRadius = size / 2 * fogHoleFraction;
  for (var i = 0; i < 260; i++) {
    final x = random.nextDouble() * size;
    final y = random.nextDouble() * size;
    final r = holeRadius * (0.25 + random.nextDouble() * 0.45);
    // 가장자리 120px 안에서 무늬가 옅어져 바깥 단색과 이어진다
    final edge = [x, y, size - x, size - y].reduce(math.min);
    final fade = (edge / 120).clamp(0.0, 1.0);
    final alpha = (0.08 + random.nextDouble() * 0.22) * fade;
    if (alpha <= 0) continue;
    canvas.drawCircle(
      ui.Offset(x, y),
      r,
      ui.Paint()
        ..color = colors.puff.withValues(alpha: alpha)
        ..maskFilter = ui.MaskFilter.blur(ui.BlurStyle.normal, r * 0.6),
    );
  }
  // 시야 구멍 — 경계부터 [_fogSoftEdge]만큼 부드럽게 짙어진다
  const c = ui.Offset(size / 2, size / 2);
  const outer = holeRadius * (1 + _fogSoftEdge);
  canvas.drawCircle(
    c,
    outer,
    ui.Paint()
      ..blendMode = ui.BlendMode.dstOut
      ..shader = ui.Gradient.radial(
        c,
        outer,
        const [
          ui.Color(0xFF000000),
          ui.Color(0xFF000000),
          ui.Color(0x00000000),
        ],
        const [0.0, 1 / (1 + _fogSoftEdge), 1.0],
      ),
  );
  canvas.restore();
  return _png(recorder, size, size);
}

/// 3D 안개 구름 한 덩어리(PNG, 2배 해상도). 마커로 세워서 기울어진 지도 위에 서 있게 한다
Future<Uint8List> paintFogPuff({required bool isDark}) async {
  const w = 240, h = 168;
  final color = fogColors(isDark: isDark).puff;
  final recorder = ui.PictureRecorder();
  final canvas = ui.Canvas(recorder);
  final alpha = isDark ? 0.5 : 0.6;
  // 아래가 넓은 뭉게구름 — 큰 원 하나에 작은 원들을 얹는다
  for (final (x, y, r, a) in const [
    (120.0, 112.0, 56.0, 1.0),
    (72.0, 120.0, 40.0, 0.8),
    (168.0, 120.0, 42.0, 0.8),
    (100.0, 78.0, 36.0, 0.6),
    (146.0, 84.0, 30.0, 0.6),
  ]) {
    canvas.drawCircle(
      ui.Offset(x, y),
      r,
      ui.Paint()
        ..color = color.withValues(alpha: alpha * a)
        ..maskFilter = ui.MaskFilter.blur(ui.BlurStyle.normal, r * 0.45),
    );
  }
  return _png(recorder, w, h);
}

Future<Uint8List> _png(ui.PictureRecorder recorder, int w, int h) async {
  final picture = recorder.endRecording();
  final image = await picture.toImage(w, h);
  picture.dispose();
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  return data!.buffer.asUint8List();
}
