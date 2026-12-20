import 'dart:async';

import 'package:cops_and_robbers/core/utils/provider_gone.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// 응답이 온 뒤 상태를 바꾸는, 앱의 Notifier들과 같은 모양.
class _SlowNotifier extends Notifier<int> {
  @override
  int build() => 0;

  Future<void> applyWhenDone(Future<void> response) async {
    await response;
    state = 1;
  }
}

final _slowProvider = NotifierProvider.autoDispose<_SlowNotifier, int>(
  _SlowNotifier.new,
);

void main() {
  // 공지 2페이지를 누르고 응답 전에 뒤로 간 사용자 — 늦게 온 응답이 폐기된
  // provider의 state를 바꾸려다 riverpod 예외가 난다.
  test(
    'recognizes_the_error_when_a_response_arrives_after_the_screen_is_gone',
    () async {
      final container = ProviderContainer();
      final response = Completer<void>();
      final pending = container
          .read(_slowProvider.notifier)
          .applyWhenDone(response.future);

      container.dispose();
      response.complete();

      Object? thrown;
      try {
        await pending;
      } catch (e) {
        thrown = e;
      }
      expect(thrown, isNotNull);
      expect(isProviderGoneError(thrown!), isTrue);
    },
  );

  // 서버가 500을 준 것 같은 진짜 실패는 삼키면 안 된다.
  test('does_not_recognize_ordinary_failures', () {
    expect(isProviderGoneError(StateError('server exploded')), isFalse);
    expect(isProviderGoneError(TimeoutException('slow')), isFalse);
  });
}
