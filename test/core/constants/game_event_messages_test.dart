import 'package:cops_and_robbers/core/constants/game_event_messages.dart';
import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final l10n = lookupAppLocalizations(const Locale('ko'));

  group('resolveGameEventMessage playerLeftNotice', () {
    test('includes_nickname_and_team_label', () {
      final msg = resolveGameEventMessage(
        l10n,
        GameEventMessageKey.playerLeftNotice,
        ['도둑1', '도둑'],
      );

      expect(msg, l10n.gameEventPlayerLeftNotice('도둑1', '도둑'));
      expect(msg, contains('도둑1'));
      expect(msg, contains('도둑'));
    });
  });

  test(
    'police_move_notice_tells_survivors_to_run_when_room_is_zombie_mode',
    () {
      expect(
        resolveGameEventMessage(
          l10n,
          GameEventMessageKey.policeMove,
          null,
          GameMode.zombie,
        ),
        '좀비가 움직여요! 생존자는 어서 도망가요!',
      );
    },
  );
}
