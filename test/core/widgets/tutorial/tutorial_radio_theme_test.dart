import 'package:cops_and_robbers/core/constants/app_colors.dart';
import 'package:cops_and_robbers/core/widgets/tutorial/tutorial_stage.dart';
import 'package:cops_and_robbers/core/widgets/tutorial/tutorial_team_overlays.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

/// 튜토리얼 무전 장면의 버튼·알약은 게임 화면(RadioPttButton·RadioSpeakerPill)과 같은 색이어야 한다.
void main() {
  /// 동료가 무전 중이고 내 버튼은 쉬는 순간(장면 끝)의 무전 버튼·알약을 띄운다
  Future<void> pumpRadio(WidgetTester tester, {required bool dark}) async {
    final stage = TutorialStage()..dark = dark;
    stage.q['radio'] = 1;
    stage.q['pill'] = 1;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('ko'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: ScreenUtilInit(
          designSize: const Size(393, 852),
          builder: (context, _) => Stack(
            children: TutorialTeamOverlays.aboveMenu(
              stage,
              AppLocalizations.of(context),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  List<Color?> boxColors(WidgetTester tester) => [
    for (final c in tester.widgetList<Container>(find.byType(Container)))
      if (c.decoration case final BoxDecoration d
          when d.shape == BoxShape.rectangle)
        d.color,
  ];

  ColorFilter? buttonMic(WidgetTester tester) => tester
      .widgetList<SvgPicture>(find.byType(SvgPicture))
      .firstWhere((s) => s.width == 32)
      .colorFilter;

  // 좀비 모드 튜토리얼 — 좀비(다크) 화면이라 검정 버튼 + 초록 마이크, 초록 알약 + 검정 글자
  testWidgets('radio_button_and_pill_follow_dark_theme_in_zombie_tutorial', (
    tester,
  ) async {
    await pumpRadio(tester, dark: true);
    expect(boxColors(tester), [AppColors.black, AppColors.green]);
    expect(
      buttonMic(tester),
      const ColorFilter.mode(AppColors.green, BlendMode.srcIn),
    );
    final label = tester.widget<Text>(find.textContaining('무전 중'));
    expect(label.style!.color, AppColors.black);
  });

  // 경찰과 도둑 튜토리얼 — 경찰(라이트)은 흰 버튼 + 파란 마이크, 파란 알약 + 흰 글자 그대로
  testWidgets('radio_button_and_pill_stay_light_in_cops_and_robbers_tutorial', (
    tester,
  ) async {
    await pumpRadio(tester, dark: false);
    expect(boxColors(tester), [AppColors.white, AppColors.blue]);
    expect(
      buttonMic(tester),
      const ColorFilter.mode(AppColors.blue, BlendMode.srcIn),
    );
    final label = tester.widget<Text>(find.textContaining('무전 중'));
    expect(label.style!.color, AppColors.white);
  });
}
