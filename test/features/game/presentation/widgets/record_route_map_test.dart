import 'package:cops_and_robbers/core/constants/app_colors.dart';
import 'package:cops_and_robbers/features/game/data/models/game_area_model.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/record_route_map.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cops_and_robbers/core/widgets/map/app_map.dart';

void main() {
  testWidgets('does_not_wrap_the_map_in_a_rounded_clip_when_route_exists', (
    tester,
  ) async {
    // 운동장을 78m 걸은 판: 지도가 뜬다. Flutter 3.47 iOS 엔진은 둥글게 자른
    // 플랫폼 뷰 뒤에 그리는 것까지 그 모양으로 잘라, 게임 지도 위에 뜨는 결과
    // 창에서 통계와 버튼이 사라진다 (#780). 이 버그는 위젯 테스트로 그릴 수
    // 없어서 원인 구조가 되돌아오는지만 막는다.
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(393, 852),
        builder: (_, _) => const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: RecordRouteMap(
            route: [
              LatLngModel(latitude: 37.5502, longitude: 127.0736),
              LatLngModel(latitude: 37.5508, longitude: 127.0739),
            ],
            markerPoints: [],
            lineColor: AppColors.blue,
            isDarkMode: false,
            cardColor: AppColors.white,
          ),
        ),
      ),
    );

    // 지도가 만들어진 뒤 0.15초 뒤에 경로 전체로 카메라를 맞춘다
    await tester.pump(const Duration(milliseconds: 150));

    expect(find.byType(AppMap), findsOneWidget);
    for (final clip in [ClipRRect, ClipRSuperellipse, ClipOval, ClipPath]) {
      expect(
        find.ancestor(of: find.byType(AppMap), matching: find.byType(clip)),
        findsNothing,
        reason: '$clip',
      );
    }
  });
}
