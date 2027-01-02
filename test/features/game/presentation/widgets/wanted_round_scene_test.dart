import 'package:clock/clock.dart';
import 'package:cops_and_robbers/features/game/data/models/wanted_round_model.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/wanted_round_scene.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../session/presentation/pages/creation_flow_fakes.dart';

/// 현상수배 판 전환 임시 장면. 나는 5번이다.
void main() {
  setUpAll(loadAppFonts);

  var done = 0;
  setUp(() => done = 0);

  WantedRoundModel round({
    int wanted = 11,
    int bounty = 300,
    WantedPreviousRound? previous,
  }) => WantedRoundModel(
    wantedRound: 2,
    // 같은 방의 두 번째 게임 — 채널 번호는 화면에 쓰지 않는다
    roundNumber: 9,
    totalRounds: 5,
    runner: WantedRunner(participantId: wanted),
    startedAt: '2026-12-31T12:00:00Z',
    bounty: bounty,
    previousRound: previous,
  );

  WantedPreviousRound previous(String reason, {int? winner}) =>
      WantedPreviousRound(winnerParticipantId: winner, reason: reason);

  Future<void> pump(
    WidgetTester tester,
    WantedRoundModel round, {
    Duration startedAgo = Duration.zero,
    String locale = 'ko',
    Size size = const Size(393, 852),
    double textScale = 1,
    String wantedName = '철수',
    String winnerName = '영희',
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(393, 852),
        builder: (_, _) => MaterialApp(
          locale: Locale(locale),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          home: Scaffold(
            body: WantedRoundScene(
              round: round,
              participants: [
                (participantId: 11, nickname: wantedName),
                (participantId: 12, nickname: winnerName),
              ],
              myParticipantId: 5,
              startedAt: clock.now().subtract(startedAgo),
              onDone: () => done++,
            ),
          ),
        ),
      ),
    );
  }

  AppLocalizations l10n(WidgetTester tester) =>
      AppLocalizations.of(tester.element(find.byType(WantedRoundScene)));

  List<String> texts(WidgetTester tester) => [
    for (final text in tester.widgetList<Text>(find.byType(Text))) text.data!,
  ];

  testWidgets('scene_names_the_wanted_and_winner_when_previous_was_caught', (
    tester,
  ) async {
    await pump(tester, round(previous: previous('CAUGHT', winner: 12)));

    final copy = l10n(tester);
    expect(texts(tester), [
      copy.wantedSceneRound(2, 5),
      copy.wantedSceneCaught('영희'),
      copy.wantedSceneOther('철수'),
      copy.wantedSceneBounty(300),
    ]);
  });

  testWidgets('scene_tells_me_i_am_wanted_when_ids_match', (tester) async {
    await pump(tester, round(wanted: 5));

    final copy = l10n(tester);
    expect(texts(tester), [
      copy.wantedSceneRound(2, 5),
      copy.wantedSceneYou,
      copy.wantedSceneBounty(300),
    ]);
  });

  testWidgets('scene_says_the_wanted_held_out_when_previous_was_survived', (
    tester,
  ) async {
    await pump(tester, round(previous: previous('ESCAPED')));

    expect(texts(tester), contains(l10n(tester).wantedSceneSurvived));
  });

  testWidgets('scene_says_bounty_carried_when_previous_ended_without_winner', (
    tester,
  ) async {
    await pump(tester, round(previous: previous('WANTED_LEFT')));

    expect(texts(tester), contains(l10n(tester).wantedSceneCarried));
  });

  testWidgets('scene_closes_after_four_seconds', (tester) async {
    await pump(tester, round());

    await tester.pump(const Duration(milliseconds: 3900));
    expect(done, 0);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pump(const Duration(seconds: 10));
    expect(done, 1);
  });

  testWidgets('scene_closes_immediately_when_round_started_long_ago', (
    tester,
  ) async {
    await pump(tester, round(), startedAgo: const Duration(seconds: 30));
    await tester.pump(Duration.zero);

    expect(done, 1);
    expect(find.byType(Text), findsNothing);
  });

  // 작은 폰 + 큰 글씨. 닉네임은 한글 10자와 띄어쓰기 없는 긴 영문
  for (final locale in ['ko', 'en', 'ja', 'es']) {
    testWidgets(
      'scene_fits_a_small_phone_when_text_is_large_and_names_are_long_in_$locale',
      (tester) async {
        await pump(
          tester,
          round(bounty: 1000000, previous: previous('CAUGHT', winner: 12)),
          locale: locale,
          size: const Size(360, 690),
          textScale: 1.3,
          wantedName: 'Maximiliankonstantinowitsch',
          winnerName: '가나다라마바사아자차',
        );

        expect(tester.takeException(), isNull);
        final screen = Offset.zero & const Size(360, 690);
        for (final element in find.byType(Text).evaluate()) {
          final box = element.renderObject! as RenderBox;
          final rect = box.localToGlobal(Offset.zero) & box.size;
          expect(screen.intersect(rect), rect);
        }
      },
    );
  }
}
