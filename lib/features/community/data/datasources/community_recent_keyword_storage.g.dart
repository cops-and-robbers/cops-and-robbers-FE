// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_recent_keyword_storage.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 최근 검색어 저장소 Provider
///
/// SharedPreferences는 시스템 경계라 여기서 한 번 갈라 둔다 — 테스트는 이
/// provider만 갈아끼우면 플랫폼 채널을 건드리지 않는다.

@ProviderFor(communityRecentKeywordStorage)
final communityRecentKeywordStorageProvider =
    CommunityRecentKeywordStorageProvider._();

/// 최근 검색어 저장소 Provider
///
/// SharedPreferences는 시스템 경계라 여기서 한 번 갈라 둔다 — 테스트는 이
/// provider만 갈아끼우면 플랫폼 채널을 건드리지 않는다.

final class CommunityRecentKeywordStorageProvider
    extends
        $FunctionalProvider<
          CommunityRecentKeywordStorage,
          CommunityRecentKeywordStorage,
          CommunityRecentKeywordStorage
        >
    with $Provider<CommunityRecentKeywordStorage> {
  /// 최근 검색어 저장소 Provider
  ///
  /// SharedPreferences는 시스템 경계라 여기서 한 번 갈라 둔다 — 테스트는 이
  /// provider만 갈아끼우면 플랫폼 채널을 건드리지 않는다.
  CommunityRecentKeywordStorageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'communityRecentKeywordStorageProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$communityRecentKeywordStorageHash();

  @$internal
  @override
  $ProviderElement<CommunityRecentKeywordStorage> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CommunityRecentKeywordStorage create(Ref ref) {
    return communityRecentKeywordStorage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CommunityRecentKeywordStorage value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CommunityRecentKeywordStorage>(
        value,
      ),
    );
  }
}

String _$communityRecentKeywordStorageHash() =>
    r'84036b3e52f78628a0f21176d133b764bb5b9a48';
