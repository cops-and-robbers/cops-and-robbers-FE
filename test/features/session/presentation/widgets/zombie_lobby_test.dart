import 'package:cops_and_robbers/core/constants/character_assets.dart';
import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/features/lobby/data/models/lobby_event_dto.dart';
import 'package:cops_and_robbers/features/session/presentation/widgets/lobby_intro.dart';
import 'package:cops_and_robbers/features/session/presentation/widgets/participant_card.dart';
import 'package:cops_and_robbers/features/session/presentation/widgets/team_section.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

import '../pages/creation_flow_fakes.dart' show loadAppFonts;

// 로비 팀 값이 섞여 있는 6명 방 — 좀비 모드에서는 전부 무시돼야 한다
const _sixMixedTeamMembers = [
  LobbyParticipantInfo(participantId: 1, nickname: '방장', team: 'POLICE'),
  LobbyParticipantInfo(participantId: 2, nickname: '나', team: 'ROBBER'),
  LobbyParticipantInfo(participantId: 3, nickname: '셋', team: 'POLICE'),
  LobbyParticipantInfo(participantId: 4, nickname: '넷', team: 'ROBBER'),
  LobbyParticipantInfo(participantId: 5, nickname: '다섯', team: 'ROBBER'),
  LobbyParticipantInfo(participantId: 6, nickname: '여섯', team: 'POLICE'),
];

Future<void> _pump(
  WidgetTester tester, {
  required String locale,
  required int startChaserCount,
  List<LobbyParticipantInfo> members = _sixMixedTeamMembers,
  void Function(LobbyParticipantInfo)? onMemberTap,
  Size screen = const Size(393, 852),
  GameMode gameMode = GameMode.zombie,
}) async {
  tester.view.physicalSize = screen * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(393, 852),
      builder: (_, _) => MaterialApp(
        locale: Locale(locale),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                LobbyIntro(
                  gameMode: gameMode,
                  startChaserCount: startChaserCount,
                ),
                TeamSection.participants(
                  members: members,
                  gameMode: gameMode,
                  hostParticipantId: 1,
                  myParticipantId: 2,
                  onMemberTap: onMemberTap,
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

Finder _svg(String assetName) => find.byWidgetPredicate(
  (w) =>
      w is SvgPicture &&
      w.bytesLoader is SvgAssetLoader &&
      (w.bytesLoader as SvgAssetLoader).assetName == assetName,
);

void main() {
  setUpAll(loadAppFonts);

  testWidgets(
    'zombie_lobby_puts_all_six_players_under_participants_when_lobby_teams_are_mixed',
    (tester) async {
      await _pump(tester, locale: 'ko', startChaserCount: 2);
      expect(find.text('누가 될까요?'), findsOneWidget);
      expect(find.text('좀비 · 시작할 때 무작위 2명'), findsOneWidget);
      expect(find.text('잡히면 좀비가 되어 함께 쫓아요'), findsOneWidget);
      expect(find.text('끝까지 한 명이라도 남으면 생존자 승리'), findsOneWidget);
      // 좀비 칸 머리말은 없다 — 팀을 고르는 화면처럼 보이지 않게 한다
      expect(find.text('좀비'), findsNothing);
      expect(find.text('참가자'), findsOneWidget);
      expect(find.text('현재 인원 6명'), findsOneWidget);
      expect(find.byType(ParticipantCard), findsNWidgets(6));
    },
  );

  testWidgets(
    'zombie_lobby_offers_no_team_switch_tile_when_teams_are_drawn_at_start',
    (tester) async {
      await _pump(tester, locale: 'ko', startChaserCount: 2);
      expect(find.byType(AddSlotCard), findsNothing);
    },
  );

  // 좀비 그림은 위쪽에 한 번만 나온다 — 시작 좀비 수만큼 캐릭터를 늘어놓지 않는다
  testWidgets(
    'zombie_slot_shows_one_zombie_character_when_two_or_twelve_start_as_zombies',
    (tester) async {
      final zombieArt = find.byWidgetPredicate(
        (w) =>
            w is SvgPicture &&
            w.bytesLoader is SvgAssetLoader &&
            (w.bytesLoader as SvgAssetLoader).assetName ==
                modeCharacterAssetPath(GameMode.zombie, isPolice: true),
      );
      for (final count in [2, 12]) {
        await _pump(tester, locale: 'ko', startChaserCount: count);
        expect(zombieArt, findsOneWidget, reason: '시작 좀비 $count명');
      }
    },
  );

  // 긴 언어 + 두 자리 좀비 수 + 작은 폰(iPhone SE 1세대 폭)에서도 소개 문구가 잘리지 않는다
  testWidgets(
    'zombie_lobby_intro_keeps_every_line_when_language_is_long_and_phone_is_small',
    (tester) async {
      for (final screen in const [Size(393, 852), Size(320, 568)]) {
        for (final locale in ['ko', 'en', 'ja', 'es']) {
          await _pump(
            tester,
            locale: locale,
            startChaserCount: 12,
            screen: screen,
          );
          final reason = '$locale ${screen.width}';
          expect(tester.takeException(), isNull, reason: reason);
          final l10n = await AppLocalizations.delegate.load(Locale(locale));
          for (final line in [
            l10n.lobbyZombieWhoLabel,
            '${l10n.lobbyZombieTitle} · ${l10n.lobbyZombieRandomCount(12)}',
            l10n.modeCardZombieDescription,
            l10n.modeCardZombieWin,
          ]) {
            expect(find.text(line), findsOneWidget, reason: reason);
            expect(
              tester
                  .renderObject<RenderParagraph>(find.text(line))
                  .didExceedMaxLines,
              isFalse,
              reason: '$reason "$line"',
            );
          }
        }
      }
    },
  );

  // 수배범은 시작할 때 1명만 뽑히므로 기다리는 동안에는 모두 보안관 모습이다
  testWidgets(
    'wanted_lobby_draws_all_six_players_as_sheriffs_when_lobby_teams_are_mixed',
    (tester) async {
      await _pump(
        tester,
        locale: 'ko',
        startChaserCount: 1,
        gameMode: GameMode.wanted,
      );
      final cards = tester
          .widgetList<ParticipantCard>(find.byType(ParticipantCard))
          .map((c) => (c.participant.team, c.gameMode))
          .toList();
      expect(cards, List.filled(6, ('POLICE', GameMode.wanted)));
      // 경찰과 도둑의 경찰 모자가 아니라 현상수배의 보안관 그림과 별
      expect(_svg(wantedSheriffCardAssetPath), findsNWidgets(6));
      expect(
        find.byWidgetPredicate(
          (w) =>
              w is Image &&
              w.image is AssetImage &&
              (w.image as AssetImage).assetName ==
                  'assets/icons/sheriff_badge.png',
        ),
        findsOneWidget,
      );
    },
  );

  // 30명이 모인 방에서 방장이 맨 아래까지 내려 마지막 사람을 내보내려 한다
  testWidgets(
    'host_can_tap_the_last_player_when_thirty_players_fill_the_room',
    (tester) async {
      final tapped = <int>[];
      await _pump(
        tester,
        locale: 'ko',
        startChaserCount: 6,
        members: [
          for (var i = 1; i <= 30; i++)
            LobbyParticipantInfo(
              participantId: i,
              nickname: '참가$i',
              team: 'ROBBER',
            ),
        ],
        onMemberTap: (member) => tapped.add(member.participantId),
      );
      await tester.ensureVisible(find.text('참가30'));
      await tester.pump();
      await tester.tap(find.text('참가30'));
      expect(tapped, [30]);
    },
  );
}
