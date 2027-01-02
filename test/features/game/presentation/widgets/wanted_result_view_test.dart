import 'package:cops_and_robbers/features/game/data/models/wanted_result_model.dart';
import 'package:cops_and_robbers/features/game/presentation/widgets/wanted_result_view.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<AppLocalizations> pumpView(
    WidgetTester tester,
    WantedResultModel result, {
    Size size = const Size(393, 852),
    Locale locale = const Locale('ko'),
    double textScale = 1,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(393, 852),
        builder: (_, _) => MaterialApp(
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          home: WantedResultView(
            result: result,
            myUserId: 1,
            onShare: () {},
            onHome: () {},
            onRematch: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return AppLocalizations.of(tester.element(find.byType(WantedResultView)));
  }

  testWidgets('shared_first_place_shows_rank_one_twice_when_scores_tie', (
    tester,
  ) async {
    final l10n = await pumpView(
      tester,
      const WantedResultModel(
        ranking: [
          WantedRankModel(userId: 1, nickname: '가', bounty: 300, rank: 1),
          WantedRankModel(userId: 2, nickname: '나', bounty: 300, rank: 1),
          WantedRankModel(userId: 3, nickname: '다', bounty: 100, rank: 3),
        ],
      ),
    );

    expect(find.text(l10n.wantedResultRank(1)), findsNWidgets(2));
  });

  testWidgets('round_list_shows_escape_when_winner_is_the_wanted', (
    tester,
  ) async {
    final l10n = await pumpView(
      tester,
      const WantedResultModel(
        rounds: [
          WantedRoundResultModel(
            wantedRound: 1,
            runnerUserId: 2,
            runnerNickname: '나',
            winnerUserId: 2,
            winnerNickname: '나',
            reason: 'ESCAPED',
          ),
        ],
      ),
    );

    expect(find.text(l10n.wantedSceneSurvived), findsOneWidget);
    expect(find.text(l10n.wantedSceneCaught('나')), findsNothing);
  });

  // 마지막 판에 수배범이 나가면 서버는 가장 가까운 보안관에게 현상금을 준다
  testWidgets('round_list_names_receiver_when_last_round_bounty_is_carried', (
    tester,
  ) async {
    final l10n = await pumpView(
      tester,
      const WantedResultModel(
        rounds: [
          WantedRoundResultModel(
            wantedRound: 7,
            runnerUserId: 2,
            runnerNickname: '나',
            winnerUserId: 3,
            winnerNickname: '다',
            reason: 'RUNNER_LEFT',
            bounty: 2,
          ),
        ],
      ),
    );

    expect(find.text(l10n.wantedResultCarriedTo('다')), findsOneWidget);
    expect(find.text(l10n.wantedSceneCaught('다')), findsNothing);
    expect(find.text('2'), findsOneWidget);
  });

  testWidgets('round_list_shows_no_winner_when_reason_is_unknown', (
    tester,
  ) async {
    final l10n = await pumpView(
      tester,
      const WantedResultModel(
        rounds: [
          WantedRoundResultModel(
            wantedRound: 1,
            runnerUserId: 2,
            runnerNickname: '나',
            reason: 'SOMETHING_NEW',
          ),
        ],
      ),
    );

    expect(find.text(l10n.wantedResultNoWinner), findsOneWidget);
  });

  test('share_text_lists_ranks_and_scores_when_ranking_has_entries', () {
    final l10n = lookupAppLocalizations(const Locale('ko'));

    final text = wantedRankingShareText(
      l10n,
      const WantedResultModel(
        ranking: [
          WantedRankModel(userId: 1, nickname: '가', bounty: 300, rank: 1),
          WantedRankModel(userId: 2, nickname: '나', bounty: 100, rank: 2),
        ],
      ),
    );

    expect(text, '현상수배 순위\n1위 가 · 현상금 300\n2위 나 · 현상금 100');
  });

  // 30명·10판·긴 닉네임, 작은 폰에 큰 글씨 — 넘치면 pump에서 예외가 난다
  for (final code in ['ko', 'en', 'ja', 'es']) {
    testWidgets('full_room_fits_without_overflow_when_small_screen_$code', (
      tester,
    ) async {
      final l10n = await pumpView(
        tester,
        WantedResultModel(
          ranking: [
            for (var i = 1; i <= 30; i++)
              WantedRankModel(
                userId: i,
                nickname: 'WWWWWWWWWWWWWWWWWWW$i',
                bounty: 100000,
                rank: i,
              ),
          ],
          rounds: [
            for (var i = 1; i <= 10; i++)
              WantedRoundResultModel(
                wantedRound: i,
                runnerUserId: 2,
                runnerNickname: 'WWWWWWWWWWWWWWWWWWWW',
                winnerUserId: i.isEven ? 3 : 2,
                winnerNickname: 'MMMMMMMMMMMMMMMMMMMM',
                bounty: 100000,
              ),
          ],
        ),
        size: const Size(360, 690),
        locale: Locale(code),
        textScale: 1.3,
      );
      await tester.scrollUntilVisible(
        find.text(l10n.wantedResultRoundWanted(10)),
        300,
      );

      expect(tester.takeException(), isNull);
      expect(find.text(l10n.buttonPlayAgain), findsOneWidget);
    });
  }
}
