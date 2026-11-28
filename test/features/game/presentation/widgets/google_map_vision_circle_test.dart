import 'package:cops_and_robbers/features/game/presentation/widgets/google_map_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
// ignore: depend_on_referenced_packages
import 'package:google_maps_flutter_platform_interface/google_maps_flutter_platform_interface.dart';

import '../../../session/presentation/pages/creation_flow_fakes.dart';

/// 좀비 모드 시야 원 — google_map_boundary_test.dart와 같은 방식으로 지도를 띄운다.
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

  testWidgets(
    'vision_circle_is_drawn_at_100m_around_me_when_survivor_sight_is_100m',
    (tester) async {
      await pumpMap(tester);
      mapState(tester).updateVisionCircle(
        center: const LatLng(37.55, 127.07),
        radiusMeters: 100,
      );
      await tester.pump();
      final circle = googleMap(
        tester,
      ).circles.singleWhere((c) => c.circleId.value == 'vision');
      expect(
        (circle.center, circle.radius),
        (const LatLng(37.55, 127.07), 100),
      );
    },
  );

  testWidgets('vision_circle_disappears_when_sight_becomes_unlimited', (
    tester,
  ) async {
    await pumpMap(tester);
    mapState(tester).updateVisionCircle(
      center: const LatLng(37.55, 127.07),
      radiusMeters: 100,
    );
    mapState(tester).updateVisionCircle(
      center: const LatLng(37.55, 127.07),
      radiusMeters: null,
    );
    await tester.pump();
    expect(
      googleMap(tester).circles.where((c) => c.circleId.value == 'vision'),
      isEmpty,
    );
  });
}
