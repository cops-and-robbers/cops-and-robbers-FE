import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/start/start_banners.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/start/stripe_banner.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final ko = lookupAppLocalizations(const Locale('ko'));
  var done = false;

  // 50ms 단위로 시계를 넘긴다. 한 번에 크게 넘기면 들어오기가 끝난 시각이 늦게 잡혀 머묾 타이머가 밀린다.
  Future<void> advance(WidgetTester tester, int ms) async {
    for (var i = 0; i < ms ~/ 50; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Finder says(String text) => find.textContaining(text, findRichText: true);

  Future<void> pumpBanner(
    WidgetTester tester, {
    required String locale,
    required GameMode gameMode,
    required bool isPolice,
    bool disableAnimations = false,
  }) async {
    done = false;
    await tester.pumpWidget(const SizedBox()); // 앞 판의 배너 상태를 버린다
    tester.view.physicalSize = const Size(393, 852) * 3;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(393, 852),
        builder: (_, _) => MaterialApp(
          locale: Locale(locale),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(disableAnimations: disableAnimations),
            child: child!,
          ),
          home: Scaffold(
            body: Stack(
              children: [
                Positioned.fill(
                  child: RoleBanner(
                    gameMode: gameMode,
                    isPolice: isPolice,
                    onDone: () => done = true,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // 10명 방에서 좀비로 뽑혔다. 먼저 모두와 같은 생존자 공개를 보고, 경보가 울리는 동안 좀비 공개가 스며든다.
  testWidgets(
    'role_banner_shows_survivor_first_then_zombie_when_i_am_drawn_as_zombie',
    (tester) async {
      await pumpBanner(
        tester,
        locale: 'ko',
        gameMode: GameMode.zombie,
        isPolice: true,
      );
      await advance(tester, 1400); // 생존자 공개 한가운데
      expect(says('이번 판은 생존자예요'), findsOneWidget);
      expect(says('좀비를 피해'), findsOneWidget);
      expect(says('이번 판은 좀비예요'), findsNothing);
      expect(find.text(ko.startAlarmTapeTopZombie), findsNothing);

      await advance(tester, 1000); // 2400ms — 경보가 울리고 아직 좀비 공개는 없다
      expect(find.text(ko.startAlarmTapeTopZombie), findsWidgets);
      expect(find.text(ko.startAlarmTapeBottomZombie), findsWidgets);
      expect(says('이번 판은 생존자예요'), findsOneWidget);
      expect(says('이번 판은 좀비예요'), findsNothing);

      await advance(tester, 900); // 3300ms — 좀비 공개가 스며드는 중이라 두 화면이 함께 있다
      expect(says('이번 판은 생존자예요'), findsOneWidget);
      expect(says('이번 판은 좀비예요'), findsOneWidget);

      await advance(tester, 1000); // 4300ms — 경보가 끝났다
      expect(says('이번 판은 좀비예요'), findsOneWidget);
      expect(says('생존자를 찾아'), findsOneWidget);
      expect(says('이번 판은 생존자예요'), findsNothing);
      expect(find.text(ko.startAlarmTapeTopZombie), findsNothing);

      // 길이: 들어오기 0.9 + 생존자 1.0 + 경보 2.3 + 좀비 2.35 + 나가기 0.7 = 7250ms.
      // 완료 프레임은 한 프레임(50ms) 늦은 7350ms로 측정된다(머묾 타이머가 들어오기가 끝난 프레임에서 시작).
      // 그래서 7300ms 미완료 / 7400ms 완료 — 허용 폭 100ms 안이라 ±100ms 변화를 잡는다
      await advance(tester, 3000); // 7300ms
      expect(done, isFalse);
      await advance(tester, 100); // 7400ms
      expect(done, isTrue);
    },
  );

  testWidgets(
    'role_banner_never_shows_zombie_wording_when_i_am_drawn_as_survivor',
    (tester) async {
      await pumpBanner(
        tester,
        locale: 'ko',
        gameMode: GameMode.zombie,
        isPolice: false,
      );
      for (var ms = 0; ms < 3900; ms += 300) {
        await advance(tester, 300);
        expect(says('좀비예요'), findsNothing, reason: '${ms + 300}ms');
      }
      expect(says('이번 판은 생존자예요'), findsOneWidget);
      // 완료는 명세 3950ms보다 한 프레임 늦은 4050ms로 측정된다(좀비 배너 테스트의 주석 참고)
      await advance(tester, 100); // 4000ms
      expect(done, isFalse);
      await advance(tester, 100); // 4100ms
      expect(done, isTrue);
    },
  );

  // 경찰과 도둑·술래잡기는 공개가 한 번뿐이고 길이(3.95초)와 문구가 그대로다
  testWidgets(
    'role_banner_shows_one_role_for_3950ms_when_room_is_cops_and_robbers_or_hide_and_seek',
    (tester) async {
      for (final (mode, sentence) in [
        (GameMode.copsAndRobbers, ko.startRoleSentence(ko.gameRoleCopLabel)),
        (GameMode.hideAndSeek, ko.startRoleSentence(ko.gameRoleSeekerLabel)),
      ]) {
        await pumpBanner(tester, locale: 'ko', gameMode: mode, isPolice: true);
        await advance(tester, 1400);
        expect(says(sentence), findsOneWidget, reason: '$mode 1400ms');
        await advance(tester, 1200);
        expect(says(sentence), findsOneWidget, reason: '$mode 2600ms');
        await advance(tester, 1400); // 4000ms — 측정 완료 시각은 4050ms
        expect(done, isFalse, reason: '$mode 4000ms');
        await advance(tester, 100); // 4100ms
        expect(done, isTrue, reason: '$mode 4100ms');
      }
    },
  );

  // 현상수배의 보안관도 시작 때 뽑히지만 감염 경보는 좀비 전용이다
  testWidgets(
    'role_banner_shows_sheriff_without_alarm_when_drawn_in_wanted_mode',
    (tester) async {
      await pumpBanner(
        tester,
        locale: 'ko',
        gameMode: GameMode.wanted,
        isPolice: true,
      );
      for (var ms = 0; ms < 3900; ms += 300) {
        await advance(tester, 300);
        expect(
          find.text(ko.startAlarmTapeTopZombie),
          findsNothing,
          reason: '${ms + 300}ms',
        );
      }
      expect(
        says(ko.startRoleSentence(ko.gameRoleSheriffLabel)),
        findsOneWidget,
      );
      await advance(tester, 200); // 4100ms — 다른 모드와 같은 길이
      expect(done, isTrue);
    },
  );

  // 애니메이션 줄이기를 켠 폰: 들어오기가 0.22초라 경보 한가운데인 2.37초에 번쩍임·경고 띠 없이 한 번에 바뀐다
  testWidgets('role_banner_swaps_to_zombie_at_once_when_reduced_motion_is_on', (
    tester,
  ) async {
    await pumpBanner(
      tester,
      locale: 'ko',
      gameMode: GameMode.zombie,
      isPolice: true,
      disableAnimations: true,
    );
    // 바뀌기 전까지는 어느 시점에도 두 화면이 겹치거나 경고 띠가 뜨지 않는다
    for (var ms = 100; ms <= 2300; ms += 100) {
      await advance(tester, 100);
      expect(says('이번 판은 생존자예요'), findsOneWidget, reason: '${ms}ms');
      expect(says('이번 판은 좀비예요'), findsNothing, reason: '${ms}ms');
      expect(
        find.text(ko.startAlarmTapeTopZombie),
        findsNothing,
        reason: '${ms}ms',
      );
    }
    await advance(tester, 200); // 2500ms
    expect(says('이번 판은 좀비예요'), findsOneWidget);
    expect(says('이번 판은 생존자예요'), findsNothing);
    expect(find.text(ko.startAlarmTapeTopZombie), findsNothing);
    expect(find.byType(StripeBanner), findsOneWidget);
  });

  // 좀비로 뽑힌 사람은 두 공개를 모두 지나므로 두 시점에서 본다
  testWidgets(
    'role_banner_fits_phone_width_when_language_is_not_korean',
    (tester) async {
      for (final locale in ['en', 'ja', 'es']) {
        for (final isPolice in [true, false]) {
          await pumpBanner(
            tester,
            locale: locale,
            gameMode: GameMode.zombie,
            isPolice: isPolice,
          );
          await advance(tester, 1400);
          expect(
            tester.takeException(),
            isNull,
            reason: '$locale 생존자 공개가 393 폭을 넘친다',
          );
          await advance(tester, 1400); // 2800ms — 경고 띠가 다 들어왔다
          expect(tester.takeException(), isNull, reason: '$locale 경고 띠가 넘친다');
          await advance(tester, 1500); // 4300ms — 경보가 끝난 뒤
          expect(
            tester.takeException(),
            isNull,
            reason: '$locale 좀비 공개가 393 폭을 넘친다',
          );
        }
      }
    },
  );
}
