import 'package:cops_and_robbers/features/game/presentation/widgets/google_map_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:cops_and_robbers/core/widgets/map/app_map.dart';

import '../../../session/presentation/pages/creation_flow_fakes.dart';
import '../../../../helpers/fake_mapbox.dart';

void main() {
  testWidgets('next_shrink_boundary_line_reaches_the_map', (tester) async {
    final oldLocation = GeolocatorPlatform.instance;
    final mapbox = useFakeMapbox();
    GeolocatorPlatform.instance = FakeLocation();
    addTearDown(() {
      GeolocatorPlatform.instance = oldLocation;
    });

    final key = GlobalKey<GoogleMapViewState>();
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

    key.currentState!.updateBoundaryPolylines({
      const Polyline(
        polylineId: PolylineId('shrink_next'),
        points: [LatLng(37.55, 127.07), LatLng(37.56, 127.07)],
      ),
    });
    await tester.pumpAndSettle();

    expect(mapbox.single.style.features('app-lines-low').single['geometry'], {
      'type': 'LineString',
      'coordinates': [
        [127.07, 37.55],
        [127.07, 37.56],
      ],
    });
  });
}
