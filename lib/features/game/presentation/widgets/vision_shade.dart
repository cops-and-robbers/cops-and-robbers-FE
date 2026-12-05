import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/area_shape.dart';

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

/// 안개 그림 한 변의 픽셀. 움직일 때마다 다시 굽기 때문에 512로 둔다(#759) — 실기기 굽는 시간 보고 조정
const fogTexturePx = 512;

/// 안개 그림 한 장을 굽는 입력(#759). 값이 같으면 같은 그림이라 다시 굽지 않는다 —
/// 구멍 좌표를 그림 픽셀로 반올림해 두므로 GPS 잔떨림은 여기서 걸러진다.
typedef FogSpec = ({
  LatLngBounds bounds, // 구역을 감싸는 미터 정사각형
  AreaShape zone,
  int holeX, // 그림 px, 왼쪽 위(북서쪽)가 (0,0)
  int holeY,
  int holeRadius,
  bool isDark,
});

/// 구역을 감싸는 정사각형에 고정된 안개 그림의 입력. 구역이 비정상(반경 ≤ 0, 점 3개 미만)이면 null
FogSpec? fogSpec({
  required AreaShape zone,
  required LatLng me,
  required double radiusMeters,
  required bool isDark,
}) {
  final square = zone.when(
    circle: (c, r) =>
        r > 0 ? (center: LatLng(c.latitude, c.longitude), half: r) : null,
    polygon: (points) {
      if (points.length < 3) return null;
      final lats = points.map((p) => p.latitude);
      final lngs = points.map((p) => p.longitude);
      final south = lats.reduce(math.min), north = lats.reduce(math.max);
      final west = lngs.reduce(math.min), east = lngs.reduce(math.max);
      final center = LatLng((south + north) / 2, (west + east) / 2);
      final height = _metersPerDegLat * (north - south);
      final width =
          _metersPerDegLat *
          (east - west) *
          math.cos(center.latitude * math.pi / 180);
      final half = math.max(width, height) / 2;
      return half > 0 ? (center: center, half: half) : null;
    },
  );
  if (square == null) return null;
  final (:center, :half) = square;
  final sw = _offsetXY(center, -half, -half);
  final ne = _offsetXY(center, half, half);
  final px = fogTexturePx / (2 * half); // 미터 → 그림 px
  final hole = _offsetXYInverse(center, me);
  return (
    bounds: LatLngBounds(southwest: sw, northeast: ne),
    zone: zone,
    holeX: ((hole.x + half) * px).round(),
    holeY: ((half - hole.y) * px).round(),
    holeRadius: (radiusMeters * px).round(),
    isDark: isDark,
  );
}

const _metersPerDegLat = 6371000.0 * math.pi / 180;

/// [center]에서 동쪽 [x]m, 북쪽 [y]m
LatLng _offsetXY(LatLng center, double x, double y) => LatLng(
  center.latitude + y / _metersPerDegLat,
  center.longitude +
      x / (_metersPerDegLat * math.cos(center.latitude * math.pi / 180)),
);

/// [_offsetXY]의 역 — [p]가 [center]에서 동쪽·북쪽으로 몇 m인지
({double x, double y}) _offsetXYInverse(LatLng center, LatLng p) => (
  x:
      (p.longitude - center.longitude) *
      _metersPerDegLat *
      math.cos(center.latitude * math.pi / 180),
  y: (p.latitude - center.latitude) * _metersPerDegLat,
);

/// 시야 경계에서 안개가 다 짙어지기까지(반경 대비). 경계선 대신 부드럽게 시작한다
const _fogSoftEdge = 0.25;

/// 테마별 안개 색. 좀비(다크)는 회청색 안개, 생존자(라이트)는 흰 안개 — 시안 값(DEC-0214)을 단색+무늬로 옮겼다
({ui.Color base, ui.Color puff}) fogColors({required bool isDark}) => isDark
    ? (
        base: AppColors.black900.withValues(alpha: 0.40),
        puff: AppColors.black400,
      )
    // 밝은 지도 위에서는 흰 안개만으로는 묻힌다 — 회색 바탕을 짙게 깔고 흰 구름 무늬를 얹는다
    : (base: AppColors.black600.withValues(alpha: 0.60), puff: AppColors.white);

/// 테마별 안개 무늬 한 장(바탕색 + 흐린 원 260개, 고정 시드). 한 번 그려 두고 구멍만 다시 뚫는다(#759)
Future<ui.Image> paintFogPattern({required bool isDark}) {
  const size = fogTexturePx;
  final colors = fogColors(isDark: isDark);
  final recorder = ui.PictureRecorder();
  final canvas = ui.Canvas(recorder);
  canvas.drawRect(
    const ui.Rect.fromLTWH(0, 0, size + 0.0, size + 0.0),
    ui.Paint()..color = colors.base,
  );
  final random = math.Random(7);
  // 무늬 원 크기는 시야가 가장 좁을 때(구역 반경의 20%) 지금 화면과 같은 크기
  const unit = size / 2 * 0.2;
  for (var i = 0; i < 260; i++) {
    final x = random.nextDouble() * size;
    final y = random.nextDouble() * size;
    final r = unit * (0.25 + random.nextDouble() * 0.45);
    final alpha = 0.08 + random.nextDouble() * 0.22;
    canvas.drawCircle(
      ui.Offset(x, y),
      r,
      ui.Paint()
        ..color = colors.puff.withValues(alpha: alpha)
        ..maskFilter = ui.MaskFilter.blur(ui.BlurStyle.normal, r * 0.6),
    );
  }
  final picture = recorder.endRecording();
  return picture.toImage(size, size).whenComplete(picture.dispose);
}

