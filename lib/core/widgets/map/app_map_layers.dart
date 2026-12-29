import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:google_maps_flutter_platform_interface/google_maps_flutter_platform_interface.dart';

/// 앱 오버레이(원·다각형·선·마커)를 Mapbox 소스·레이어로 옮기는 규칙.
///
/// 오버레이마다 레이어를 만들지 않고 종류별로 소스 하나에 모은다. 색·두께는 도형마다
/// 다르므로 GeoJSON 속성에 적고 레이어가 읽어 간다. 그래서 갱신은 소스 데이터 교체 한 번이다.

/// 안개 그림([GroundOverlay])의 소스·레이어 id
const fogLayerId = 'app-fog';

/// 내 위치 점은 이 레이어 바로 위에 놓는다 — 구역·안개보다 위, 마커보다 아래
const topShapeLayerId = 'app-lines-high';

/// 안개보다 위에 그릴 도형의 zIndex 하한. 안개는 1, 수감 중 감옥 강조는 3이다
const _highZIndex = 2;

/// 오버레이가 쓰는 GeoJSON 소스
const overlaySourceIds = [
  'app-fills-low',
  'app-lines-low',
  'app-fills-high',
  'app-lines-high',
  'app-markers',
];

Map<String, Object> _fillLayer(String id) => {
  'id': id,
  'type': 'fill',
  'source': id,
  'layout': {
    'fill-sort-key': ['get', 'z'],
  },
  'paint': {
    'fill-color': ['get', 'color'],
    'fill-antialias': false,
  },
};

Map<String, Object> _lineLayer(String id, String source, {bool dash = false}) =>
    {
      'id': id,
      'type': 'line',
      'source': source,
      'filter': [dash ? 'has' : '!has', 'dash'],
      'layout': {
        'line-join': 'round',
        'line-sort-key': ['get', 'z'],
      },
      'paint': {
        'line-color': ['get', 'color'],
        'line-width': ['get', 'width'],
        // ponytail: 모바일 SDK는 점선 무늬를 도형마다 다르게 받지 못한다. 앱의 점선은 다음 축소
        // 경계(두께 3, 12칠·8띔) 하나라 고정했다. 무늬가 늘면 무늬마다 레이어를 나눈다.
        // 길이는 선 두께의 배수다
        if (dash) 'line-dasharray': [12 / 3, 8 / 3],
      },
    };

/// [band]는 [_markerBand] 값. 회전 기준(`icon-rotation-alignment`)은 도형마다 다르게 줄 수
/// 없는 속성이라 층을 나눈다.
Map<String, Object> _markerLayer(String id, int band, {bool flat = false}) => {
  'id': id,
  'type': 'symbol',
  'source': 'app-markers',
  'filter': [
    '==',
    ['get', 'band'],
    band,
  ],
  'layout': {
    'icon-image': ['get', 'icon'],
    'icon-anchor': ['get', 'anchor'],
    'icon-rotate': ['get', 'rotation'],
    'icon-rotation-alignment': flat ? 'map' : 'viewport',
    'icon-pitch-alignment': flat ? 'map' : 'viewport',
    'icon-allow-overlap': true,
    'icon-ignore-placement': true,
    'symbol-sort-key': ['get', 'z'],
  },
  'paint': {
    'icon-opacity': ['get', 'alpha'],
  },
};

/// 아래에서 위 순서의 레이어 정의
final List<Map<String, Object>> overlayLayers = [
  _fillLayer('app-fills-low'),
  _lineLayer('app-lines-low', 'app-lines-low'),
  _lineLayer('app-dashes', 'app-lines-low', dash: true),
  {
    'id': fogLayerId,
    'type': 'raster',
    'source': fogLayerId,
    'paint': {
      'raster-opacity': 0,
      // 진하기는 앱이 프레임마다 정한다 — 지도가 덧붙이는 전환이 끼면 늦게 따라온다
      'raster-opacity-transition': {'duration': 0, 'delay': 0},
      'raster-fade-duration': 0,
    },
  },
  _fillLayer('app-fills-high'),
  _lineLayer(topShapeLayerId, 'app-lines-high'),
  _markerLayer('app-markers-low', 0),
  _markerLayer('app-markers-flat', 1, flat: true),
  _markerLayer('app-markers-top', 2),
];

