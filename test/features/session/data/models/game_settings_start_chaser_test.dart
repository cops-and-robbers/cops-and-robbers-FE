import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/features/session/data/models/game_create_request_model.dart';
import 'package:cops_and_robbers/features/session/data/models/game_settings_response.dart';
import 'package:flutter_test/flutter_test.dart';

// 30명 방, 시작 좀비 6명으로 맞춰 둔 좀비 방
GameSettingsResponse zombieRoom() => GameSettingsResponse.fromJson({
  'roundDurationMinutes': 30,
  'locationRevealIntervalMinutes': 5,
  'policeWaitMinutes': 3,
  'maxParticipants': 30,
  'radioEnabled': false,
  'gameMode': 'ZOMBIE',
  'startChaserCount': 6,
});

void main() {
  test(
    'start_zombie_count_survives_when_host_turns_radio_on_in_zombie_room',
    () {
      final json = zombieRoom()
          .toRequest(shrinkFinalRadiusInMeters: null, radioEnabled: true)
          .toJson();
      expect(json['startChaserCount'], 6);
    },
  );

  test(
    'start_zombie_count_survives_when_host_turns_zone_shrink_on_in_zombie_room',
    () {
      expect(
        zombieRoom().toRequest(shrinkFinalRadiusInMeters: 200).startChaserCount,
        6,
      );
    },
  );

  test(
    'edit_request_carries_new_start_zombie_count_when_host_changes_it_to_two',
    () {
      final req = zombieRoom().toEditRequest(
        maxParticipants: 10,
        roundDurationMinutes: 30,
        locationRevealIntervalMinutes: 5,
        policeWaitMinutes: 3,
        startChaserCount: 2,
      );
      expect(req.startChaserCount, 2);
    },
  );

  test(
    'edit_request_keeps_room_start_zombie_count_when_host_does_not_touch_it',
    () {
      final req = zombieRoom().toEditRequest(
        maxParticipants: 10,
        roundDurationMinutes: 30,
        locationRevealIntervalMinutes: 5,
        policeWaitMinutes: 3,
      );
      expect(req.startChaserCount, 6);
    },
  );

  test(
    'settings_request_has_no_start_chaser_key_when_room_is_hide_and_seek',
    () {
      final tagRoom = zombieRoom().copyWith(gameMode: GameMode.hideAndSeek);
      final json = tagRoom.toRequest(shrinkFinalRadiusInMeters: null).toJson();
      expect(json.containsKey('startChaserCount'), isFalse);
    },
  );

  test('start_zombie_count_is_one_when_older_room_response_omits_it', () {
    final res = GameSettingsResponse.fromJson({
      'roundDurationMinutes': 30,
      'locationRevealIntervalMinutes': 5,
      'policeWaitMinutes': 3,
      'maxParticipants': 10,
      'gameMode': 'ZOMBIE',
    });
    expect(res.startChaserCount, 1);
  });
}
