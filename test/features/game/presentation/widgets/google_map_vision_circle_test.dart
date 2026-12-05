import 'dart:math' as math;

import 'package:cops_and_robbers/features/game/domain/entities/area_shape.dart';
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

/// 좀비 모드 시야 안개 (#754, #759) — google_map_boundary_test.dart와 같은 방식으로 지도를 띄운다.
/// 안개는 구역을 감싸는 자리에 고정된 그림 한 장(GroundOverlay)이다.
void main() {
  final key = GlobalKey<GoogleMapViewState>();

  Future<void> pumpMap(WidgetTester tester, {bool isDarkMode = false}) async {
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
            isDarkMode: isDarkMode,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  GoogleMapViewState mapState(WidgetTester tester) => key.currentState!;
  GoogleMap googleMap(WidgetTester tester) =>
      tester.widget<GoogleMap>(find.byType(GoogleMap));

  const me = LatLng(37.55, 127.07);
  // 반경 300m 원 구역 한가운데
  AreaShape circleZone(double radius) => AreaShape.circle(
    center: const GeoPoint(latitude: 37.55, longitude: 127.07),
    radiusInMeters: radius,
  );
  final zone = circleZone(300);
  LatLng east(double m) => LatLng(
    me.latitude,
    me.longitude +
        (m / 6371000) * (180 / math.pi) / math.cos(me.latitude * math.pi / 180),
  );

  Set<GroundOverlay> fog(WidgetTester tester) =>
      googleMap(tester).groundOverlays;

  // 굽기는 실제 비동기 이미지 작업이다 — 실제 시간을 조금씩 흘리고 pump로 이어지는 단계를 돌린다
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; mapState(tester).fogJob != null; i++) {
      if (i > 200) fail('안개 굽기가 끝나지 않았다');
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 10)),
      );
      await tester.pump();
    }
  }

  // 생존자 시야 60m — 안개는 구역을 감싸는 자리에 깔리고, 바깥 단색·시야 원은 없다
  testWidgets('vision_fog_lies_on_the_playground_when_survivor_sight_is_60m', (
    tester,
  ) async {
    await pumpMap(tester);
    mapState(
      tester,
    ).updateVisionCircle(center: me, radiusMeters: 60, zone: zone);
    await settle(tester);
    expect(
      fog(tester).single.bounds,
      fogSpec(zone: zone, me: me, radiusMeters: 60, isDark: false)!.bounds,
    );
    expect(
      googleMap(
        tester,
      ).polygons.where((p) => p.polygonId.value == 'vision_fog_outer'),
      isEmpty,
    );
    expect(
      googleMap(tester).circles.where((c) => c.circleId.value == 'vision'),
      isEmpty,
    );
  });

  // 20m 걸었다 — 안개 자리는 그대로, 그림만 바뀐다
  testWidgets('vision_fog_stays_on_playground_and_redraws_when_i_walk_20m', (
    tester,
  ) async {
    await pumpMap(tester);
    mapState(
      tester,
    ).updateVisionCircle(center: me, radiusMeters: 60, zone: zone);
    await settle(tester);
    final before = fog(tester).single;
    mapState(
      tester,
    ).updateVisionCircle(center: east(20), radiusMeters: 60, zone: zone);
    await settle(tester);
    final after = fog(tester).single;
    expect(after.bounds, before.bounds);
    expect(identical(after.image, before.image), isFalse);
  });

  // 같은 자리에서 같은 값이 또 왔다(위치 공개 재전송) — 다시 굽지 않는다
  testWidgets('vision_fog_is_not_redrawn_when_the_same_sight_arrives_again', (
    tester,
  ) async {
    await pumpMap(tester);
    mapState(
      tester,
    ).updateVisionCircle(center: me, radiusMeters: 60, zone: zone);
    await settle(tester);
    mapState(
      tester,
    ).updateVisionCircle(center: me, radiusMeters: 60, zone: zone);
    expect(mapState(tester).fogJob, isNull);
  });

  // 구역이 300m→255m로 줄어드는 0.9초 동안 값이 연달아 온다 — 마지막 구역의 그림과 범위로 끝난다
  testWidgets(
    'vision_fog_ends_on_the_last_playground_when_it_shrinks_in_quick_steps',
    (tester) async {
      await pumpMap(tester);
      for (final r in const <double>[300, 290, 280, 270, 255]) {
        mapState(tester).updateVisionCircle(
          center: me,
          radiusMeters: 60 * r / 300,
          zone: circleZone(r),
        );
      }
      await settle(tester);
      expect(
        fog(tester).single.bounds,
        fogSpec(
          zone: circleZone(255),
          me: me,
          radiusMeters: 51,
          isDark: false,
        )!.bounds,
      );
    },
  );

  // 감염돼 좀비 화면(다크)으로 바뀌었다 — 다크 색으로 다시 그린 그림이 된다
  testWidgets('vision_fog_is_redrawn_when_screen_turns_dark_after_infection', (
    tester,
  ) async {
    await pumpMap(tester);
    mapState(
      tester,
    ).updateVisionCircle(center: me, radiusMeters: 60, zone: zone);
    await settle(tester);
    final light = fog(tester).single.image;
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) => MaterialApp(
          home: GoogleMapView(
            key: key,
            initialTarget: const LatLng(37.55, 127.07),
            isDarkMode: true,
          ),
        ),
      ),
    );
    await settle(tester);
    expect(identical(fog(tester).single.image, light), isFalse);
  });

  // 생존자가 절반 감염돼 생존자 시야가 구역 전체가 됐다 — 안개가 없다
  testWidgets('vision_fog_disappears_when_sight_becomes_unlimited', (
    tester,
  ) async {
    await pumpMap(tester);
    mapState(
      tester,
    ).updateVisionCircle(center: me, radiusMeters: 60, zone: zone);
    await settle(tester);
    expect(fog(tester), hasLength(1));
    mapState(
      tester,
    ).updateVisionCircle(center: me, radiusMeters: null, zone: zone);
    await tester.pump();
    expect(fog(tester), isEmpty);
  });

  // 안개가 깔린 뒤 서버 구역 값이 반경 0으로 잘못 왔다 — 예전 구역 그림을 남기지 않는다
  testWidgets('vision_fog_disappears_when_playground_turns_invalid', (
    tester,
  ) async {
    await pumpMap(tester);
    mapState(tester).updateVisionCircle(center: me, radiusMeters: 60, zone: zone);
    await settle(tester);
    expect(fog(tester), hasLength(1));
    mapState(
      tester,
    ).updateVisionCircle(center: me, radiusMeters: 60, zone: circleZone(0));
    await tester.pump();
    expect(fog(tester), isEmpty);
  });
}
