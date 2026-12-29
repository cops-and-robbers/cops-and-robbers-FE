import 'dart:async';

import 'package:cops_and_robbers/features/game/presentation/widgets/google_map_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:cops_and_robbers/core/widgets/map/app_map.dart';

import '../../../../helpers/fake_mapbox.dart';

class _Location extends GeolocatorPlatform {
  final requests = <Completer<Position>>[];
  Position? immediatePosition;

  @override
  Future<Position> getCurrentPosition({LocationSettings? locationSettings}) {
    final request = Completer<Position>();
    if (immediatePosition case final position?) request.complete(position);
    requests.add(request);
    return request.future;
  }

  @override
  Future<Position?> getLastKnownPosition({
    bool forceLocationManager = false,
  }) async => null;
}

Position _position(double latitude, double longitude) => Position(
  latitude: latitude,
  longitude: longitude,
  timestamp: DateTime(2026, 9, 25),
  accuracy: 3,
  altitude: 0,
  altitudeAccuracy: 0,
  heading: 0,
  headingAccuracy: 0,
  speed: 0,
  speedAccuracy: 0,
);

void main() {
  late _Location location;
  late FakeMapbox mapbox;

  setUp(() {
    final previousLocation = GeolocatorPlatform.instance;
    location = _Location();
    mapbox = useFakeMapbox();
    GeolocatorPlatform.instance = location;
    addTearDown(() {
      GeolocatorPlatform.instance = previousLocation;
    });
  });

  testWidgets('waits_for_a_real_location_before_creating_the_first_map', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: GoogleMapView()));
    await tester.pump();
    expect(find.byType(AppMap), findsNothing);
    expect(mapbox.maps, isEmpty);

    location.requests.single.complete(_position(37.5665, 126.9780));
    await tester.pump();
    await tester.pump();
    expect(mapbox.single.cameraTargets.first, const LatLng(37.5665, 126.9780));
    expect(mapbox.single.cameraTargets, [const LatLng(37.5665, 126.9780)]);
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
    expect(tester.takeException(), isNull);
  });

  Future<void> mount(
    WidgetTester tester, {
    LatLng? center,
    GlobalKey<GoogleMapViewState>? key,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: GoogleMapView(
          key: key,
          initialTarget: center,
          onCameraMoveStarted: () {},
        ),
      ),
    );
    await tester.pump();
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
    });
  }

  testWidgets('immediate_gps_creates_the_map_at_the_current_location', (
    tester,
  ) async {
    location.immediatePosition = _position(35.1796, 129.0756);
    await mount(tester);
    expect(mapbox.single.cameraTargets.first, const LatLng(35.1796, 129.0756));
    expect(mapbox.single.cameraTargets, [const LatLng(35.1796, 129.0756)]);
  });

  testWidgets(
    'late_startup_gps_keeps_the_game_area_and_manual_camera_position',
    (tester) async {
      await mount(tester, center: const LatLng(37.5665, 126.9780));
      expect(
        mapbox.single.cameraTargets.first,
        const LatLng(37.5665, 126.9780),
      );
      // Native gesture has moved the viewport while the initial GPS is pending.
      mapbox.single.userMovesTo(const LatLng(37.567, 126.979));
      await tester.pump();
      location.requests.single.complete(_position(35.1796, 129.0756));
      await tester.pump();
      expect(mapbox.single.cameraTargets.last, const LatLng(37.567, 126.979));
      expect(mapbox.maps, hasLength(1));
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('failed_gps_keeps_the_game_area_and_current_location_can_retry', (
    tester,
  ) async {
    final key = GlobalKey<GoogleMapViewState>();
    await mount(tester, key: key, center: const LatLng(37.5665, 126.9780));
    location.requests.single.completeError(
      const PermissionDeniedException('denied'),
    );
    await tester.pump();
    expect(mapbox.single.cameraTargets, [const LatLng(37.5665, 126.9780)]);
    final retry = key.currentState!.moveCameraToCurrentLocation();
    location.requests.last.complete(_position(37.5668, 126.9785));
    await tester.pump();
    await retry;
    expect(mapbox.single.cameraTargets.last, const LatLng(37.5668, 126.9785));
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'current_location_retry_initializes_map_when_both_sources_are_unavailable',
    (tester) async {
      final key = GlobalKey<GoogleMapViewState>();
      await mount(tester, key: key);
      location.requests.single.completeError(
        const LocationServiceDisabledException(),
      );
      await tester.pump();
      expect(find.byType(AppMap), findsNothing);
      final retry = key.currentState!.moveCameraToCurrentLocation();
      location.requests.last.complete(_position(37.5668, 126.9785));
      await tester.pump();
      await tester.pump();
      await retry;
      expect(
        mapbox.single.cameraTargets.first,
        const LatLng(37.5668, 126.9785),
      );
      expect(tester.takeException(), isNull);
    },
  );

  for (final initialCompletesFirst in [true, false]) {
    testWidgets(
      'manual_location_supersedes_pending_startup_request_initialFirst_$initialCompletesFirst',
      (tester) async {
        final key = GlobalKey<GoogleMapViewState>();
        await mount(tester, key: key);
        final initial = location.requests.single;
        final retry = key.currentState!.moveCameraToCurrentLocation();
        if (initialCompletesFirst) {
          initial.complete(_position(35.1796, 129.0756));
          await tester.pump();
          expect(find.byType(AppMap), findsNothing);
        }
        location.requests.last.complete(_position(37.5668, 126.9785));
        await tester.pump();
        await tester.pump();
        await retry;
        if (!initialCompletesFirst) {
          initial.complete(_position(35.1796, 129.0756));
          await tester.pump();
        }
        expect(
          mapbox.single.cameraTargets.first,
          const LatLng(37.5668, 126.9785),
        );
        expect(mapbox.single.cameraTargets, [const LatLng(37.5668, 126.9785)]);
        expect(tester.takeException(), isNull);
      },
    );
  }

  for (final fails in [false, true]) {
    testWidgets(
      'removed_map_ignores_pending_location_${fails ? "failure" : "success"}',
      (tester) async {
        await mount(tester);
        await tester.pumpWidget(const SizedBox());
        if (fails) {
          location.requests.single.completeError(
            const LocationServiceDisabledException(),
          );
        } else {
          location.requests.single.complete(_position(35.1796, 129.0756));
        }
        await tester.pump();
        expect(mapbox.maps, isEmpty);
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets('current_location_waits_for_native_map_creation', (tester) async {
    mapbox.creationGate = Completer<void>();
    final key = GlobalKey<GoogleMapViewState>();
    await mount(tester, key: key, center: const LatLng(37.5665, 126.9780));
    final retry = key.currentState!.moveCameraToCurrentLocation();
    location.requests.last.complete(_position(37.5668, 126.9785));
    await tester.pump();
    await retry;
    expect(mapbox.single.cameraTargets, [const LatLng(37.5665, 126.9780)]);

    mapbox.creationGate!.complete();
    await tester.pump();
    location.requests.first.complete(_position(35.1796, 129.0756));
    await tester.pump();
    expect(mapbox.single.cameraTargets.last, const LatLng(37.5668, 126.9785));
    expect(tester.takeException(), isNull);
  });

  testWidgets('native_camera_failure_reports_failure_without_moving', (
    tester,
  ) async {
    final key = GlobalKey<GoogleMapViewState>();
    await mount(tester, key: key, center: const LatLng(37.5665, 126.9780));
    mapbox.single.failCameraMove = true;
    final move = key.currentState!.moveCameraToCurrentLocation();
    location.requests.last.complete(_position(37.5668, 126.9785));
    await tester.pump();
    expect(await move, LocationCameraResult.failed);
    expect(mapbox.single.cameraTargets, [const LatLng(37.5665, 126.9780)]);
    location.requests.first.complete(_position(35.1796, 129.0756));
    await tester.pump();
    expect(tester.takeException(), isNull);
  });
}
