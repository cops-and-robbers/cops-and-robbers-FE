import 'dart:typed_data';

import 'package:cops_and_robbers/core/network/api_log_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

/// 네트워크 자리. 요청마다 정해 둔 상태 코드와 본문으로 답한다.
class _FakeAdapter implements HttpClientAdapter {
  int status = 200;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async => ResponseBody.fromString(
    '{"accountToken":"secret-value"}',
    status,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );

  @override
  void close({bool force = false}) {}
}

void main() {
  late List<String> logs;
  late _FakeAdapter adapter;
  late Dio dio;

  setUp(() {
    logs = [];
    adapter = _FakeAdapter();
    dio = Dio(BaseOptions(baseUrl: 'https://example.com'))
      ..httpClientAdapter = adapter
      ..interceptors.add(ApiLogInterceptor(logPrint: (o) => logs.add('$o')));
  });

  // 개발자가 결제를 시험하며 콘솔 로그를 이슈에 붙여도 구매 토큰이 새지 않아야 한다
  for (final status in [200, 500]) {
    test(
      'purchase_secrets_are_not_logged_when_server_returns_$status',
      () async {
        adapter.status = status;

        try {
          await dio.post(
            '/api/purchases/google',
            data: {'purchaseToken': 'secret-value'},
          );
        } on DioException catch (_) {}

        expect(logs.join('\n'), isNot(contains('secret-value')));
        expect(logs.join('\n'), contains('/api/purchases/google'));
      },
    );
  }

  // 다른 API는 지금처럼 본문까지 보여야 디버깅할 수 있다
  test('body_is_logged_when_request_is_not_a_purchase', () async {
    await dio.post('/api/games', data: {'name': 'secret-value'});

    expect(logs.join('\n'), contains('secret-value'));
  });
}