/// 구역 모양으로 자른 무늬에 시야 구멍을 뚫은 그림. 구역 밖은 투명이다
Future<ui.Image> renderFog(FogSpec spec, ui.Image pattern) {
  const size = fogTexturePx;
  final b = spec.bounds;
  final center = LatLng(
    (b.southwest.latitude + b.northeast.latitude) / 2,
    (b.southwest.longitude + b.northeast.longitude) / 2,
  );
  final half = (b.northeast.latitude - center.latitude) * _metersPerDegLat;
  final px = size / (2 * half);
  ui.Offset toPx(GeoPoint p) {
    final m = _offsetXYInverse(center, LatLng(p.latitude, p.longitude));
    return ui.Offset((m.x + half) * px, (half - m.y) * px);
  }

  final clip = spec.zone.when(
    circle: (_, _) =>
        ui.Path()
          ..addOval(const ui.Rect.fromLTWH(0, 0, size + 0.0, size + 0.0)),
    polygon: (points) => ui.Path()..addPolygon(points.map(toPx).toList(), true),
  );
  final recorder = ui.PictureRecorder();
  final canvas = ui.Canvas(recorder);
  const rect = ui.Rect.fromLTWH(0, 0, size + 0.0, size + 0.0);
  canvas.saveLayer(rect, ui.Paint());
  canvas.clipPath(clip);
  canvas.drawImage(pattern, ui.Offset.zero, ui.Paint());
  // 시야 구멍 — 경계부터 [_fogSoftEdge]만큼 부드럽게 짙어진다
  final c = ui.Offset(spec.holeX.toDouble(), spec.holeY.toDouble());
  final outer = spec.holeRadius * (1 + _fogSoftEdge);
  if (outer > 0) {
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
  }
  canvas.restore();
  final picture = recorder.endRecording();
  return picture.toImage(size, size).whenComplete(picture.dispose);
}

/// [renderFog] 결과를 지도에 넘길 PNG로
Future<Uint8List> bakeFog(FogSpec spec, ui.Image pattern) async {
  final image = await renderFog(spec, pattern);
  try {
    // 엔진 PNG 인코더는 압축이 느려 굽는 시간의 대부분을 쓴다 — 픽셀만 꺼내 빠른 압축으로 직접 조립한다
    final data = await image.toByteData(
      format: ui.ImageByteFormat.rawStraightRgba,
    );
    return encodePng(data!.buffer.asUint8List(), image.width, image.height);
  } finally {
    image.dispose();
  }
}

/// 알파를 곱하지 않은 RGBA 픽셀을 PNG로(8비트 RGBA, 필터 없음). 안개는 자주 굽기 때문에 크기보다 속도를 택한다
Uint8List encodePng(Uint8List rgba, int width, int height) {
  final stride = width * 4;
  final rows = Uint8List((stride + 1) * height); // 줄마다 필터 바이트 0
  for (var y = 0; y < height; y++) {
    rows.setRange(
      y * (stride + 1) + 1,
      (y + 1) * (stride + 1),
      rgba,
      y * stride,
    );
  }
  final header = ByteData(13)
    ..setUint32(0, width)
    ..setUint32(4, height)
    ..setUint8(8, 8) // 채널당 비트
    ..setUint8(9, 6); // RGBA
  final out = BytesBuilder(copy: false)
    ..add(const [137, 80, 78, 71, 13, 10, 26, 10]);
  Uint8List u32(int v) => (ByteData(4)..setUint32(0, v)).buffer.asUint8List();
  void chunk(String type, List<int> body) {
    final crc = _crc32(body, _crc32(type.codeUnits, 0xFFFFFFFF)) ^ 0xFFFFFFFF;
    out
      ..add(u32(body.length))
      ..add(type.codeUnits)
      ..add(body)
      ..add(u32(crc));
  }

  chunk('IHDR', header.buffer.asUint8List());
  chunk('IDAT', ZLibEncoder(level: 1).convert(rows));
  chunk('IEND', const []);
  return out.takeBytes();
}

final _crcTable = Uint32List.fromList(
  List.generate(256, (n) {
    var c = n;
    for (var k = 0; k < 8; k++) {
      c = c & 1 != 0 ? 0xEDB88320 ^ (c >> 1) : c >> 1;
    }
    return c;
  }),
);

/// CRC를 [bytes]만큼 이어 계산한다(시작값 0xFFFFFFFF, 끝에 뒤집기는 호출부)
int _crc32(List<int> bytes, int c) {
  for (var i = 0; i < bytes.length; i++) {
    c = _crcTable[(c ^ bytes[i]) & 0xFF] ^ (c >> 8);
  }
  return c;
}
