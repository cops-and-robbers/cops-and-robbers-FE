import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/features/session/presentation/widgets/game_setting_values_editor.dart';
import 'package:cops_and_robbers/l10n/app_localizations_ko.dart';
import 'package:flutter_test/flutter_test.dart';

GameSettingValues _defaults({bool touched = false}) => GameSettingValues(
  participants: 10,
  roundDuration: 30,
  locationShare: 5,
  policeWait: 5,
  touched: touched,
);

GameSettingValues _zombieRoom({
  required int participants,
  required int startZombies,
}) => GameSettingValues(
  participants: participants,
  roundDuration: 30,
  locationShare: 5,
  policeWait: 5,
  startZombies: startZombies,
  usesStartZombies: true,
  touched: true,
);

void main() {
  final ko = AppLocalizationsKo();

  group('start zombies', () {
    test(
      'start_zombies_allow_nine_but_not_ten_when_room_holds_ten_players',
      () {
        expect(_zombieRoom(participants: 10, startZombies: 9).allValid, isTrue);
        expect(
          _zombieRoom(
            participants: 10,
            startZombies: 10,
          ).isValid(GameSettingField.startZombies),
          isFalse,
        );
        expect(
          _zombieRoom(
            participants: 10,
            startZombies: 0,
          ).isValid(GameSettingField.startZombies),
          isFalse,
        );
      },
    );

    test(
      'settings_cannot_be_saved_when_host_lowers_players_to_three_with_five_start_zombies',
      () {
        final v = _zombieRoom(participants: 10, startZombies: 5)
          ..activate(GameSettingField.participants);
        v.inputDigit(3); // 참여 인원 10 → 3
        expect(v.allValid, isFalse);
        final hint = settingFieldHint(
          ko,
          v,
          GameSettingField.startZombies,
          gameMode: GameMode.zombie,
        );
        expect(hint, ('시작 좀비 수는 1명부터 2명까지 설정할 수 있어요', true));
        // 게임 시간과 무관한 항목이다 — "게임 시간보다 짧아야" 안내가 나오면 안 된다
        expect(v.violatesRoundDuration(GameSettingField.startZombies), isFalse);
      },
    );

    test(
      'start_zombie_hint_is_hidden_when_host_erases_player_count_to_zero',
      () {
        // 10명 방에서 참여 인원을 지우는 중 — "1명부터 -1명까지" 같은 안내가 나오면 안 된다
        final v = _zombieRoom(participants: 10, startZombies: 2)
          ..activate(GameSettingField.participants);
        v.backspace(); // 10 → 1
        v.backspace(); // 1 → 0
        expect(v[GameSettingField.participants], 0);
        expect(
          settingFieldHint(
            ko,
            v,
            GameSettingField.startZombies,
            gameMode: GameMode.zombie,
          ),
          isNull,
        );
      },
    );

    test(
      'start_zombies_drop_to_two_when_host_returns_to_zombie_mode_after_shrinking_room_to_three',
      () {
        // 10명 방에서 좀비 5명으로 잡은 뒤, 경찰과 도둑으로 바꿔 참여 인원을 3명으로 줄였다
        final classic = _defaults(touched: true)
          ..activate(GameSettingField.participants);
        classic.inputDigit(3);
        expect(classic.allValid, isTrue);
        // 다시 좀비 모드를 고르면 남아 있던 5명이 참여 인원 − 1(2명)로 줄어든다
        expect(
          GameSettingValues.fitStartZombies(
            5,
            participants: classic[GameSettingField.participants],
          ),
          2,
        );
        // 범위 안의 값은 그대로 둔다
        expect(GameSettingValues.fitStartZombies(2, participants: 10), 2);
      },
    );

    test('classic_room_ignores_start_zombie_value_when_checking_settings', () {
      final v = _defaults();
      expect(v.fields, isNot(contains(GameSettingField.startZombies)));
      expect(v.createFormOrder, isNot(contains(GameSettingField.startZombies)));
      expect(v.allValid, isTrue);
    });

    test(
      'start_zombies_sit_right_below_player_count_on_both_screens_when_room_is_zombie_mode',
      () {
        final v = _zombieRoom(participants: 10, startZombies: 2);
        // 설정 수정: 위에서 아래로
        expect(v.fields.take(2), [
          GameSettingField.participants,
          GameSettingField.startZombies,
        ]);
        // 방 생성: 참여 인원이 맨 아래에서 두 번째, 시작 좀비 수가 그 아래
        expect(v.createFormOrder.reversed.take(2).toList().reversed, [
          GameSettingField.participants,
          GameSettingField.startZombies,
        ]);
      },
    );

    test(
      'wait_field_is_labeled_zombie_start_time_when_room_is_zombie_mode',
      () {
        expect(
          settingFieldLabel(
            ko,
            GameSettingField.policeWait,
            gameMode: GameMode.zombie,
          ),
          '좀비 시작 시간',
        );
        expect(
          settingFieldLabel(
            ko,
            GameSettingField.locationShare,
            gameMode: GameMode.zombie,
          ),
          '위치 공유 간격',
        );
        expect(
          settingFieldLabel(
            ko,
            GameSettingField.startZombies,
            gameMode: GameMode.zombie,
          ),
          '시작 좀비 수',
        );
      },
    );

    test('hint_says_max_reached_when_typing_past_forty_nine_start_zombies', () {
      // 50명 방에서 시작 좀비를 49명 넘게 치려는 상황
      final v = _zombieRoom(participants: 50, startZombies: 4)
        ..activate(GameSettingField.startZombies);
      v.inputDigit(5);
      v.inputDigit(0); // 50 > 49 → 무시
      expect(v[GameSettingField.startZombies], 5);
      expect(
        settingFieldHint(
          ko,
          v,
          GameSettingField.startZombies,
          gameMode: GameMode.zombie,
        ),
        ('최대 49명까지 설정할 수 있어요', true),
      );
    });

    test('classic_edit_still_rejects_police_wait_equal_to_round_duration', () {
      // violatesRoundDuration 변경이 기존 두 항목을 깨지 않는지
      // 게임 10분 방에서 경찰 시작을 10분으로 올리려는 상황
      final v = _defaults()..activate(GameSettingField.roundDuration);
      v.inputDigit(1);
      v.inputDigit(0);
      v.activate(GameSettingField.policeWait);
      v.inputDigit(1);
      v.inputDigit(0);
      expect(v.violatesRoundDuration(GameSettingField.policeWait), isTrue);
      expect(v.violatesRoundDuration(GameSettingField.participants), isFalse);
    });
  });

  group('inputDigit', () {
    test('first_digit_after_activation_replaces_the_value', () {
      final v = _defaults();
      v.activate(GameSettingField.participants); // 10
      v.inputDigit(7);
      expect(v[GameSettingField.participants], 7);
    });

    test('following_digits_append', () {
      final v = _defaults();
      v.activate(GameSettingField.roundDuration);
      v.inputDigit(4);
      v.inputDigit(5);
      expect(v[GameSettingField.roundDuration], 45);
    });

    test('ignores_append_beyond_max', () {
      final v = _defaults();
      v.activate(GameSettingField.participants);
      v.inputDigit(1);
      v.inputDigit(5); // 15
      v.inputDigit(5); // 155 > 50 → 무시
      expect(v[GameSettingField.participants], 15);
    });

    test('flags_rejection_and_clears_on_accept', () {
      final v = _defaults();
      v.activate(GameSettingField.participants);
      v.inputDigit(1);
      v.inputDigit(6); // 16
      expect(v.lastInputExceededMax, isFalse);
      v.inputDigit(0); // 160 > 50 → 거절
      expect(v.lastInputExceededMax, isTrue);
      v.backspace(); // 1 → 수용 동작이 표식을 지운다
      expect(v.lastInputExceededMax, isFalse);
    });

    test('quick_add_at_max_flags_rejection', () {
      final v = _defaults();
      v.activate(GameSettingField.participants);
      v.inputDigit(4);
      v.inputDigit(5); // 45
      v.quickAdd(20); // 50 에서 멈춤
      expect(v[GameSettingField.participants], 50);
      expect(v.lastInputExceededMax, isFalse);
      v.quickAdd(5); // 이미 상한
      expect(v.lastInputExceededMax, isTrue);
    });

    test('marks_field_touched', () {
      final v = _defaults();
      v.activate(GameSettingField.participants);
      expect(v.isTouched(GameSettingField.participants), isFalse);
      v.inputDigit(3);
      expect(v.isTouched(GameSettingField.participants), isTrue);
    });
  });

  group('backspace', () {
    test('removes_one_digit_at_a_time', () {
      final v = _defaults();
      v.activate(GameSettingField.roundDuration); // 30
      v.backspace();
      expect(v[GameSettingField.roundDuration], 3);
      v.backspace();
      expect(v[GameSettingField.roundDuration], 0);
    });

    test('typing_after_backspace_appends_from_remainder', () {
      final v = _defaults();
      v.activate(GameSettingField.roundDuration); // 30
      v.backspace(); // 3
      v.inputDigit(5);
      expect(v[GameSettingField.roundDuration], 35);
    });
  });

  group('quickAdd', () {
    test('adds_to_current_value', () {
      final v = _defaults();
      v.activate(GameSettingField.participants); // 10
      v.quickAdd(5);
      expect(v[GameSettingField.participants], 15);
    });

    test('stops_at_max', () {
      final v = _defaults();
      v.activate(GameSettingField.participants);
      v.inputDigit(4);
      v.inputDigit(0); // 40
      v.quickAdd(20); // 60 → 50 에서 멈춤
      expect(v[GameSettingField.participants], 50);
    });
  });

  group('validation', () {
    test('below_min_is_invalid', () {
      final v = _defaults();
      v.activate(GameSettingField.participants);
      v.inputDigit(1); // 1 < 2
      expect(v.isValid(GameSettingField.participants), isFalse);
      expect(v.allValid, isFalse);
    });

    test('location_share_zero_is_valid', () {
      final v = _defaults();
      v.activate(GameSettingField.locationShare);
      v.inputDigit(0);
      expect(v.isValid(GameSettingField.locationShare), isTrue);
    });

    test('location_share_and_police_wait_must_be_shorter_than_round', () {
      final v = _defaults();
      // 게임 시간을 10분으로 줄이면 위치 공유 간격의 실질 상한은 9분
      v.activate(GameSettingField.roundDuration);
      v.inputDigit(1);
      v.inputDigit(0);
      expect(v.effectiveMax(GameSettingField.locationShare), 9);
      expect(v.effectiveMax(GameSettingField.policeWait), 9);

      v.activate(GameSettingField.locationShare);
      v.inputDigit(1);
      v.inputDigit(0); // 10 >= 게임 시간 10
      expect(v.isValid(GameSettingField.locationShare), isFalse);
      expect(v.violatesRoundDuration(GameSettingField.locationShare), isTrue);
    });

    test('shrinking_round_invalidates_already_answered_fields', () {
      final v = _defaults();
      v.activate(GameSettingField.policeWait);
      v.inputDigit(9); // 경찰 9분 (게임 30분 → 유효)
      expect(v.allValid, isTrue);

      v.activate(GameSettingField.roundDuration);
      v.inputDigit(1);
      v.inputDigit(0); // 게임 10분 → 경찰 9는 유효, 위치 공유 5도 유효
      expect(v.allValid, isTrue);

      v.activate(GameSettingField.policeWait);
      v.inputDigit(1);
      v.inputDigit(0); // 경찰 10 == 게임 10 → 위반
      expect(v.allValid, isFalse);
    });
  });

  group('five minute round', () {
    test('round_accepts_five_minutes_when_host_sets_up_a_quick_game', () {
      // 쉬는 시간에 5분짜리 짧은 판을 여는 상황. 추천값 5분인 위치 공유와
      // 경찰 시작은 게임 시간보다 짧게 줄여야 방을 만들 수 있다.
      final v = _defaults()..activate(GameSettingField.roundDuration);
      v.inputDigit(5);
      expect(v.isValid(GameSettingField.roundDuration), isTrue);
      expect(v.violatesRoundDuration(GameSettingField.locationShare), isTrue);
      expect(v.violatesRoundDuration(GameSettingField.policeWait), isTrue);

      v.activate(GameSettingField.locationShare);
      v.inputDigit(1);
      v.activate(GameSettingField.policeWait);
      v.inputDigit(1);
      expect(v.allValid, isTrue);
    });

    test('hint_shows_the_allowed_range_when_round_is_four_minutes', () {
      // 5분보다 짧은 판을 열려고 4를 입력한 상황
      final v = _defaults()..activate(GameSettingField.roundDuration);
      v.inputDigit(4);
      expect(
        settingFieldHint(
          ko,
          v,
          GameSettingField.roundDuration,
          gameMode: GameMode.copsAndRobbers,
        ),
        ('게임 시간은 5분부터 60분까지 설정할 수 있어요', true),
      );
    });
  });

  test('hint_says_max_reached_when_host_types_a_ninety_minute_round', () {
    // 예전처럼 90분짜리 긴 판을 열려고 9, 0을 차례로 누른 상황
    final v = _defaults()..activate(GameSettingField.roundDuration);
    v.inputDigit(9);
    v.inputDigit(0); // 90 > 60 → 무시
    expect(v[GameSettingField.roundDuration], 9);
    expect(
      settingFieldHint(
        ko,
        v,
        GameSettingField.roundDuration,
        gameMode: GameMode.copsAndRobbers,
      ),
      ('최대 60분까지 설정할 수 있어요', true),
    );
  });

  test('spec_matches_server_constraints', () {
    // GameSettingsRequest 의 @Min/@Max 안에 있어야 한다. 게임 시간 상한만
    // 앱이 서버(180분)보다 좁다
    expect(GameSettingField.participants.min, 2);
    expect(GameSettingField.participants.max, 50);
    expect(GameSettingField.roundDuration.min, 5);
    expect(GameSettingField.roundDuration.max, 60);
    expect(GameSettingField.locationShare.min, 0);
    expect(GameSettingField.policeWait.min, 1);
  });
}
