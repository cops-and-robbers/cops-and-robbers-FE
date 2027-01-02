import 'package:cops_and_robbers/features/session/domain/entities/wanted_settings.dart';
import 'package:flutter_test/flutter_test.dart';

/// 판 수·시간만 바꿔 보는 설정. 나머지는 추천값(180초/30초/60초)이다.
WantedSettings _settings({
  int rounds = 7,
  int roundSeconds = 180,
  int headStartSeconds = 30,
  int revealIntervalSeconds = 60,
}) => WantedSettings(
  rounds: rounds,
  roundSeconds: roundSeconds,
  headStartSeconds: headStartSeconds,
  revealIntervalSeconds: revealIntervalSeconds,
);

void main() {
  test('recommended_uses_seven_rounds_when_ten_participants', () {
    expect(WantedSettings.recommended(participants: 10), _settings());
  });

  test('recommended_limits_rounds_when_fewer_than_seven_participants', () {
    // 친구 5명이 모인 방 — 한 사람이 한 번씩이면 5판
    expect(WantedSettings.recommended(participants: 5), _settings(rounds: 5));
  });

  test('fitted_lowers_reveal_interval_when_round_is_two_minutes', () {
    // 2분 판에 1분 공개는 3분의 1(40초)을 넘는다
    expect(
      _settings(roundSeconds: 120).fitted(participants: 10),
      _settings(roundSeconds: 120, revealIntervalSeconds: 30),
    );
  });

  test('fitted_lowers_head_start_when_over_half_of_round', () {
    // 2분 30초 판에 도망 1분 30초 — 절반(75초)을 30초 단위로 내려 60초
    expect(
      _settings(
        roundSeconds: 150,
        headStartSeconds: 90,
      ).fitted(participants: 10),
      _settings(
        roundSeconds: 150,
        headStartSeconds: 60,
        revealIntervalSeconds: 30,
      ),
    );
  });

  test('fitted_cuts_rounds_when_total_exceeds_an_hour', () {
    // 30명 방에서 10분짜리 20판은 3시간 20분 — 도망 시간까지 1시간 안인 5판으로 줄인다
    expect(
      _settings(rounds: 20, roundSeconds: 600).fitted(participants: 30),
      _settings(rounds: 5, roundSeconds: 600),
    );
  });

  test('fitted_counts_head_start_in_the_hour_when_many_short_rounds', () {
    // 3분 20판은 수배 시간만 1시간이지만, 판마다 도망 30초와 유예 10초가 더 붙는다
    expect(
      _settings(rounds: 50).fitted(participants: 50),
      _settings(rounds: 16),
    );
  });

  test(
    'estimatedSeconds_gives_first_round_one_minute_when_head_start_short',
    () {
      // 7판 x (도망 30초 + 수배 3분 + 유예 10초) + 첫 판 도망 30초 더 = 26분 10초
      expect(_settings().estimatedSeconds, 26 * 60 + 10);
    },
  );

  test('estimatedSeconds_uses_head_start_everywhere_when_over_one_minute', () {
    expect(
      _settings(headStartSeconds: 90).estimatedSeconds,
      7 * (90 + 180 + 10),
    );
  });

  test('fitted_lowers_head_start_when_four_rounds_would_exceed_an_hour', () {
    // 10분 판에 도망 5분이면 서버 계산으로 3판밖에 안 들어간다 — 최소 4판이 되게 도망을 줄인다
    expect(
      _settings(
        rounds: 4,
        roundSeconds: 600,
        headStartSeconds: 300,
      ).fitted(participants: 10),
      _settings(rounds: 4, roundSeconds: 600, headStartSeconds: 270),
    );
  });

  test('fitted_result_is_accepted_by_server_rules_for_every_time_pair', () {
    for (var round = 120; round <= 600; round += 30) {
      for (var headStart = 30; headStart <= 300; headStart += 30) {
        final s = _settings(
          rounds: 50,
          roundSeconds: round,
          headStartSeconds: headStart,
        ).fitted(participants: 50);
        // 서버 `WantedSettings.maxPlaySeconds`
        final firstExtra = s.headStartSeconds < 60
            ? 60 - s.headStartSeconds
            : 0;
        final server =
            s.rounds * (s.headStartSeconds + s.roundSeconds + 10) + firstExtra;
        expect(server, lessThanOrEqualTo(3600), reason: '$s');
        expect(s.rounds, greaterThanOrEqualTo(4), reason: '$s');
      }
    }
  });

  test('fitted_lowers_rounds_when_people_left_the_room', () {
    // 7판으로 정한 뒤 두 명이 나가 5명이 됐다
    expect(_settings().fitted(participants: 5), _settings(rounds: 5));
  });
}
