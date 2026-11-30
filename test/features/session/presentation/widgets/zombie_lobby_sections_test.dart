import 'package:cops_and_robbers/core/constants/character_assets.dart';
import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/features/lobby/data/models/lobby_event_dto.dart';
import 'package:cops_and_robbers/features/session/presentation/widgets/participant_card.dart';
import 'package:cops_and_robbers/features/session/presentation/widgets/zombie_lobby_sections.dart';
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
}) async {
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
        home: Scaffold(
          body: SingleChildScrollView(
            child: ZombieLobbySections(
              members: _sixMixedTeamMembers,
              startChaserCount: startChaserCount,
              hostParticipantId: 1,
              myParticipantId: 2,
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

void main() {
  setUpAll(loadAppFonts);

  testWidgets(
    'zombie_lobby_puts_all_six_players_under_participants_when_lobby_teams_are_mixed',
    (tester) async {
      await _pump(tester, locale: 'ko', startChaserCount: 2);
      expect(find.text('좀비'), findsOneWidget);
      expect(find.text('시작할 때 무작위 2명'), findsOneWidget);
      expect(find.text('누가 될까요?'), findsOneWidget);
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

  // 좀비 칸은 "누가 될까요?" 한 장이다 — 시작 좀비 수만큼 캐릭터를 늘어놓지 않는다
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

  // 칸 제목 줄은 아이콘 + 제목 + "N picked at random at start"가 한 줄이다. 두 자리 수로 확인한다.
  testWidgets(
    'zombie_lobby_header_fits_phone_width_when_language_is_english_or_japanese',
    (tester) async {
      for (final locale in ['en', 'ja']) {
        await _pump(tester, locale: locale, startChaserCount: 12);
        expect(
          tester.takeException(),
          isNull,
          reason: '$locale 제목 줄이 393 폭을 넘친다',
        );
        final l10n = await AppLocalizations.delegate.load(Locale(locale));
        final count = find.text(l10n.lobbyZombieRandomCount(12));
        expect(count, findsOneWidget);
        expect(
          tester.renderObject<RenderParagraph>(count).didExceedMaxLines,
          isFalse,
          reason: '$locale "무작위 12명" 글자가 잘린다',
        );
      }
    },
  );
}
