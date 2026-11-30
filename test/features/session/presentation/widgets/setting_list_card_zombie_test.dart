import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/features/session/domain/entities/session_settings.dart';
import 'package:cops_and_robbers/features/session/presentation/widgets/setting_list_card.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pumpCard(
  WidgetTester tester, {
  required GameMode mode,
  required int? startZombieCount,
}) async {
  tester.view.physicalSize = const Size(393, 852);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('ko'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: ScreenUtilInit(
        designSize: const Size(393, 852),
        builder: (context, _) => Scaffold(
          body: SettingListCard(
            settings: SessionSettings(
              maxPlayers: 30,
              roundTimeMinutes: 30,
              locationShareMinutes: 5,
              policeStartDelayMinutes: 3,
              startZombieCount: startZombieCount,
            ),
            gameMode: mode,
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

void main() {
  testWidgets('settings_card_shows_start_zombie_row_when_room_is_zombie_mode', (
    tester,
  ) async {
    // 30명 방, 시작 좀비 6명, 좀비는 3분 뒤 출발
    await _pumpCard(tester, mode: GameMode.zombie, startZombieCount: 6);

    expect(find.text('시작 좀비 수'), findsOneWidget);
    expect(find.text('6명'), findsOneWidget);
    expect(find.text('좀비 시작 시간'), findsOneWidget);
    expect(find.text('생존자 시작 후 3분 뒤'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'settings_card_has_no_start_zombie_row_when_room_is_cops_and_robbers',
    (tester) async {
      await _pumpCard(
        tester,
        mode: GameMode.copsAndRobbers,
        startZombieCount: null,
      );

      expect(find.text('시작 좀비 수'), findsNothing);
      expect(find.text('30명'), findsOneWidget); // 참여 인원은 그대로
    },
  );
}
