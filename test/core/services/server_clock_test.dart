import 'dart:io';

import 'package:clock/clock.dart';
import 'package:cops_and_robbers/core/services/server_clock.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final device = DateTime(2026, 12, 22, 15);
  final serverClock = ServerClock.instance;

  setUp(serverClock.reset);

  T atDeviceTime<T>(T Function() body) => withClock(Clock.fixed(device), body);

  DateTime serverAt(int ms) => device.add(Duration(milliseconds: ms));

  String httpDate(int ms) => HttpDate.format(serverAt(ms));

  test('offset_is_zero_when_no_server_time_was_seen', () {
    expect(serverClock.offset, Duration.zero);
  });

  // 폰이 3초 느리다. 늦게 도착한 이벤트일수록 차이가 작게 재진다
  test('offset_follows_the_least_delayed_event_when_delays_differ', () {
    atDeviceTime(() {
      serverClock.observeEvent(serverAt(2700));
      serverClock.observeEvent(serverAt(2950));
      serverClock.observeEvent(serverAt(2400));
    });

    expect(serverClock.offset, const Duration(milliseconds: 2950));
    expect(serverClock.toDevice(serverAt(10000)), serverAt(7050));
  });

  // 게임 중 앱을 다시 켠 폰: 실시간 이벤트 전에 REST 응답만 있다
  test('offset_uses_the_middle_of_the_date_second_when_only_http_was_seen', () {
    atDeviceTime(() => serverClock.observeHttpDate(httpDate(5000)));

    expect(serverClock.offset, const Duration(milliseconds: 5500));
  });

  // Date는 초 단위라, 시계가 맞는 폰까지 흔들면 안 된다
  test('offset_stays_zero_when_http_date_is_within_a_second', () {
    atDeviceTime(() => serverClock.observeHttpDate(httpDate(0)));

    expect(serverClock.offset, Duration.zero);
  });

  // 화면을 끈 채 대기하다 시작 이벤트를 10초 늦게 받은 폰 (시계는 맞다)
  test('offset_ignores_a_stale_event_when_http_date_is_newer', () {
    atDeviceTime(() {
      serverClock.observeHttpDate(httpDate(0));
      serverClock.observeEvent(serverAt(-10000));
    });

    expect(serverClock.offset, Duration.zero);
  });

  // 시계가 맞는 폰: 이벤트는 10초 늦고 Date는 버려진 초 때문에 0.9초 작다
  test('offset_stays_zero_when_stale_event_loses_to_http_within_a_second', () {
    atDeviceTime(() {
      serverClock.observeHttpDate(httpDate(-900));
      serverClock.observeEvent(serverAt(-10000));
    });

    expect(serverClock.offset, Duration.zero);
  });

  test('offset_uses_the_middle_of_the_date_second_when_event_is_stale', () {
    atDeviceTime(() {
      serverClock.observeHttpDate(httpDate(5000));
      serverClock.observeEvent(serverAt(-10000));
    });

    expect(serverClock.offset, const Duration(milliseconds: 5500));
  });

  // 평소의 지터: Date가 이벤트보다 조금 클 때 0.5초를 더하면 더 틀어진다
  test('offset_takes_http_as_is_when_it_is_barely_above_the_event', () {
    atDeviceTime(() {
      serverClock.observeEvent(serverAt(2950));
      serverClock.observeHttpDate(httpDate(3000));
    });

    expect(serverClock.offset, const Duration(seconds: 3));
  });

  test('offset_is_zero_again_when_reset', () {
    atDeviceTime(() => serverClock.observeEvent(serverAt(3000)));

    serverClock.reset();

    expect(serverClock.offset, Duration.zero);
  });

  test('broken_date_header_is_ignored', () {
    atDeviceTime(() {
      serverClock.observeHttpDate('not a date');
      serverClock.observeHttpDate(null);
    });

    expect(serverClock.offset, Duration.zero);
  });
}
