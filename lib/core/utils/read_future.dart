import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

// riverpod 3은 아무도 구독하지 않는 autoDispose provider를 폐기 대상으로 잡아 둔다.
// `await ref.read(x.future)`로 명령처럼 부르면 요청이 도는 중에 폐기될 수 있고,
// 그러면 provider 본문이 응답 뒤에 ref를 쓰는 순간(캐시 무효화 등) 예외로 끊긴다 —
// 서버는 성공했는데 앱은 반영하지 못한다. 그래서 결과가 나올 때까지 구독해 둔다.
//
// async 래퍼로 감싸지 않고 provider의 future를 그대로 돌려준다 — 래퍼가 만든 새
// future는 기다리지 않는 호출부(앱 종료 중 퇴장 등)에서 실패하면 잡히지 않은 예외가 된다.

extension WidgetRefReadFuture on WidgetRef {
  /// [provider]가 끝날 때까지 구독해 두고 그 future를 돌려준다.
  Future<T> readFuture<T>(ProviderListenable<Future<T>> provider) {
    final sub = listenManual(provider, (_, _) {}, onError: (_, _) {});
    final future = sub.read();
    future.whenComplete(sub.close).ignore();
    return future;
  }
}

extension RefReadFuture on Ref {
  /// [provider]가 끝날 때까지 구독해 두고 그 future를 돌려준다.
  Future<T> readFuture<T>(ProviderListenable<Future<T>> provider) {
    final sub = listen(provider, (_, _) {}, onError: (_, _) {});
    final future = sub.read();
    future.whenComplete(sub.close).ignore();
    return future;
  }
}