/// 오버레이 전체를 소스별 GeoJSON으로 바꾼다. [iconId]는 마커 그림에 붙인 스타일 이미지 id.
Map<String, String> overlaySources({
  Set<Circle> circles = const {},
  Set<Polygon> polygons = const {},
  Set<Polyline> polylines = const {},
  Set<Marker> markers = const {},
  required String Function(BitmapDescriptor icon) iconId,
}) {
  final features = {
    for (final id in overlaySourceIds) id: <Map<String, Object>>[],
  };

  void addArea(
    List<List<LatLng>> rings,
    Color fill,
    Color stroke,
    int strokeWidth,
    int z,
  ) {
    final band = z >= _highZIndex ? 'high' : 'low';
    final coordinates = [for (final ring in rings) _closedRing(ring)];
    features['app-fills-$band']!.add(
      _feature('Polygon', coordinates, {'color': cssColor(fill), 'z': z}),
    );
    if (strokeWidth <= 0) return;
    features['app-lines-$band']!.add(
      _feature('MultiLineString', coordinates, {
        'color': cssColor(stroke),
        'width': strokeWidth,
        'z': z,
      }),
    );
  }

  for (final c in circles) {
    addArea(
      [circleRing(c.center, c.radius)],
      c.fillColor,
      c.strokeColor,
      c.strokeWidth,
      c.zIndex,
    );
  }
  for (final p in polygons) {
    addArea(
      [p.points, ...p.holes],
      p.fillColor,
      p.strokeColor,
      p.strokeWidth,
      p.zIndex,
    );
  }
  for (final l in polylines) {
    if (l.points.length < 2) continue;
    features['app-lines-low']!.add(
      _feature(
        'LineString',
        [for (final p in l.points) _position(p)],
        {
          'color': cssColor(l.color),
          'width': l.width,
          'z': l.zIndex,
          if (l.patterns.isNotEmpty) 'dash': true,
        },
      ),
    );
  }
  for (final m in markers) {
    features['app-markers']!.add(
      _feature('Point', _position(m.position), {
        'icon': iconId(m.icon),
        // ponytail: 앱 마커는 가운데 또는 아래 끝 기준뿐이다. 다른 기준이 생기면 icon-offset으로 바꾼다
        'anchor': m.anchor.dy == 1 ? 'bottom' : 'center',
        'rotation': m.rotation,
        'alpha': m.alpha,
        'z': m.zIndexInt,
        'band': _markerBand(m),
      }),
    );
  }

  return {
    for (final MapEntry(:key, :value) in features.entries)
      key: jsonEncode({'type': 'FeatureCollection', 'features': value}),
  };
}

/// 마커 층: 0 격자 라벨처럼 맨 아래, 1 지도에 붙어 도는 마커(발자국), 2 나머지
int _markerBand(Marker m) => m.flat
    ? 1
    : m.zIndexInt < 0
    ? 0
    : 2;

/// 안개 그림의 네 꼭짓점 (왼쪽 위부터 시계 방향)
List<List<double>> imageCorners(LatLngBounds b) => [
  [b.southwest.longitude, b.northeast.latitude],
  [b.northeast.longitude, b.northeast.latitude],
  [b.northeast.longitude, b.southwest.latitude],
  [b.southwest.longitude, b.southwest.latitude],
];

/// 미터 반경 원의 둘레. Mapbox의 원은 화면 픽셀 크기라 땅 위 반경은 다각형으로 그린다.
List<LatLng> circleRing(LatLng center, double radiusMeters) {
  const points = 128;
  final latOffset = radiusMeters / 6371000.0 * 180 / math.pi;
  final lngOffset = latOffset / math.cos(center.latitude * math.pi / 180);
  return [
    for (var i = 0; i < points; i++)
      LatLng(
        center.latitude + latOffset * math.cos(i * 2 * math.pi / points),
        center.longitude + lngOffset * math.sin(i * 2 * math.pi / points),
      ),
  ];
}

String cssColor(Color c) {
  final argb = c.toARGB32();
  return 'rgba(${argb >> 16 & 0xFF},${argb >> 8 & 0xFF},${argb & 0xFF},'
      '${c.a.toStringAsFixed(3)})';
}

List<double> _position(LatLng p) => [p.longitude, p.latitude];

List<List<double>> _closedRing(List<LatLng> ring) => [
  for (final p in ring) _position(p),
  if (ring.isNotEmpty && ring.first != ring.last) _position(ring.first),
];

Map<String, Object> _feature(
  String type,
  Object coordinates,
  Map<String, Object> properties,
) => {
  'type': 'Feature',
  'properties': properties,
  'geometry': {'type': type, 'coordinates': coordinates},
};

/// 기본 핀 그림 (아이콘을 지정하지 않은 마커). 끝점이 좌표를 가리키도록 아래 끝 기준으로 쓴다.
Future<({Uint8List png, double scale})> defaultPin(num hue) async {
  const scale = 3.0;
  const width = 28.0;
  const height = 38.0;
  final body = HSVColor.fromAHSV(1, hue.toDouble(), .77, .92).toColor();
  final hole = HSVColor.fromAHSV(1, hue.toDouble(), .85, .60).toColor();

  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder)..scale(scale);
  const center = Offset(width / 2, width / 2);
  final path = Path()
    ..moveTo(width / 2, height)
    ..quadraticBezierTo(width / 2 - 3, 28, 4, 22)
    ..arcToPoint(
      const Offset(width - 4, 22),
      radius: const Radius.circular(13),
      largeArc: true,
    )
    ..quadraticBezierTo(width / 2 + 3, 28, width / 2, height)
    ..close();
  canvas
    ..drawPath(path, Paint()..color = body)
    ..drawCircle(center, 4.5, Paint()..color = hole);

  final picture = recorder.endRecording();
  final image = await picture.toImage(
    (width * scale).round(),
    (height * scale).round(),
  );
  picture.dispose();
  try {
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    if (bytes == null) throw StateError('기본 핀 그림 인코딩 실패');
    return (png: bytes.buffer.asUint8List(), scale: scale);
  } finally {
    image.dispose();
  }
}
