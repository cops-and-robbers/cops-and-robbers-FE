import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/community_post_entity.dart';
import 'community_provider.dart';

part 'community_scrap_provider.freezed.dart';
part 'community_scrap_provider.g.dart';

/// 스크랩 목록의 누적 상태
///
/// 피드와 달리 `fetchedAt`이 없다 — 화면을 나가면 provider가 폐기되므로
/// 유효 시간을 잴 대상이 없다.
@freezed
abstract class CommunityScrapState with _$CommunityScrapState {
  const factory CommunityScrapState({
    required List<CommunityPostEntity> items,
    required int? nextCursor,
    required bool hasMore,
    @Default(false) bool isLoadingMore,
  }) = _CommunityScrapState;
}

/// 내 스크랩 목록 상태
///
/// 피드(`CommunityFeedNotifier`)와 나눠 두는 이유: 엔드포인트가 다르고, 커서
/// 타입도 다르고(정수), 서버 정렬이 고정이라 family 키가 필요 없다.
///
/// `keepAlive`를 쓰지 않는다 — 화면을 나가면 폐기하고 다음에 열 때 새로 받는다.
/// 다른 화면에서 스크랩한 글이 이 목록에 없는 채로 남는 문제를 배관 없이 없앤다.
@riverpod
class CommunityScrapNotifier extends _$CommunityScrapNotifier {
  static const _pageSize = 20;

  @override
  FutureOr<CommunityScrapState> build() async {
    final page = await ref
        .watch(communityRepositoryProvider)
        .getScraps(size: _pageSize);
    return CommunityScrapState(
      items: page.items,
      nextCursor: page.nextCursor,
      hasMore: page.hasNext,
    );
  }

  /// 목록을 통째로 갈아엎은 횟수. 날아가 있던 [loadMore] 응답이 자기 요청
  /// 이후에 새로고침이 있었는지 판정하는 데 쓴다.
  int _generation = 0;

  /// 당겨서 새로고침 — 커서를 버리고 첫 장부터 다시 받는다.
  ///
  /// 첫 로드가 실패한 상태에서도 같은 경로로 재시도한다(에러 화면도 당길 수
  /// 있다). 실패는 그대로 던져 화면이 스낵바로 알리게 하고, 상태는 건드리지
  /// 않는다 — 보고 있던 목록을 새로고침 실패로 잃지 않는다.
  Future<void> refresh() async {
    final page = await ref
        .read(communityRepositoryProvider)
        .getScraps(size: _pageSize);
    _generation++;
    state = AsyncData(
      CommunityScrapState(
        items: page.items,
        nextCursor: page.nextCursor,
        hasMore: page.hasNext,
      ),
    );
  }

  /// 다음 페이지를 이어붙인다. 실패해도 보이는 목록은 지우지 않고 다시 던진다.
  Future<void> loadMore() async {
    final current = state.value;
    if (current == null || !current.hasMore || current.isLoadingMore) return;

    state = AsyncData(current.copyWith(isLoadingMore: true));
    final generation = _generation;
    try {
      final page = await ref
          .read(communityRepositoryProvider)
          .getScraps(cursor: current.nextCursor, size: _pageSize);
      // 그 사이 새로고침이 목록을 갈아엎었으면 이 페이지는 사라진 커서에 대한
      // 답이다. 이어붙이면 방금 받은 첫 장 위에 옛 페이지가 겹치고, nextCursor도
      // 새로고침 이전 값으로 되돌아간다. isLoadingMore는 새 상태가 이미 껐다.
      if (!ref.mounted || generation != _generation) return;
      final latest = state.value ?? current;
      state = AsyncData(
        latest.copyWith(
          items: [...latest.items, ...page.items],
          nextCursor: page.nextCursor,
          hasMore: page.hasNext,
          isLoadingMore: false,
        ),
      );
    } catch (_) {
      // 응답 전에 화면을 떠났으면 되돌릴 상태가 없다 (riverpod 3은 폐기 뒤 state 접근을 던진다)
      if (ref.mounted) {
        state = AsyncData(
          (state.value ?? current).copyWith(isLoadingMore: false),
        );
      }
      rethrow;
    }
  }

  /// 상세에서 돌아왔을 때 그 글 하나만 다시 조회해 목록 행에 반영한다.
  ///
  /// 여전히 스크랩 중이면 방금 받아온 fresh 값(좋아요·카운트 포함)으로 그 행을
  /// 갈아끼우고, 해제됐으면 걷어낸다. 목록 전체를 다시 받으면 커서와 스크롤
  /// 위치가 날아간다. 상세가 pop 결과를 돌려주거나 이 notifier를 직접 찾아가는
  /// 배관도 만들지 않는다 — 왕복 1회가 그 둘보다 싸다. 조회가 실패하면
  /// 아무것도 하지 않는다(행을 남긴다).
  Future<void> syncAfterDetail(int postId) async {
    final current = state.value;
    if (current == null) return;

    try {
      final post = await ref.read(communityRepositoryProvider).getPost(postId);
      final latest = state.value ?? current;
      state = AsyncData(
        post.isScrapped
            ? latest.copyWith(
                items: [
                  for (final p in latest.items) p.id == postId ? post : p,
                ],
              )
            : latest.copyWith(
                items: latest.items.where((p) => p.id != postId).toList(),
              ),
      );
    } catch (_) {
      // 삭제된 글이면 404가 온다. 그때도 남겨 둔다 — 목록을 여는 다음 번에
      // 서버가 알아서 빼 준다.
    }
  }
}
