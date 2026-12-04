import 'package:cops_and_robbers/features/game/presentation/widgets/google_map_view.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/vision_shade.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
// ignore: depend_on_referenced_packages
import 'package:google_maps_flutter_platform_interface/google_maps_flutter_platform_interface.dart';

import '../../../session/presentation/pages/creation_flow_fakes.dart';

/// 좀비 모드 시야 안개 (#754) — google_map_boundary_test.dart와 같은 방식으로 지도를 띄운다.
void main() {
  final key = GlobalKey<GoogleMapViewState>();

  Future<void> pumpMap(WidgetTester tester) async {
    final oldLocation = GeolocatorPlatform.instance;
    final oldMap = GoogleMapsFlutterPlatform.instance;
    GeolocatorPlatform.instance = FakeLocation();
    GoogleMapsFlutterPlatform.instance = FakeMap();
    addTearDown(() {
      GeolocatorPlatform.instance = oldLocation;
      GoogleMapsFlutterPlatform.instance = oldMap;
    });
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) => MaterialApp(
          home: GoogleMapView(
            key: key,
            initialTarget: const LatLng(37.55, 127.07),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  GoogleMapViewState mapState(WidgetTester tester) => key.currentState!;
  GoogleMap googleMap(WidgetTester tester) =>
      tester.widget<GoogleMap>(find.byType(GoogleMap));

  Iterable<Polygon> fog(WidgetTester tester) => googleMap(
    tester,
  ).polygons.where((p) => p.polygonId.value == 'vision_fog_outer');

  // 생존자 시야 100m — 안개는 내 둘레 100m 밖에만 깔리고, 선(원)은 그리지 않는다
  testWidgets(
    'vision_fog_opens_100m_around_me_without_a_ring_when_survivor_sight_is_100m',
    (tester) async {
      await pumpMap(tester);
      mapState(tester).updateVisionCircle(
        center: const LatLng(37.55, 127.07),
        radiusMeters: 100,
      );
      await tester.pump();
      final corner = fog(tester).single.holes.single.first;
      final halfWidth = Geolocator.distanceBetween(
        37.55,
        127.07,
        37.55,
        corner.longitude,
      );
      expect(halfWidth * fogHoleFraction, closeTo(100, 1));
      expect(
        googleMap(tester).circles.where((c) => c.circleId.value == 'vision'),
        isEmpty,
      );
    },
  );

  testWidgets('vision_fog_disappears_when_sight_becomes_unlimited', (
    tester,
  ) async {
    await pumpMap(tester);
    mapState(tester).updateVisionCircle(
      center: const LatLng(37.55, 127.07),
      radiusMeters: 100,
    );
    await tester.pump();
    expect(fog(tester), hasLength(1));
    mapState(tester).updateVisionCircle(
      center: const LatLng(37.55, 127.07),
      radiusMeters: null,
    );
    await tester.pump();
    expect(fog(tester), isEmpty);
  });
}
