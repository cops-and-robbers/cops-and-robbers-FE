import 'dart:typed_data';

import 'package:cops_and_robbers/core/i18n/locale_provider.dart';
import 'package:cops_and_robbers/core/network/dio_client.dart';
import 'package:cops_and_robbers/features/mypage/presentation/pages/language_settings_page.dart';
import 'package:cops_and_robbers/l10n/app_localizations.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 서버 자리. 요청이 나간 순간의 앱 언어를 적는다 —
/// 실제 Dio 인터셉터가 Accept-Language 에 싣는 값이 그것이다.
class _Server implements HttpClientAdapter {
  _Server({this.status = 200});

  final int status;
  final requests = <({String path, String language})>[];
  late ProviderContainer container;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add((
      path: options.path,
      language: container.read(appLocaleProvider).locale.languageCode,
    ));
    return ResponseBody.fromString(
      '{"allowGamePush":true}',
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Future<void> _openPage(WidgetTester tester, _Server server) async {
  SharedPreferences.setMockInitialValues({'app_locale_code': 'ko'});
  final dio = Dio(BaseOptions(baseUrl: 'http://server.test'))
    ..httpClientAdapter = server;
  final container = ProviderContainer(
    overrides: [dioProvider.overrideWithValue(dio)],
  );
  addTearDown(container.dispose);
  server.container = container;
  tester.view.physicalSize = const Size(393 * 3, 852 * 3);
  tester.view.devicePixelRatio = 3.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: ScreenUtilInit(
        designSize: const Size(393, 852),
        builder: (_, _) => const MaterialApp(
          locale: Locale('ko'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: LanguageSettingsPage(),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('tells_the_server_the_new_language_when_english_is_picked', (
    tester,
  ) async {
    // 언어를 바꾸고 바로 앱을 내려도 다음 푸시가 새 언어로 와야 한다
    final server = _Server();
    await _openPage(tester, server);

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    expect(server.requests, [
      (path: '/api/user/agreements/game-push', language: 'en'),
    ]);
  });

  testWidgets('tells_the_server_spanish_when_espanol_is_picked', (
    tester,
  ) async {
    final server = _Server();
    await _openPage(tester, server);

    await tester.tap(find.text('Español'));
    await tester.pumpAndSettle();

    expect(server.requests, [
      (path: '/api/user/agreements/game-push', language: 'es'),
    ]);
  });

  testWidgets('keeps_the_page_working_when_the_server_is_unreachable', (
    tester,
  ) async {
    // 지하철처럼 요청이 실패하는 곳에서 언어를 바꾸는 상황
    final server = _Server(status: 500);
    await _openPage(tester, server);

    await tester.tap(find.text('日本語'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(server.requests.single.language, 'ja');
  });
}
