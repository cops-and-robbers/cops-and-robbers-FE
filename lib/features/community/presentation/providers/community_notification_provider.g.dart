// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_notification_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 내 알림함 목록 상태
///
/// `keepAlive`를 쓰지 않는다 — 화면을 나가면 폐기하고 다음에 열 때 새로 받는다.

@ProviderFor(CommunityNotificationNotifier)
final communityNotificationProvider = CommunityNotificationNotifierProvider._();

/// 내 알림함 목록 상태
///
/// `keepAlive`를 쓰지 않는다 — 화면을 나가면 폐기하고 다음에 열 때 새로 받는다.
final class CommunityNotificationNotifierProvider
    extends
        $AsyncNotifierProvider<
          CommunityNotificationNotifier,
          CommunityNotificationState
        > {
  /// 내 알림함 목록 상태
  ///
  /// `keepAlive`를 쓰지 않는다 — 화면을 나가면 폐기하고 다음에 열 때 새로 받는다.
  CommunityNotificationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'communityNotificationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$communityNotificationNotifierHash();

  @$internal
  @override
  CommunityNotificationNotifier create() => CommunityNotificationNotifier();
}

String _$communityNotificationNotifierHash() =>
    r'cb318f95de3e8986dc844e626cc1be58f4ebc7ee';

/// 내 알림함 목록 상태
///
/// `keepAlive`를 쓰지 않는다 — 화면을 나가면 폐기하고 다음에 열 때 새로 받는다.

abstract class _$CommunityNotificationNotifier
    extends $AsyncNotifier<CommunityNotificationState> {
  FutureOr<CommunityNotificationState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<CommunityNotificationState>,
              CommunityNotificationState
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<CommunityNotificationState>,
                CommunityNotificationState
              >,
              AsyncValue<CommunityNotificationState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// 안 읽은 알림 개수 (종 아이콘 배지용)
///
/// 커뮤니티 페이지가 항상 watch하므로 `keepAlive`를 쓰지 않는다 — 알림함을
/// 열었다 나올 때 [invalidate]해 다시 받으면 배지가 즉시 내려간다.

@ProviderFor(communityNotificationUnreadCount)
final communityNotificationUnreadCountProvider =
    CommunityNotificationUnreadCountProvider._();

/// 안 읽은 알림 개수 (종 아이콘 배지용)
///
/// 커뮤니티 페이지가 항상 watch하므로 `keepAlive`를 쓰지 않는다 — 알림함을
/// 열었다 나올 때 [invalidate]해 다시 받으면 배지가 즉시 내려간다.

final class CommunityNotificationUnreadCountProvider
    extends $FunctionalProvider<AsyncValue<int>, int, FutureOr<int>>
    with $FutureModifier<int>, $FutureProvider<int> {
  /// 안 읽은 알림 개수 (종 아이콘 배지용)
  ///
  /// 커뮤니티 페이지가 항상 watch하므로 `keepAlive`를 쓰지 않는다 — 알림함을
  /// 열었다 나올 때 [invalidate]해 다시 받으면 배지가 즉시 내려간다.
  CommunityNotificationUnreadCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'communityNotificationUnreadCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$communityNotificationUnreadCountHash();

  @$internal
  @override
  $FutureProviderElement<int> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<int> create(Ref ref) {
    return communityNotificationUnreadCount(ref);
  }
}

String _$communityNotificationUnreadCountHash() =>
    r'd3caa12522083c8fea2acc674cbba1a72dd80282';
