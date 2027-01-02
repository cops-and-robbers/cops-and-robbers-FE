import 'dart:math' as math;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'wanted_settings.freezed.dart';
part 'wanted_settings.g.dart';

/// 현상수배 방 설정. 시간은 모두 초 단위다 (서버 `wanted` 블록).
@freezed
abstract class WantedSettings with _$WantedSettings {
  const WantedSettings._();

  /// 방을 만들 때 처음 잡아 두는 구역 반지름
  static const double defaultRadiusInMeters = 200;

  const factory WantedSettings({
    /// 판 수
    required int rounds,

    /// 수배 시간 — 도망 시간은 들어 있지 않다
    required int roundSeconds,

    /// 도망 시간 — 보안관이 출동하기 전
    required int headStartSeconds,

    /// 수배범 위치 공개 간격
    required int revealIntervalSeconds,
  }) = _WantedSettings;

  /// 방을 만들 때 채워 두는 추천값
  factory WantedSettings.recommended({required int participants}) =>
      WantedSettings(
        rounds: math.min(7, participants),
        roundSeconds: 180,
        headStartSeconds: 30,
        revealIntervalSeconds: 60,
      );

  factory WantedSettings.fromJson(Map<String, dynamic> json) =>
      _$WantedSettingsFromJson(json);

  /// 수배 시간이 끝난 뒤 검거를 더 받는 시간(초)
  static const int _graceSeconds = 10;
  static const int _maxPlaySeconds = 60 * 60;
  static const int _minRounds = 4;

  /// 모든 판을 끝까지 했을 때 걸리는 시간(초). 첫 판의 도망 시간은 1분 이상이다.
  /// 서버가 60분 제한을 재는 식(`maxPlaySeconds`)과 같아야 저장이 거절되지 않는다.
  int get estimatedSeconds =>
      rounds * (headStartSeconds + roundSeconds + _graceSeconds) +
      math.max<int>(0, 60 - headStartSeconds);

  /// [estimatedSeconds]를 분으로 올림 — "약 N분"이 실제보다 짧지 않게 한다
  int get estimatedMinutes => (estimatedSeconds + 59) ~/ 60;

  /// 인원과 수배 시간에 맞춰 범위를 벗어난 값을 당긴다.
  WantedSettings fitted({required int participants}) {
    int step(int value, int min, int max) =>
        (value ~/ 30 * 30).clamp(min, max ~/ 30 * 30);
    final seconds = step(roundSeconds, 120, 600);
    final people = participants.clamp(4, 50);
    // 최소 판 수도 1시간에 들어가야 한다 — 10분 판은 도망 시간을 절반까지 못 쓴다
    final headStart = step(
      headStartSeconds,
      30,
      math.min(
        seconds ~/ 2,
        _maxPlaySeconds ~/ _minRounds - _graceSeconds - seconds,
      ),
    );
    // 1시간을 넘으면 판 수를 줄인다 ([estimatedSeconds])
    final maxRounds =
        (_maxPlaySeconds - math.max<int>(0, 60 - headStart)) ~/
        (headStart + seconds + _graceSeconds);
    return WantedSettings(
      rounds: math.min(rounds.clamp(_minRounds, people), maxRounds),
      roundSeconds: seconds,
      headStartSeconds: headStart,
      revealIntervalSeconds: step(revealIntervalSeconds, 30, seconds ~/ 3),
    );
  }
}
