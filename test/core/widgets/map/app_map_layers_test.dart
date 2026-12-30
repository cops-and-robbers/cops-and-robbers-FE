import 'dart:async';
import 'dart:convert';

import 'package:cops_and_robbers/core/constants/map_styles.dart';
import 'package:cops_and_robbers/core/widgets/map/app_map.dart';
import 'package:cops_and_robbers/core/widgets/map/app_map_layers.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';

import '../../../helpers/fake_mapbox.dart';

/// 구글 지도 도형을 Mapbox 소스로 옮기는 규칙 (#813)
void main() {
  const school = LatLng(37.5502, 127.0736);

  List<dynamic> features(Map<String, String> sources, String id) =>
      (jsonDecode(sources[id]!) as Map)['features'] as List;

  // 반경 300m 구역은 땅 위 거리라, 줌을 바꿔도 화면이 아니라 땅 기준 300m여야 한다
  test('zone_ring_stays_at_ground_radius_when_zone_is_a_300m_circle', () {
    for (final p in circleRing(school, 300)) {
      expect(
        Geolocator.distanceBetween(
          school.latitude,
          school.longitude,
          p.latitude,
          p.longitude,
        ),
        closeTo(300, 1),
      );
    }
  });

  // 잡힌 도둑의 감옥 강조는 안개 위로 올라와야 보인다. 평소 구역은 안개 아래에 깔린다
  test('jail_highlight_is_drawn_above_fog_when_robber_is_jailed', () {
    final sources = overlaySources(
      circles: {
        const Circle(circleId: CircleId('play'), center: school, radius: 300),
        const Circle(
          circleId: CircleId('jail'),
          center: school,
          radius: 20,
          zIndex: 3,
        ),
      },
      iconId: (_) => '',
    );
    final order = [for (final l in overlayLayers) l['id']! as String];

    expect(features(sources, 'app-fills-low'), hasLength(1));
    expect(features(sources, 'app-fills-high'), hasLength(1));
    expect(order.indexOf('app-fills-low'), lessThan(order.indexOf(fogLayerId)));
    expect(
      order.indexOf('app-fills-high'),
      greaterThan(order.indexOf(fogLayerId)),
    );
  });

  // 구역 밖을 어둡게 덮는 다각형은 구역 자리에 구멍이 나 있어야 한다
  test('outside_dim_keeps_the_zone_open_when_polygon_has_a_hole', () {
    const outer = [LatLng(37, 127), LatLng(38, 127), LatLng(38, 128)];
    const hole = [
      LatLng(37.5, 127.2),
      LatLng(37.6, 127.2),
      LatLng(37.6, 127.3),
    ];
    final sources = overlaySources(
      polygons: {
        const Polygon(
          polygonId: PolygonId('dim'),
          points: outer,
          holes: [hole],
        ),
      },
      iconId: (_) => '',
    );

    // GeoJSON은 [경도, 위도] 순서이고 고리의 처음과 끝이 같아야 한다
    expect(features(sources, 'app-fills-low').single['geometry'], {
      'type': 'Polygon',
      'coordinates': [
        [
          [127, 37],
          [127, 38],
          [128, 38],
          [127, 37],
        ],
        [
          [127.2, 37.5],
          [127.2, 37.6],
          [127.3, 37.6],
          [127.2, 37.5],
        ],
      ],
    });
  });

  // 자기장이 줄어들 다음 경계는 점선, 좌표 격자는 실선이다
  test('next_zone_line_is_dashed_when_grid_lines_are_solid', () {
    final sources = overlaySources(
      polylines: {
        Polyline(
          polylineId: const PolylineId('shrink_next'),
          points: const [school, LatLng(37.551, 127.074)],
          width: 3,
          color: const Color(0x80FF0000),
          patterns: [PatternItem.dash(12), PatternItem.gap(8)],
        ),
        const Polyline(
          polylineId: PolylineId('grid_0'),
          points: [school, LatLng(37.552, 127.0736)],
          width: 1,
        ),
      },
      iconId: (_) => '',
    );
    final [dashed, solid] = features(sources, 'app-lines-low');

    expect(dashed['properties'], {
      'color': 'rgba(255,0,0,0.502)',
      'width': 3,
      'z': 0,
      'dash': true,
    });
    expect((solid['properties'] as Map).containsKey('dash'), isFalse);
  });

  // 게임 중 위성으로 바꾸면 Mapbox가 얹어 둔 도형을 모두 지운다 — 구역이 다시 그려져야 한다
  testWidgets('zone_is_drawn_again_when_map_switches_to_satellite', (
    tester,
  ) async {
    final mapbox = useFakeMapbox();
    Widget map(String style) => Localizations(
      locale: const Locale('ko'),
      delegates: const [DefaultWidgetsLocalizations.delegate],
      child: AppMap(
        initialCameraPosition: const CameraPosition(target: school, zoom: 16),
        style: style,
        circles: {
          const Circle(circleId: CircleId('play'), center: school, radius: 300),
        },
      ),
    );
    await tester.pumpWidget(map('light'));
    await tester.pump(const Duration(milliseconds: 200));
    expect(mapbox.single.style.features('app-fills-low'), hasLength(1));

    await tester.pumpWidget(map('satellite'));
    await tester.pump(const Duration(milliseconds: 200));

    expect(mapbox.single.styleUri, 'satellite');
    expect(mapbox.single.style.features('app-fills-low'), hasLength(1));
  });

  // 신호가 끊긴 골목에서 위성을 누르면 연결될 때까지 이전 지도가 남는다 — 그 위에서도 줄어드는 구역이 보여야 한다
  testWidgets('shrinking_zone_keeps_updating_when_satellite_cannot_load', (
    tester,
  ) async {
    final mapbox = useFakeMapbox();
    Widget map(String style, {required int zones}) => Localizations(
      locale: const Locale('ko'),
      delegates: const [DefaultWidgetsLocalizations.delegate],
      child: AppMap(
        initialCameraPosition: const CameraPosition(target: school, zoom: 16),
        style: style,
        circles: {
          for (var i = 0; i < zones; i++)
            Circle(circleId: CircleId('zone$i'), center: school, radius: 300),
        },
      ),
    );
    await tester.pumpWidget(map('light', zones: 1));
    await tester.pump(const Duration(milliseconds: 200));

    final offline = mapbox.single.styleLoadGate = Completer<void>();
    await tester.pumpWidget(map('satellite', zones: 1));
    await tester.pumpWidget(map('satellite', zones: 2));
    await tester.pump(const Duration(milliseconds: 200));
    expect(mapbox.single.styleUri, 'light');
    expect(mapbox.single.style.features('app-fills-low'), hasLength(2));

    // 연결이 돌아오면 위성 위에 다시 그려진다
    offline.complete();
    await tester.pump(const Duration(milliseconds: 200));
    expect(mapbox.single.styleUri, 'satellite');
    expect(mapbox.single.style.features('app-fills-low'), hasLength(2));
  });

  // 경찰 지도에 보이는 산책로·장소·역은 도둑에게도 보여야 한다. 퇴근길 대로가 막히면 길이 빨갛게 칠해져 빨간 발자국·감옥 표시와 섞인다
  testWidgets(
    'robber_map_shows_paths_places_and_stations_but_no_traffic_when_opened',
    (tester) async {
      final mapbox = useFakeMapbox();
      await tester.pumpWidget(
        Localizations(
          locale: const Locale('ko'),
          delegates: const [DefaultWidgetsLocalizations.delegate],
          child: AppMap(
            initialCameraPosition: const CameraPosition(
              target: school,
              zoom: 16,
            ),
            style: MapStyles.dark,
            circles: {
              const Circle(
                circleId: CircleId('play'),
                center: school,
                radius: 300,
              ),
            },
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 200));

      final style = mapbox.single.style;
      expect(
        style.layers.keys,
        containsAll(['app-footpaths', 'app-poi', 'app-transit']),
      );
      expect(style.layers.keys, isNot(contains('poi-label'))); // 이름이 두 번 겹치지 않게
      expect(
        [
          ...style.layers.keys,
          ...style.sources.keys,
        ].where((id) => id.contains('traffic') || id.contains('incident')),
        isEmpty,
      );
      expect(style.features('app-fills-low'), hasLength(1));
    },
  );

  // iPhone에서 어린이대공원역이 "Children's Grand Park"로 나왔다 (경찰·도둑·위성 지도 모두)
  for (final style in [MapStyles.light, MapStyles.dark, MapStyles.satellite]) {
    testWidgets(
      'station_name_is_korean_when_app_is_korean (${style.split('/').last})',
      (tester) async {
        final mapbox = useFakeMapbox();
        await tester.pumpWidget(
          Localizations(
            locale: const Locale('ko'),
            delegates: const [DefaultWidgetsLocalizations.delegate],
            child: AppMap(
              initialCameraPosition: const CameraPosition(
                target: school,
                zoom: 16,
              ),
              style: style,
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 200));

        final layers = mapbox.single.style.layers;
        final station = layers['transit-label'] ?? layers['app-transit']!;
        final name = jsonEncode((station['layout'] as Map)['text-field']);
        expect(name, contains('name_ko'));
        expect(name, isNot(contains('name_en')));
      },
    );
  }

  // 앱의 줌 16은 Mapbox 줌 15와 같은 축척이다
  testWidgets('map_opens_at_the_same_scale_as_before_when_app_zoom_is_16', (
    tester,
  ) async {
    final mapbox = useFakeMapbox();
    await tester.pumpWidget(
      Localizations(
        locale: const Locale('ko'),
        delegates: const [DefaultWidgetsLocalizations.delegate],
        child: const AppMap(
          initialCameraPosition: CameraPosition(target: school, zoom: 16),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 200));
    expect(mapbox.single.zoom, 15);
  });

  // 구역 밖으로 지도를 끌면 가장자리로 돌아오고, 안에서는 끈 자리에 그대로 있다.
  // Mapbox에 범위를 넘기면 화면 전체를 가둬 구역이 한눈에 안 보이므로 넘기지 않는다
  testWidgets('map_returns_to_zone_edge_when_dragged_outside', (tester) async {
    final mapbox = useFakeMapbox();
    await tester.pumpWidget(
      Localizations(
        locale: const Locale('ko'),
        delegates: const [DefaultWidgetsLocalizations.delegate],
        child: AppMap(
          initialCameraPosition: const CameraPosition(target: school, zoom: 16),
          cameraTargetBounds: CameraTargetBounds(
            LatLngBounds(
              southwest: const LatLng(37.547, 127.070),
              northeast: const LatLng(37.553, 127.077),
            ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 200));
    final map = mapbox.single;
    expect(map.bounds!.bounds, isNull);

    const inside = LatLng(37.552, 127.076);
    map.userMovesTo(inside);
    await tester.pump(const Duration(milliseconds: 400));
    expect(map.center, inside);

    map.userMovesTo(const LatLng(37.560, 127.075));
    await tester.pump(const Duration(milliseconds: 400));
    expect(map.center.latitude, closeTo(37.553, 1e-9));
    expect(map.center.longitude, closeTo(127.075, 1e-9));
  });
}
