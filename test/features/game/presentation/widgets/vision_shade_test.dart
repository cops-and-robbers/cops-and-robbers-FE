import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:cops_and_robbers/features/game/domain/entities/area_shape.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/vision_shade.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

/// 좀비 모드 시야 안개 (#759) — 안개는 구역 모양 안에만 깔리고, 내 시야만 구멍으로 뚫린다.
void main() {
  const me = LatLng(37.5600, 126.9970); // 을지로 근처, 시안 캡처 자리

  double metersFrom(LatLng a, LatLng b) => Geolocator.distanceBetween(
    a.latitude,
    a.longitude,
    b.latitude,
    b.longitude,
  );

  test('approximate_circle_keeps_every_point_at_the_radius', () {
    final points = approximateCircle(me, 300);
    final worst = points
        .map((p) => (metersFrom(me, p) - 300).abs())
        .reduce(math.max);
    expect(worst, lessThan(1.5));
  });
  group('구역 안 안개 그림 입력 (#759)', () {
    // 반경 300m 원 구역(을지로)에서 생존자 시야 60m
    const zoneCenter = GeoPoint(latitude: 37.5600, longitude: 126.9970);
    const zone = AreaShape.circle(center: zoneCenter, radiusInMeters: 300);
    const center = LatLng(37.5600, 126.9970);

    LatLng east(LatLng p, double m) => LatLng(
      p.latitude,
      p.longitude +
          (m / 6371000) *
              (180 / math.pi) /
              math.cos(p.latitude * math.pi / 180),
    );
    LatLng north(LatLng p, double m) =>
        LatLng(p.latitude + (m / 6371000) * (180 / math.pi), p.longitude);
    GeoPoint geo(LatLng p) =>
        GeoPoint(latitude: p.latitude, longitude: p.longitude);

    // 가로 400m × 세로 200m 직사각형 구역(운동장)
    final rect400x200 = AreaShape.polygon(
      points: [
        geo(north(east(center, -200), 100)),
        geo(north(east(center, 200), 100)),
        geo(north(east(center, 200), -100)),
        geo(north(east(center, -200), -100)),
      ],
    );

    // 구역 한가운데 서 있는 생존자 — 그림은 구역 300m를 딱 감싸고 구멍은 그림 한가운데
    test(
      'fog_picture_wraps_the_300m_playground_when_i_stand_at_its_center',
      () {
        final s = fogSpec(
          zone: zone,
          me: center,
          radiusMeters: 60,
          isDark: false,
        )!;
        expect(
          metersFrom(
            center,
            LatLng(center.latitude, s.bounds.northeast.longitude),
          ),
          closeTo(300, 1),
        );
        expect(
          metersFrom(
            center,
            LatLng(s.bounds.northeast.latitude, center.longitude),
          ),
          closeTo(300, 1),
        );
        // 60m ÷ 600m × 512px
        expect((s.holeX, s.holeY, s.holeRadius), (256, 256, 51));
      },
    );

    // 동쪽으로 150m 걸어갔다 — 그림은 구역에 그대로 있고 구멍만 오른쪽으로 간다
    test(
      'fog_picture_stays_on_playground_and_hole_moves_when_i_walk_150m_east',
      () {
        final a = fogSpec(
          zone: zone,
          me: center,
          radiusMeters: 60,
          isDark: false,
        )!;
        final b = fogSpec(
          zone: zone,
          me: east(center, 150),
          radiusMeters: 60,
          isDark: false,
        )!;
        expect(b.bounds, a.bounds);
        expect((b.holeX, b.holeY), (384, 256));
      },
    );

    // 가만히 서 있어도 GPS는 0.3m쯤 흔들린다 — 같은 그림이라 다시 굽지 않는다
    test('fog_input_is_unchanged_when_gps_jitters_30cm', () {
      final a = fogSpec(
        zone: zone,
        me: center,
        radiusMeters: 60,
        isDark: false,
      );
      final b = fogSpec(
        zone: zone,
        me: east(center, 0.3),
        radiusMeters: 60,
        isDark: false,
      );
      expect(b, a);
    });

    // 구역 밖 100m로 나간 생존자 — 구멍 중심이 그림 밖이다
    test(
      'fog_hole_falls_outside_the_picture_when_i_am_100m_outside_the_playground',
      () {
        final s = fogSpec(
          zone: zone,
          me: east(center, 400),
          radiusMeters: 60,
          isDark: false,
        )!;
        expect(s.holeX, greaterThan(fogTexturePx + s.holeRadius));
      },
    );

    // 가로 400m × 세로 200m 운동장 — 그림은 긴 변에 맞춘 400m 정사각형
    test(
      'fog_picture_is_a_400m_square_when_playground_is_a_400x200m_rectangle',
      () {
        final s = fogSpec(
          zone: rect400x200,
          me: center,
          radiusMeters: 60,
          isDark: false,
        )!;
        final c = LatLng(
          (s.bounds.northeast.latitude + s.bounds.southwest.latitude) / 2,
          (s.bounds.northeast.longitude + s.bounds.southwest.longitude) / 2,
        );
        expect(
          metersFrom(c, LatLng(c.latitude, s.bounds.northeast.longitude)),
          closeTo(200, 1),
        );
        expect(
          metersFrom(c, LatLng(s.bounds.northeast.latitude, c.longitude)),
          closeTo(200, 1),
        );
      },
    );

    // 감염돼 좀비(다크)가 됐다 — 같은 자리여도 다른 그림이다
    test('fog_input_differs_when_theme_turns_dark_after_infection', () {
      final light = fogSpec(
        zone: zone,
        me: center,
        radiusMeters: 60,
        isDark: false,
      );
      final dark = fogSpec(
        zone: zone,
        me: center,
        radiusMeters: 60,
        isDark: true,
      );
      expect(dark, isNot(light));
    });

    group('안개 그림 굽기', () {
      late ui.Image pattern;
      setUpAll(() async {
        TestWidgetsFlutterBinding.ensureInitialized();
        pattern = await paintFogPattern(isDark: false);
      });

      Future<int> alphaAt(ui.Image img, int x, int y) async {
        final data = (await img.toByteData(
          format: ui.ImageByteFormat.rawRgba,
        ))!;
        return data.getUint8((y * img.width + x) * 4 + 3);
      }

      Future<ui.Image> fogFor(AreaShape z, LatLng me) => renderFog(
        fogSpec(zone: z, me: me, radiusMeters: 60, isDark: false)!,
        pattern,
      );

      // 원 구역 한가운데 선 생존자(시야 60m)
      test(
        'fog_is_clear_in_my_sight_and_covers_the_rest_of_the_round_playground',
        () async {
          final img = await fogFor(zone, center);
          expect(await alphaAt(img, 256, 256), 0); // 내 자리: 뚫림
          expect(
            await alphaAt(img, 100, 256),
            greaterThan(0),
          ); // 구역 안, 시야 밖: 안개
          expect(await alphaAt(img, 5, 5), 0); // 정사각형 모서리 = 구역 밖: 투명
        },
      );

      // 구역 경계 20m 안쪽에 선 생존자(시야 60m) — 시야 원이 경계 밖으로 나간다
      test(
        'fog_never_appears_outside_the_playground_when_my_sight_crosses_its_edge',
        () async {
          final img = await fogFor(zone, east(center, 280)); // 구멍 중심 (495,256)
          expect(await alphaAt(img, 495, 256), 0);
          // 구역 원 밖(중심에서 260px, 반경 256px), 구멍 경계(64px)보다 멀다
          expect(await alphaAt(img, 505, 180), 0);
          expect(await alphaAt(img, 420, 140), greaterThan(0)); // 구역 안 시야 밖은 안개
        },
      );

      // 구역 밖 100m로 나간 생존자 — 구멍 없이 구역 전체가 안개
      test('fog_covers_the_whole_playground_when_i_am_outside_it', () async {
        final img = await fogFor(zone, east(center, 400));
        expect(await alphaAt(img, 256, 256), greaterThan(0));
        expect(await alphaAt(img, 460, 256), greaterThan(0));
      });

      // 가로로 긴 400×200m 운동장 — 그림 위쪽 띠(구역 밖)는 투명
      test(
        'fog_follows_the_rectangle_shape_when_playground_is_400x200m',
        () async {
          final img = await fogFor(rect400x200, east(center, 150));
          expect(await alphaAt(img, 256, 40), 0); // 운동장 위 바깥
          expect(await alphaAt(img, 100, 256), greaterThan(0)); // 운동장 안
        },
      );

      // 지도에 넘길 수 있는 PNG가 나온다
      test('baked_fog_is_a_png_of_the_texture_size', () async {
        final png = await bakeFog(
          fogSpec(zone: zone, me: center, radiusMeters: 60, isDark: false)!,
          pattern,
        );
        expect(png.sublist(0, 8), [137, 80, 78, 71, 13, 10, 26, 10]);
        final frame = await (await ui.instantiateImageCodec(
          png,
        )).getNextFrame();
        expect(
          (frame.image.width, frame.image.height),
          (fogTexturePx, fogTexturePx),
        );
      });

      // 경계 20m 안쪽에 선 생존자 — 지도에 깔리는 PNG가 구운 그림과 같아야 구멍·구역 경계가 그대로 보인다
      test(
        'baked_fog_png_shows_the_same_picture_as_the_rendered_fog',
        () async {
          final spec = fogSpec(
            zone: zone,
            me: east(center, 280),
            radiusMeters: 60,
            isDark: false,
          )!;
          Future<Uint8List> pixels(ui.Image img) async => (await img.toByteData(
            format: ui.ImageByteFormat.rawRgba,
          ))!.buffer.asUint8List();
          final want = await pixels(await renderFog(spec, pattern));
          final frame = await (await ui.instantiateImageCodec(
            await bakeFog(spec, pattern),
          )).getNextFrame();
          final got = await pixels(frame.image);
          var worst = 0;
          for (var i = 0; i < want.length; i++) {
            worst = math.max(worst, (want[i] - got[i]).abs());
          }
          expect(want.any((b) => b != 0), isTrue); // 빈 그림끼리 비교한 게 아니다
          expect(worst, lessThanOrEqualTo(2)); // 알파 곱셈 반올림 오차만 허용
        },
      );
    });

    // 구역 정보가 비정상(반경 0, 점 2개) — 안개를 만들지 않는다
    test('fog_input_is_absent_when_playground_has_no_area', () {
      expect(
        fogSpec(
          zone: const AreaShape.circle(center: zoneCenter, radiusInMeters: 0),
          me: center,
          radiusMeters: 60,
          isDark: false,
        ),
        isNull,
      );
      expect(
        fogSpec(
          zone: const AreaShape.polygon(points: [zoneCenter, zoneCenter]),
          me: center,
          radiusMeters: 60,
          isDark: false,
        ),
        isNull,
      );
    });
  });
}
