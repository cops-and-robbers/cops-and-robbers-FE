import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/core/widgets/tutorial/tutorial_script.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'game_mode_from_json_is_cops_and_robbers_when_old_server_omits_mode',
    () {
      expect(GameMode.fromJson(null), GameMode.copsAndRobbers);
    },
  );

  test(
    'game_mode_from_json_is_unknown_when_server_sends_a_mode_this_app_does_not_know',
    () {
      final mode = GameMode.fromJson('BATTLE_ROYALE');
      expect(mode, GameMode.unknown);
      expect(mode.isSupported, isFalse);
    },
  );

  test('game_mode_from_json_parses_hide_and_seek_when_server_sends_it', () {
    expect(GameMode.fromJson('TAG'), GameMode.hideAndSeek);
    expect(GameMode.hideAndSeek.toJson(), 'TAG');
    expect(GameMode.copsAndRobbers.toJson(), 'COPS_AND_ROBBERS');
  });

  test('hide_and_seek_does_not_use_jail_when_room_has_no_jail', () {
    expect(GameMode.hideAndSeek.usesJail, isFalse);
    expect(GameMode.copsAndRobbers.usesJail, isTrue);
  });

  test('game_mode_round_trips_zombie_when_server_sends_zombie_room', () {
    expect(GameMode.fromJson('ZOMBIE'), GameMode.zombie);
    expect(GameMode.zombie.toJson(), 'ZOMBIE');
    expect(GameMode.zombie.isSupported, isTrue);
  });

  test('chaser_side_is_dark_when_room_is_zombie_mode', () {
    expect(GameMode.zombie.isDarkFor(isPolice: true), isTrue); // 좀비
    expect(GameMode.zombie.isDarkFor(isPolice: false), isFalse); // 생존자
    expect(
      GameMode.copsAndRobbers.isDarkFor(isPolice: false),
      isTrue,
    ); // 도둑은 그대로 어둡다
    expect(
      GameMode.hideAndSeek.isDarkFor(isPolice: true),
      isFalse,
    ); // 술래는 그대로 밝다
  });

  test('chasers_upload_location_only_when_room_reveals_both_teams', () {
    expect(GameMode.zombie.uploadsLocationFor(isPolice: true), isTrue);
    expect(GameMode.copsAndRobbers.uploadsLocationFor(isPolice: true), isFalse);
    expect(GameMode.hideAndSeek.uploadsLocationFor(isPolice: false), isTrue);
  });

  test('tutorial_mode_is_tag_when_room_plays_hide_and_seek', () {
    expect(GameMode.hideAndSeek.tutorialMode, TutorialMode.tag);
    expect(GameMode.copsAndRobbers.tutorialMode, TutorialMode.classic);
  });

  test('fromJson_returns_wanted_when_server_sends_WANTED', () {
    expect(GameMode.fromJson('WANTED'), GameMode.wanted);
    expect(GameMode.wanted.toJson(), 'WANTED');
    expect(GameMode.wanted.isSupported, isTrue);
  });

  test('wanted_uploads_location_for_both_teams_when_playing', () {
    // 보안관끼리 서로를 보려면 보안관도 올려야 한다
    expect(GameMode.wanted.uploadsLocationFor(isPolice: true), isTrue);
    expect(GameMode.wanted.uploadsLocationFor(isPolice: false), isTrue);
    // 수배범에게는 보안관 위치를 공개 때만 보여 주므로 "늘 양쪽 공개"는 아니다
    expect(GameMode.wanted.revealsBothTeams, isFalse);
  });

  test('wanted_allows_chat_only_for_sheriffs_when_role_differs', () {
    expect(GameMode.wanted.chatAllowedFor(isPolice: true), isTrue); // 보안관
    expect(GameMode.wanted.chatAllowedFor(isPolice: false), isFalse); // 수배범
    expect(GameMode.copsAndRobbers.chatAllowedFor(isPolice: false), isTrue);
    expect(GameMode.zombie.chatAllowedFor(isPolice: true), isFalse);
  });

  test('wanted_assigns_teams_but_has_no_start_chaser_count_when_creating', () {
    expect(GameMode.wanted.assignsTeamsAtStart, isTrue);
    expect(GameMode.wanted.usesStartChaserCount, isFalse);
    expect(GameMode.zombie.usesStartChaserCount, isTrue);
    expect(GameMode.copsAndRobbers.assignsTeamsAtStart, isFalse);
  });
}
