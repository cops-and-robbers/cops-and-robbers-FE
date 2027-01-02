import 'package:cops_and_robbers/features/session/domain/entities/wanted_settings.dart';
import 'package:cops_and_robbers/features/session/presentation/pages/wanted_rules_page.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

import 'creation_flow_fakes.dart';

Future<void> _open(WidgetTester tester, WantedRulesPage page) async {
  tester.view.physicalSize = const Size(375, 812);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(393, 852),
      builder: (_, _) => MaterialApp(
        locale: const Locale('ko'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () =>
                  Navigator.of(context)
                      .push(MaterialPageRoute<void>(builder: (_) => page)),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(loadAppFonts);

  testWidgets('rules_show_this_rooms_values_when_settings_are_known', (
    tester,
  ) async {
    await _open(
      tester,
      const WantedRulesPage(
        maxParticipants: 12,
        settings: WantedSettings(
          rounds: 5,
          roundSeconds: 240,
          headStartSeconds: 90,
          revealIntervalSeconds: 30,
        ),
      ),
    );

    expect(find.text('굵은 글씨는 이 방의 값이에요'), findsOneWidget);
    for (final value in ['12명', '5판', '4분', '1분 30초', '30초마다']) {
      expect(find.text(value), findsOneWidget, reason: value);
    }
    // 지도에 이미 보이는 값이라 방 설정을 알 때는 반지름을 싣지 않는다
    expect(find.text('구역 반지름'), findsNothing);
  });

  testWidgets('rules_show_default_values_when_settings_are_not_loaded', (
    tester,
  ) async {
    await _open(tester, const WantedRulesPage());

    expect(find.text('굵은 글씨는 처음 값이에요'), findsOneWidget);
    for (final value in ['10명', '7판', '3분', '30초', '1분마다', '200m']) {
      expect(find.text(value), findsOneWidget, reason: value);
    }
  });

  testWidgets('rules_say_the_zone_narrows_only_when_the_room_turned_it_on', (
    tester,
  ) async {
    await _open(tester, const WantedRulesPage());
    expect(find.text('뒤 판으로 갈수록 좁아져요'), findsNothing);

    await tester.pumpWidget(const SizedBox());
    await _open(tester, const WantedRulesPage(shrinkEnabled: true));
    expect(find.text('뒤 판으로 갈수록 좁아져요'), findsOneWidget);
    expect(find.text('한 판을 하는 동안에는 구역이 줄지 않아요'), findsOneWidget);
  });

  testWidgets('sheriffs_radio_reads_off_when_the_room_has_no_radio', (
    tester,
  ) async {
    // 구역 축소는 켜 둬서 "꺼짐"이 무전에서만 나오게 한다
    await _open(tester, const WantedRulesPage(shrinkEnabled: true));
    // 연락 표의 보안관 무전 칸 + 설정 목록의 무전 값
    expect(find.text('꺼짐'), findsNWidgets(2));

    await tester.pumpWidget(const SizedBox());
    await _open(
      tester,
      const WantedRulesPage(shrinkEnabled: true, radioEnabled: true),
    );
    expect(find.text('꺼짐'), findsNothing);
    expect(find.text('켜짐'), findsNWidgets(2));
  });

  testWidgets('rules_close_when_the_reader_confirms', (tester) async {
    await _open(tester, const WantedRulesPage());

    await tester.ensureVisible(find.text('확인했어요'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('확인했어요'));
    await tester.pumpAndSettle();

    expect(find.byType(WantedRulesPage), findsNothing);
    expect(find.text('open'), findsOneWidget);
  });
}
