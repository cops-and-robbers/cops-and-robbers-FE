import 'dart:async';

import 'package:cops_and_robbers/core/utils/read_future.dart';
import 'package:cops_and_robbers/features/session/data/datasources/session_remote_datasource.dart';
import 'package:cops_and_robbers/features/session/data/models/leave_game_response.dart';
import 'package:cops_and_robbers/features/session/presentation/providers/session_provider.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

// 구독 없이 부르면 요청 도중 provider가 폐기돼 깨지는 경우는 방장의 모드 변경
// 흐름이 잡는다 (game_settings_page_shrink_test.dart의
// host_switching_500m_room_to_hide_and_seek_...). 여기서는 readFuture가 돌려주는
// future가 호출부에 어떻게 전달되는지만 본다.

/// HTTP 경계만 가짜로 둔다. 퇴장 응답은 테스트가 풀어 줄 때까지 붙든다.
class _SlowSessionApi implements SessionRemoteDataSource {
  final leaveResponse = Completer<LeaveGameResponse>();
  final leftGameIds = <int>[];

  @override
  Future<LeaveGameResponse> leaveGame(int gameId) {
    leftGameIds.add(gameId);
    return leaveResponse.future;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

/// 대기방처럼 퇴장 provider를 watch 하지 않고 버튼에서 명령으로만 부르는 화면.
Future<WidgetRef> _pumpScreen(WidgetTester tester, _SlowSessionApi api) async {
  late WidgetRef ref;
  await tester.pumpWidget(
    ProviderScope(
      retry: (_, _) => null, // 앱(main.dart)과 같이 자동 재시도를 끈다
      overrides: [sessionRemoteDataSourceProvider.overrideWithValue(api)],
      child: Consumer(
        builder: (_, r, _) {
          ref = r;
          return const SizedBox();
        },
      ),
    ),
  );
  return ref;
}

/// 서버 응답이 오기까지 화면이 몇 프레임 더 그려진다.
Future<void> _letFramesPass(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
}

DioException _networkDown() => DioException.connectionError(
  requestOptions: RequestOptions(path: '/api/games/7/leave'),
  reason: 'network is unreachable',
);

void main() {
  // 대기방에서 "나가기"를 누르고 서버 응답을 기다리는 방장 — 응답이 느려 그 사이
  // 화면이 몇 프레임 더 그려져도 퇴장 결과를 받아 홈으로 갈 수 있어야 한다.
  testWidgets('delivers_the_leave_result_when_the_server_answers_slowly', (
    tester,
  ) async {
    final api = _SlowSessionApi();
    final ref = await _pumpScreen(tester, api);

    LeaveGameResponse? result;
    unawaited(
      ref.readFuture(leaveGameProvider(7).future).then((r) => result = r),
    );
    await _letFramesPass(tester);
    api.leaveResponse.complete(
      const LeaveGameResponse(leftUserId: 1, remainingCount: 3),
    );
    await _letFramesPass(tester);

    expect(result?.remainingCount, 3);
    expect(api.leftGameIds, [7]);
  });

  // 대기방에서 앱을 꺼 버린 참가자 — 종료 직전 퇴장 요청을 기다리지 않고 보내는데,
  // 이미 통신이 끊겨 요청이 실패한다. 받아 줄 화면이 없으므로 잡히지 않은 오류가
  // 되면 안 된다 (Crashlytics에 치명 오류로 쌓인다).
  testWidgets(
    'stays_quiet_when_an_unawaited_leave_fails_while_the_app_is_closing',
    (tester) async {
      final api = _SlowSessionApi();
      final ref = await _pumpScreen(tester, api);

      unawaited(ref.readFuture(leaveGameProvider(7).future));
      await tester.pump();
      api.leaveResponse.completeError(_networkDown());
      await _letFramesPass(tester);

      expect(api.leftGameIds, [7]); // 요청은 나갔다
      expect(tester.takeException(), isNull);
    },
  );

  // 같은 실패라도 결과를 기다리는 화면(나가기 버튼)은 그 오류를 받아 안내해야 한다.
  testWidgets('surfaces_the_failure_to_a_caller_that_awaits_the_leave', (
    tester,
  ) async {
    final api = _SlowSessionApi();
    final ref = await _pumpScreen(tester, api);

    Object? failure;
    unawaited(
      ref
          .readFuture(leaveGameProvider(7).future)
          .then((_) {}, onError: (Object e) => failure = e),
    );
    await tester.pump();
    api.leaveResponse.completeError(_networkDown());
    await _letFramesPass(tester);

    expect(failure, isA<DioException>());
  });
}
