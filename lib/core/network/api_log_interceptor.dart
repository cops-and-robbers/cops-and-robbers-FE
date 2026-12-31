import 'package:dio/dio.dart';

/// 디버그용 API 로그
///
/// 구매 API는 구매 토큰, 거래 번호, 결제용 UUID를 주고받으므로 본문을 남기지
/// 않고 경로와 상태 코드만 적는다.
class ApiLogInterceptor extends LogInterceptor {
  ApiLogInterceptor({required super.logPrint})
    : super(requestBody: true, responseHeader: false, responseBody: true);

  static bool _isPurchase(RequestOptions o) =>
      o.path.startsWith('/api/purchases');

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (!_isPurchase(options)) return super.onRequest(options, handler);
    logPrint('*** ${options.method} ${options.path} (본문 숨김)');
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final options = response.requestOptions;
    if (!_isPurchase(options)) return super.onResponse(response, handler);
    logPrint('*** ${options.path} → ${response.statusCode} (본문 숨김)');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final options = err.requestOptions;
    if (!_isPurchase(options)) return super.onError(err, handler);
    logPrint('*** ${options.path} → ${err.response?.statusCode ?? err.type}');
    handler.next(err);
  }
}
