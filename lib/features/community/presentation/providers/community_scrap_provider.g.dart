// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_scrap_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 내 스크랩 목록 상태
///
/// 피드(`CommunityFeedNotifier`)와 나눠 두는 이유: 엔드포인트가 다르고, 커서
/// 타입도 다르고(정수), 서버 정렬이 고정이라 family 키가 필요 없다.
///
/// `keepAlive`를 쓰지 않는다 — 화면을 나가면 폐기하고 다음에 열 때 새로 받는다.
/// 다른 화면에서 스크랩한 글이 이 목록에 없는 채로 남는 문제를 배관 없이 없앤다.

@ProviderFor(CommunityScrapNotifier)
final communityScrapProvider = CommunityScrapNotifierProvider._();

/// 내 스크랩 목록 상태
///
/// 피드(`CommunityFeedNotifier`)와 나눠 두는 이유: 엔드포인트가 다르고, 커서
/// 타입도 다르고(정수), 서버 정렬이 고정이라 family 키가 필요 없다.
///
/// `keepAlive`를 쓰지 않는다 — 화면을 나가면 폐기하고 다음에 열 때 새로 받는다.
/// 다른 화면에서 스크랩한 글이 이 목록에 없는 채로 남는 문제를 배관 없이 없앤다.
final class CommunityScrapNotifierProvider
    extends
        $AsyncNotifierProvider<CommunityScrapNotifier, CommunityScrapState> {
  /// 내 스크랩 목록 상태
  ///
  /// 피드(`CommunityFeedNotifier`)와 나눠 두는 이유: 엔드포인트가 다르고, 커서
  /// 타입도 다르고(정수), 서버 정렬이 고정이라 family 키가 필요 없다.
  ///
  /// `keepAlive`를 쓰지 않는다 — 화면을 나가면 폐기하고 다음에 열 때 새로 받는다.
  /// 다른 화면에서 스크랩한 글이 이 목록에 없는 채로 남는 문제를 배관 없이 없앤다.
  CommunityScrapNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'communityScrapProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$communityScrapNotifierHash();

  @$internal
  @override
  CommunityScrapNotifier create() => CommunityScrapNotifier();
}

String _$communityScrapNotifierHash() =>
    r'0632cae536c7b3e7d56f6fa9227ad055d3719a2c';

/// 내 스크랩 목록 상태
///
/// 피드(`CommunityFeedNotifier`)와 나눠 두는 이유: 엔드포인트가 다르고, 커서
/// 타입도 다르고(정수), 서버 정렬이 고정이라 family 키가 필요 없다.
///
/// `keepAlive`를 쓰지 않는다 — 화면을 나가면 폐기하고 다음에 열 때 새로 받는다.
/// 다른 화면에서 스크랩한 글이 이 목록에 없는 채로 남는 문제를 배관 없이 없앤다.

abstract class _$CommunityScrapNotifier
    extends $AsyncNotifier<CommunityScrapState> {
  FutureOr<CommunityScrapState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<CommunityScrapState>, CommunityScrapState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<CommunityScrapState>, CommunityScrapState>,
              AsyncValue<CommunityScrapState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
