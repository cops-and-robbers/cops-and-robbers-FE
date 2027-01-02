import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/features/game/presentation/providers/game_event_provider.dart';
import 'package:cops_and_robbers/features/session/data/models/game_settings_response.dart';
import 'package:cops_and_robbers/features/session/domain/entities/wanted_settings.dart';
import 'package:cops_and_robbers/features/session/presentation/providers/game_participant_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _wanted = WantedSettings(
  rounds: 7,
  roundSeconds: 180,
  headStartSeconds: 30,
  revealIntervalSeconds: 90,
);

/// 현상수배 방. 분 필드는 서버에 보내는 자리 채움 값(30/5/5)이다.
GameParticipantInfo _info({
  GameMode gameMode = GameMode.wanted,
  WantedSettings? wanted = _wanted,
  int? wantedRound,
  String? gameStartTime,
}) => GameParticipantInfo(
  gameId: 1,
  team: 'POLICE',
  nickname: '보안관',
  gameMode: gameMode,
  wanted: wanted,
  wantedRound: wantedRound,
  gameStartTime: gameStartTime,
  roundTimeMinutes: 30,
  policeWaitMinutes: 5,
  locationRevealIntervalMinutes: 5,
);

void main() {
  test('chaserWait_is_60_seconds_when_first_round_head_start_is_30', () {
    expect(_info(wantedRound: 1).chaserWait, const Duration(seconds: 60));
    // 판 정보가 아직 안 온 상태는 1판으로 본다
    expect(_info().chaserWait, const Duration(seconds: 60));
  });

  test('chaserWait_is_head_start_when_later_round', () {
    expect(_info(wantedRound: 2).chaserWait, const Duration(seconds: 30));
  });

  test('roundLength_adds_head_start_when_wanted', () {
    expect(_info(wantedRound: 2).roundLength, const Duration(seconds: 210));
    expect(_info(wantedRound: 2).revealInterval, const Duration(seconds: 90));
  });

  test('times_follow_minute_fields_when_mode_is_not_wanted', () {
    // 현상수배를 골랐다가 경찰과 도둑으로 되돌린 방 — 남은 wanted 값은 보지 않는다
    final info = _info(gameMode: GameMode.copsAndRobbers);

    expect(info.chaserWait, const Duration(minutes: 5));
    expect(info.roundLength, const Duration(minutes: 30));
    expect(info.revealInterval, const Duration(minutes: 5));
  });

  test('times_fall_back_to_minute_fields_when_wanted_settings_are_missing', () {
    final info = _info(wanted: null);

    expect(info.chaserWait, const Duration(minutes: 5));
    expect(info.roundLength, const Duration(minutes: 30));
    expect(info.revealInterval, const Duration(minutes: 5));
  });

  test('sheriff_cannot_arrest_until_first_round_minimum_wait_passes', () {
    // 시작 40초 뒤 — 1판은 60초를 기다리고, 2판부터는 설정값 30초만 기다린다
    final startedAt = DateTime.now()
        .subtract(const Duration(seconds: 40))
        .toUtc()
        .toIso8601String();
    const state = GameEventState();

    expect(
      state.canPoliceArrest(
        participantInfo: _info(wantedRound: 1, gameStartTime: startedAt),
      ),
      isFalse,
    );
    expect(
      state.canPoliceArrest(
        participantInfo: _info(wantedRound: 2, gameStartTime: startedAt),
      ),
      isTrue,
    );
  });

  test('round_start_time_is_kept_when_lobby_settings_arrive_again', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final notifier = container.read(gameParticipantProvider.notifier);
    notifier.setGameInfo(gameId: 1, nickname: '보안관', gameMode: GameMode.wanted);
    notifier.setRound(wantedRound: 2, startTime: '2026-12-31T10:05:00+09:00');

    // 설정 재조회는 첫 판 시작 시각을 다시 들고 온다
    final settings = GameSettingsResponse.fromJson({
      'roundDurationMinutes': 30,
      'locationRevealIntervalMinutes': 5,
      'policeWaitMinutes': 5,
      'maxParticipants': 10,
      'gameMode': 'WANTED',
      'gameStartTime': '2026-12-31T10:00:00+09:00',
      'wanted': {
        'rounds': 7,
        'roundSeconds': 180,
        'headStartSeconds': 30,
        'revealIntervalSeconds': 90,
      },
    });
    notifier.initFromLobby(participantId: 5, wanted: settings.wanted);
    notifier.setGameStartTime(settings.gameStartTime!);

    final info = container.read(gameParticipantProvider)!;
    expect(info.gameStartTime, '2026-12-31T10:05:00+09:00');
    expect(info.wantedRound, 2);
    expect(info.wanted, _wanted);
  });
}
