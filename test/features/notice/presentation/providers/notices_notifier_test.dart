import 'dart:async';

import 'package:cops_and_robbers/core/network/models/page_info_model.dart';
import 'package:cops_and_robbers/features/notice/data/datasources/notice_remote_datasource.dart';
import 'package:cops_and_robbers/features/notice/data/models/notice_response_model.dart';
import 'package:cops_and_robbers/features/notice/presentation/providers/notice_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// HTTP 경계만 가짜로 둔다. 2페이지 이후 응답은 테스트가 풀어 줄 때까지 붙든다.
class _SlowNoticeRemoteDataSource implements NoticeRemoteDataSource {
  final laterPages = Completer<void>();
  final requestedPages = <int>[];

  @override
  Future<NoticeListResponseModel> getNotices({
    required int page,
    required int size,
    required String language,
    String? category,
  }) async {
    requestedPages.add(page);
    if (page > 0) await laterPages.future;
    return NoticeListResponseModel(
      content: [
        NoticeResponseModel.fromJson({
          'id': page + 1,
          'title': '공지 ${page + 1}',
          'content': '본문',
          'pinned': false,
          'createdAt': '2026-10-27T10:00:00+09:00',
          'updatedAt': '2026-10-27T10:00:00+09:00',
        }),
      ],
      page: PageInfoModel(
        size: size,
        number: page,
        totalElements: 2,
        totalPages: 2,
      ),
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  // 공지 목록에서 2페이지를 누른 뒤 응답을 기다리지 않고 뒤로 간 사용자.
  // 화면이 `fetchPage`를 기다리지 않고 부르므로, 여기서 예외가 나면 잡히지 않은
  // 오류로 올라간다 (riverpod 3은 폐기된 Notifier의 state를 건드리면 던진다).
  test('finishes_quietly_when_the_next_page_arrives_after_the_notice_screen_is_closed', () async {
    final remote = _SlowNoticeRemoteDataSource();
    final container = ProviderContainer(
      overrides: [noticeRemoteDataSourceProvider.overrideWithValue(remote)],
    );
    final screen = container.listen(noticesProvider, (_, _) {});
    await container.read(noticesProvider.future);
    final pending = container.read(noticesProvider.notifier).fetchPage(1);

    screen.close();
    container.dispose();
    remote.laterPages.complete();

    await expectLater(pending, completes);
    expect(remote.requestedPages, [0, 1]); // 2페이지 요청은 실제로 나갔다
  });

  // 같은 흐름인데 화면에 남아 있던 사용자 — 2페이지가 그대로 반영된다 (양성 대조).
  test(
    'shows_the_next_page_when_the_user_stays_on_the_notice_screen',
    () async {
      final remote = _SlowNoticeRemoteDataSource();
      final container = ProviderContainer(
        overrides: [noticeRemoteDataSourceProvider.overrideWithValue(remote)],
      );
      addTearDown(container.dispose);
      container.listen(noticesProvider, (_, _) {});
      await container.read(noticesProvider.future);
      final pending = container.read(noticesProvider.notifier).fetchPage(1);

      remote.laterPages.complete();
      await pending;

      final page = container.read(noticesProvider).requireValue;
      expect(page.currentPage, 1);
      expect(page.items.single.id, 2);
    },
  );
}
