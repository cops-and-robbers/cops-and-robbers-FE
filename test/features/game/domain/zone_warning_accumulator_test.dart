import 'package:cops_and_robbers/features/game/domain/zone_warning_accumulator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final t0 = DateTime(2026, 11, 8, 12, 10);
  DateTime sec(num s) => t0.add(Duration(milliseconds: (s * 1000).round()));

  test('robber_outside_for_20_seconds_gets_first_warning', () {
    final acc = ZoneWarningAccumulator()
      ..update(countsAsOutside: true, at: sec(0))
      ..update(countsAsOutside: true, at: sec(20));
    expect(acc.warnings, 1);
    expect(acc.untilNextWarning, const Duration(seconds: 20));
  });

  test('stepping_in_and_out_keeps_adding_outside_time', () {
    // 밖 12초 → 안 10초 → 밖 8초 = 누적 20초
    final acc = ZoneWarningAccumulator()
      ..update(countsAsOutside: true, at: sec(0))
      ..update(countsAsOutside: false, at: sec(12))
      ..update(countsAsOutside: true, at: sec(22))
      ..update(countsAsOutside: true, at: sec(30));
    expect(acc.outsideSeconds, 20);
    expect(acc.warnings, 1);
  });

  test('coming_back_inside_does_not_reset_outside_time', () {
    final acc = ZoneWarningAccumulator()
      ..update(countsAsOutside: true, at: sec(0))
      ..update(countsAsOutside: false, at: sec(30))
      ..update(countsAsOutside: false, at: sec(300));
    expect(acc.outsideSeconds, 30);
  });

  test('one_minute_outside_requires_force_arrest', () {
    final acc = ZoneWarningAccumulator()
      ..update(countsAsOutside: true, at: sec(0))
      ..update(countsAsOutside: true, at: sec(59));
    expect(acc.shouldForceArrest, isFalse);
    acc.update(countsAsOutside: true, at: sec(60));
    expect(acc.shouldForceArrest, isTrue);
    expect(acc.warnings, 3);
  });

  test('warnings_reaches_max_when_outside_for_60_seconds_total', () {
    // 경계를 25초 넘었다 돌아온 뒤 다시 35초 — 한 번에 1분을 안 채워도 합쳐서 잡힌다
    final acc = ZoneWarningAccumulator()
      ..update(countsAsOutside: true, at: sec(0))
      ..update(countsAsOutside: false, at: sec(25));
    expect(acc.warnings, 1);
    acc
      ..update(countsAsOutside: true, at: sec(100))
      ..update(countsAsOutside: true, at: sec(135));
    expect(acc.outsideSeconds, 60);
    expect(acc.shouldForceArrest, isTrue);
  });

  test('reset_after_force_arrest_counts_from_zero', () {
    final acc = ZoneWarningAccumulator()
      ..update(countsAsOutside: true, at: sec(0))
      ..update(countsAsOutside: true, at: sec(60))
      ..reset()
      ..update(countsAsOutside: true, at: sec(200))
      ..update(countsAsOutside: true, at: sec(210));
    expect(acc.outsideSeconds, 10);
    expect(acc.warnings, 0);
  });

  test('time_spent_jailed_after_pause_is_not_counted', () {
    // 구역 밖에서 30초 있다 경찰에게 잡혀 10분 수감 → 탈옥 직후 밖
    final acc = ZoneWarningAccumulator()
      ..update(countsAsOutside: true, at: sec(0))
      ..update(countsAsOutside: true, at: sec(30))
      ..pause()
      ..update(countsAsOutside: true, at: sec(630));
    expect(acc.outsideSeconds, 30);
  });

  test('restored_seconds_continue_after_app_restart', () {
    final acc = ZoneWarningAccumulator(outsideSeconds: 25);
    expect(acc.warnings, 1);
    expect(acc.untilNextWarning, const Duration(seconds: 15));
  });

  test('warnings_stay_when_phone_clock_is_corrected_backwards_outside', () {
    // 밖에서 40초 버틴 뒤 폰이 네트워크 시각으로 30초 뒤로 보정된다
    final acc = ZoneWarningAccumulator()
      ..update(countsAsOutside: true, at: sec(0))
      ..update(countsAsOutside: true, at: sec(40))
      ..update(countsAsOutside: true, at: sec(10));
    expect(acc.outsideSeconds, 40);
    expect(acc.warnings, 2);
  });
}
