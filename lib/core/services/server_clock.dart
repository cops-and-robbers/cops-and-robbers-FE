import 'dart:io';

import 'package:clock/clock.dart';

/// 서버 시각 − 기기 시각.
///
/// 출동 카운팅처럼 여러 폰이 같은 순간에 맞춰야 하는 시각을 폰 시계 기준으로 옮긴다.
/// 잰 값은 전달 지연만큼 실제보다 작아지므로 가장 큰 값이 가장 정확하다.
class ServerClock {
  ServerClock._();

  static final ServerClock instance = ServerClock._();

  /// 실시간 이벤트 `timestamp`로 잰 값 (밀리초 단위)
  Duration? _event;

  /// HTTP `Date` 헤더로 잰 값 (초 단위로 버려져 최대 1초 작다)
  Duration? _http;

  Duration get offset {
    final event = _event;
    final http = _http;
    if (event == null) return http == null ? Duration.zero : _fromHttp(http);
    if (http == null || http <= event) return event;
    // 1초 넘게 벌어지면 이벤트가 늦게 온 것이다 (화면이 꺼져 있던 폰 등)
    return http - event > const Duration(seconds: 1) ? _fromHttp(http) : http;
  }

  /// 늦지 않은 이벤트가 없을 때. 버려진 초의 가운데로 보고,
  /// 1초 안쪽은 맞는 시계로 보고 건드리지 않는다.
  static Duration _fromHttp(Duration http) {
    final middle = http + const Duration(milliseconds: 500);
    return middle.abs() > const Duration(seconds: 1) ? middle : Duration.zero;
  }

  /// 실시간으로 받은 이벤트에만 부른다 — 복원한 과거 기록은 넣지 않는다.
  void observeEvent(DateTime? serverTime) {
    if (serverTime == null) return;
    _event = _larger(_event, serverTime.difference(clock.now()));
  }

  void observeHttpDate(String? header) {
    if (header == null) return;
    try {
      _http = _larger(_http, HttpDate.parse(header).difference(clock.now()));
    } on HttpException {
      // 형식이 다른 헤더는 버린다 — 보정 없이 기기 시계를 쓴다
    }
  }

  /// 서버가 내려준 시각을 이 폰 시계 기준으로 옮긴다.
  DateTime toDevice(DateTime serverTime) => serverTime.subtract(offset);

  /// 대기실에 새로 들어갈 때 지운다 — 그사이 폰 시계를 고치면 옛 값이 틀린다.
  void reset() {
    _event = null;
    _http = null;
  }

  static Duration _larger(Duration? current, Duration next) =>
      current == null || next > current ? next : current;
}
