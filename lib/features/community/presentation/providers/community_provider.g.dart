// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// `CommunityRemoteDataSource` Provider (Retrofit)

@ProviderFor(communityRemoteDataSource)
final communityRemoteDataSourceProvider = CommunityRemoteDataSourceProvider._();

/// `CommunityRemoteDataSource` Provider (Retrofit)

final class CommunityRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          CommunityRemoteDataSource,
          CommunityRemoteDataSource,
          CommunityRemoteDataSource
        >
    with $Provider<CommunityRemoteDataSource> {
  /// `CommunityRemoteDataSource` Provider (Retrofit)
  CommunityRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'communityRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$communityRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<CommunityRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CommunityRemoteDataSource create(Ref ref) {
    return communityRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CommunityRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CommunityRemoteDataSource>(value),
    );
  }
}

String _$communityRemoteDataSourceHash() =>
    r'cafda569cdf69a53297691eede2adea5aa0aba1a';

/// `CommunityRepository` Provider

@ProviderFor(communityRepository)
final communityRepositoryProvider = CommunityRepositoryProvider._();

/// `CommunityRepository` Provider

final class CommunityRepositoryProvider
    extends
        $FunctionalProvider<
          CommunityRepository,
          CommunityRepository,
          CommunityRepository
        >
    with $Provider<CommunityRepository> {
  /// `CommunityRepository` Provider
  CommunityRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'communityRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$communityRepositoryHash();

  @$internal
  @override
  $ProviderElement<CommunityRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CommunityRepository create(Ref ref) {
    return communityRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CommunityRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CommunityRepository>(value),
    );
  }
}

String _$communityRepositoryHash() =>
    r'c1498ebe17f8cf37aef73a1f07d6c7b6a0bbffcb';

/// `CommunityCommentRepository` Provider

@ProviderFor(communityCommentRepository)
final communityCommentRepositoryProvider =
    CommunityCommentRepositoryProvider._();

/// `CommunityCommentRepository` Provider

final class CommunityCommentRepositoryProvider
    extends
        $FunctionalProvider<
          CommunityCommentRepository,
          CommunityCommentRepository,
          CommunityCommentRepository
        >
    with $Provider<CommunityCommentRepository> {
  /// `CommunityCommentRepository` Provider
  CommunityCommentRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'communityCommentRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$communityCommentRepositoryHash();

  @$internal
  @override
  $ProviderElement<CommunityCommentRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CommunityCommentRepository create(Ref ref) {
    return communityCommentRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CommunityCommentRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CommunityCommentRepository>(value),
    );
  }
}

String _$communityCommentRepositoryHash() =>
    r'b04599d9f6886eeaa973fcbffb5a88e84be63a56';

/// `CommunityReactionRepository` Provider
///
/// 상태를 안 들고 있으므로 keepAlive가 필요 없다 — 서버가 상태를 갖는다.

@ProviderFor(communityReactionRepository)
final communityReactionRepositoryProvider =
    CommunityReactionRepositoryProvider._();

/// `CommunityReactionRepository` Provider
///
/// 상태를 안 들고 있으므로 keepAlive가 필요 없다 — 서버가 상태를 갖는다.

final class CommunityReactionRepositoryProvider
    extends
        $FunctionalProvider<
          CommunityReactionRepository,
          CommunityReactionRepository,
          CommunityReactionRepository
        >
    with $Provider<CommunityReactionRepository> {
  /// `CommunityReactionRepository` Provider
  ///
  /// 상태를 안 들고 있으므로 keepAlive가 필요 없다 — 서버가 상태를 갖는다.
  CommunityReactionRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'communityReactionRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$communityReactionRepositoryHash();

  @$internal
  @override
  $ProviderElement<CommunityReactionRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CommunityReactionRepository create(Ref ref) {
    return communityReactionRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CommunityReactionRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CommunityReactionRepository>(value),
    );
  }
}

String _$communityReactionRepositoryHash() =>
    r'b211bf9d60fae1df02e98a6702c86bdf69618bdf';

/// 현재 선택된 목록 범위 필터
///
/// `CommunityFeedNotifier`의 family 키에 그대로 들어가므로, 값이 바뀌면 그
/// 스코프의 인스턴스가 커서 없이 첫 페이지를 부른다 — 리셋 로직이 따로 없다.
/// 토글 UI는 이 provider를 직접 watch 해서 네트워크 응답을 기다리지 않고
/// 탭 즉시 선택 표시를 바꾼다.

@ProviderFor(SelectedCommunityScope)
final selectedCommunityScopeProvider = SelectedCommunityScopeProvider._();

/// 현재 선택된 목록 범위 필터
///
/// `CommunityFeedNotifier`의 family 키에 그대로 들어가므로, 값이 바뀌면 그
/// 스코프의 인스턴스가 커서 없이 첫 페이지를 부른다 — 리셋 로직이 따로 없다.
/// 토글 UI는 이 provider를 직접 watch 해서 네트워크 응답을 기다리지 않고
/// 탭 즉시 선택 표시를 바꾼다.
final class SelectedCommunityScopeProvider
    extends $NotifierProvider<SelectedCommunityScope, CommunityScope> {
  /// 현재 선택된 목록 범위 필터
  ///
  /// `CommunityFeedNotifier`의 family 키에 그대로 들어가므로, 값이 바뀌면 그
  /// 스코프의 인스턴스가 커서 없이 첫 페이지를 부른다 — 리셋 로직이 따로 없다.
  /// 토글 UI는 이 provider를 직접 watch 해서 네트워크 응답을 기다리지 않고
  /// 탭 즉시 선택 표시를 바꾼다.
  SelectedCommunityScopeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedCommunityScopeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedCommunityScopeHash();

  @$internal
  @override
  SelectedCommunityScope create() => SelectedCommunityScope();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CommunityScope value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CommunityScope>(value),
    );
  }
}

String _$selectedCommunityScopeHash() =>
    r'd77dd28c42cafb2dcff07c40d57eff6f26922b6e';

/// 현재 선택된 목록 범위 필터
///
/// `CommunityFeedNotifier`의 family 키에 그대로 들어가므로, 값이 바뀌면 그
/// 스코프의 인스턴스가 커서 없이 첫 페이지를 부른다 — 리셋 로직이 따로 없다.
/// 토글 UI는 이 provider를 직접 watch 해서 네트워크 응답을 기다리지 않고
/// 탭 즉시 선택 표시를 바꾼다.

abstract class _$SelectedCommunityScope extends $Notifier<CommunityScope> {
  CommunityScope build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CommunityScope, CommunityScope>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CommunityScope, CommunityScope>,
              CommunityScope,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// 현재 선택된 정렬 기준.
///
/// 목록 화면과 검색 화면이 이 하나를 공유한다 — "마감 임박순으로 보고 싶다"는
/// 화면에 따라 달라지는 선호가 아니다.
///
/// `CommunityFeedNotifier`의 family 키에 그대로 들어가므로, 값이 바뀌면 그 정렬의
/// 인스턴스가 커서 없이 첫 페이지를 부른다. 서버 커서에 정렬이 봉인돼 있어
/// 재사용하면 400이라, 이 구조가 곧 계약이다.

@ProviderFor(SelectedCommunitySort)
final selectedCommunitySortProvider = SelectedCommunitySortProvider._();

/// 현재 선택된 정렬 기준.
///
/// 목록 화면과 검색 화면이 이 하나를 공유한다 — "마감 임박순으로 보고 싶다"는
/// 화면에 따라 달라지는 선호가 아니다.
///
/// `CommunityFeedNotifier`의 family 키에 그대로 들어가므로, 값이 바뀌면 그 정렬의
/// 인스턴스가 커서 없이 첫 페이지를 부른다. 서버 커서에 정렬이 봉인돼 있어
/// 재사용하면 400이라, 이 구조가 곧 계약이다.
final class SelectedCommunitySortProvider
    extends $NotifierProvider<SelectedCommunitySort, CommunitySortOption> {
  /// 현재 선택된 정렬 기준.
  ///
  /// 목록 화면과 검색 화면이 이 하나를 공유한다 — "마감 임박순으로 보고 싶다"는
  /// 화면에 따라 달라지는 선호가 아니다.
  ///
  /// `CommunityFeedNotifier`의 family 키에 그대로 들어가므로, 값이 바뀌면 그 정렬의
  /// 인스턴스가 커서 없이 첫 페이지를 부른다. 서버 커서에 정렬이 봉인돼 있어
  /// 재사용하면 400이라, 이 구조가 곧 계약이다.
  SelectedCommunitySortProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedCommunitySortProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedCommunitySortHash();

  @$internal
  @override
  SelectedCommunitySort create() => SelectedCommunitySort();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CommunitySortOption value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CommunitySortOption>(value),
    );
  }
}

String _$selectedCommunitySortHash() =>
    r'1b300f2efa9b39b4783fb0c07c0d4e868cc2aa7f';

/// 현재 선택된 정렬 기준.
///
/// 목록 화면과 검색 화면이 이 하나를 공유한다 — "마감 임박순으로 보고 싶다"는
/// 화면에 따라 달라지는 선호가 아니다.
///
/// `CommunityFeedNotifier`의 family 키에 그대로 들어가므로, 값이 바뀌면 그 정렬의
/// 인스턴스가 커서 없이 첫 페이지를 부른다. 서버 커서에 정렬이 봉인돼 있어
/// 재사용하면 400이라, 이 구조가 곧 계약이다.

abstract class _$SelectedCommunitySort extends $Notifier<CommunitySortOption> {
  CommunitySortOption build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CommunitySortOption, CommunitySortOption>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CommunitySortOption, CommunitySortOption>,
              CommunitySortOption,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// 현재 위치 판별기 Provider
///
/// GPS·권한은 시스템 경계라 여기서 한 번 갈라 둔다. 테스트는 이 provider만
/// 갈아끼우면 플랫폼 채널을 건드리지 않고 "권한 있음/없음"을 만들어 낼 수 있다.
///
/// 값이 아니라 함수를 담는다 — 호출자가 부르는 시점의 위치를 원하기 때문이다.
/// (한 번 정하면 되는 국가 코드는 아래 [communityCountryCodeProvider]가 캐시한다.)

@ProviderFor(currentPositionResolver)
final currentPositionResolverProvider = CurrentPositionResolverProvider._();

/// 현재 위치 판별기 Provider
///
/// GPS·권한은 시스템 경계라 여기서 한 번 갈라 둔다. 테스트는 이 provider만
/// 갈아끼우면 플랫폼 채널을 건드리지 않고 "권한 있음/없음"을 만들어 낼 수 있다.
///
/// 값이 아니라 함수를 담는다 — 호출자가 부르는 시점의 위치를 원하기 때문이다.
/// (한 번 정하면 되는 국가 코드는 아래 [communityCountryCodeProvider]가 캐시한다.)

final class CurrentPositionResolverProvider
    extends
        $FunctionalProvider<
          Future<DeviceCoordinates?> Function(),
          Future<DeviceCoordinates?> Function(),
          Future<DeviceCoordinates?> Function()
        >
    with $Provider<Future<DeviceCoordinates?> Function()> {
  /// 현재 위치 판별기 Provider
  ///
  /// GPS·권한은 시스템 경계라 여기서 한 번 갈라 둔다. 테스트는 이 provider만
  /// 갈아끼우면 플랫폼 채널을 건드리지 않고 "권한 있음/없음"을 만들어 낼 수 있다.
  ///
  /// 값이 아니라 함수를 담는다 — 호출자가 부르는 시점의 위치를 원하기 때문이다.
  /// (한 번 정하면 되는 국가 코드는 아래 [communityCountryCodeProvider]가 캐시한다.)
  CurrentPositionResolverProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentPositionResolverProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentPositionResolverHash();

  @$internal
  @override
  $ProviderElement<Future<DeviceCoordinates?> Function()> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  Future<DeviceCoordinates?> Function() create(Ref ref) {
    return currentPositionResolver(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Future<DeviceCoordinates?> Function() value) {
    return $ProviderOverride(
      origin: this,
      providerOverride:
          $SyncValueProvider<Future<DeviceCoordinates?> Function()>(value),
    );
  }
}

String _$currentPositionResolverHash() =>
    r'c44ee30313052542cd510b7f078f5d9688a6901a';

/// 위치 권한을 확보하는 함수 Provider.
///
/// 권한 서비스는 시스템 경계라 여기서 갈라 둔다 — 위 [currentPositionResolverProvider]와
/// 같은 이유다. `LocationPermissionService.ensurePermission`이 static이라 테스트에서
/// 직접 갈아끼울 수 없으므로, 이 provider가 갈아끼울 자리를 대신 제공한다.
///
/// 값이 아니라 함수를 담는다 — 호출자가 시트에서 거리순을 고른 시점의 권한
/// 상태를 원하기 때문이다.

@ProviderFor(ensureLocationPermission)
final ensureLocationPermissionProvider = EnsureLocationPermissionProvider._();

/// 위치 권한을 확보하는 함수 Provider.
///
/// 권한 서비스는 시스템 경계라 여기서 갈라 둔다 — 위 [currentPositionResolverProvider]와
/// 같은 이유다. `LocationPermissionService.ensurePermission`이 static이라 테스트에서
/// 직접 갈아끼울 수 없으므로, 이 provider가 갈아끼울 자리를 대신 제공한다.
///
/// 값이 아니라 함수를 담는다 — 호출자가 시트에서 거리순을 고른 시점의 권한
/// 상태를 원하기 때문이다.

final class EnsureLocationPermissionProvider
    extends
        $FunctionalProvider<
          Future<bool> Function(),
          Future<bool> Function(),
          Future<bool> Function()
        >
    with $Provider<Future<bool> Function()> {
  /// 위치 권한을 확보하는 함수 Provider.
  ///
  /// 권한 서비스는 시스템 경계라 여기서 갈라 둔다 — 위 [currentPositionResolverProvider]와
  /// 같은 이유다. `LocationPermissionService.ensurePermission`이 static이라 테스트에서
  /// 직접 갈아끼울 수 없으므로, 이 provider가 갈아끼울 자리를 대신 제공한다.
  ///
  /// 값이 아니라 함수를 담는다 — 호출자가 시트에서 거리순을 고른 시점의 권한
  /// 상태를 원하기 때문이다.
  EnsureLocationPermissionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ensureLocationPermissionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ensureLocationPermissionHash();

  @$internal
  @override
  $ProviderElement<Future<bool> Function()> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  Future<bool> Function() create(Ref ref) {
    return ensureLocationPermission(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Future<bool> Function() value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Future<bool> Function()>(value),
    );
  }
}

String _$ensureLocationPermissionHash() =>
    r'dae506e0728cecbbb8d5726988cc89fffe6b4ee4';

/// 위치 권한 상태를 확인하는 함수 Provider. 영구 거부 여부를 가릴 때 쓴다
/// (안내 문구를 설정 화면 유도로 바꾸는 분기).
///
/// [ensureLocationPermissionProvider]와 같은 이유로 감쌌다.

@ProviderFor(checkLocationPermission)
final checkLocationPermissionProvider = CheckLocationPermissionProvider._();

/// 위치 권한 상태를 확인하는 함수 Provider. 영구 거부 여부를 가릴 때 쓴다
/// (안내 문구를 설정 화면 유도로 바꾸는 분기).
///
/// [ensureLocationPermissionProvider]와 같은 이유로 감쌌다.

final class CheckLocationPermissionProvider
    extends
        $FunctionalProvider<
          Future<LocationPermission> Function(),
          Future<LocationPermission> Function(),
          Future<LocationPermission> Function()
        >
    with $Provider<Future<LocationPermission> Function()> {
  /// 위치 권한 상태를 확인하는 함수 Provider. 영구 거부 여부를 가릴 때 쓴다
  /// (안내 문구를 설정 화면 유도로 바꾸는 분기).
  ///
  /// [ensureLocationPermissionProvider]와 같은 이유로 감쌌다.
  CheckLocationPermissionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'checkLocationPermissionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$checkLocationPermissionHash();

  @$internal
  @override
  $ProviderElement<Future<LocationPermission> Function()> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  Future<LocationPermission> Function() create(Ref ref) {
    return checkLocationPermission(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Future<LocationPermission> Function() value) {
    return $ProviderOverride(
      origin: this,
      providerOverride:
          $SyncValueProvider<Future<LocationPermission> Function()>(value),
    );
  }
}

String _$checkLocationPermissionHash() =>
    r'8faf4533a731331613ad40f3ffb386557a1b53ca';

/// 현재 시각.
///
/// 시간은 시스템 경계라 갈아끼울 자리가 필요하다 — 유효 시간 판정을 테스트하려면
/// 시계를 앞으로 돌릴 수 있어야 한다. 값이 아니라 함수를 담는 이유는 호출하는
/// 시점의 시각을 원하기 때문이다.
///
/// 세 번째 사용처가 생기면 `core`로 옮긴다. 지금은 목록 유효 시간만 쓴다.

@ProviderFor(clock)
final clockProvider = ClockProvider._();

/// 현재 시각.
///
/// 시간은 시스템 경계라 갈아끼울 자리가 필요하다 — 유효 시간 판정을 테스트하려면
/// 시계를 앞으로 돌릴 수 있어야 한다. 값이 아니라 함수를 담는 이유는 호출하는
/// 시점의 시각을 원하기 때문이다.
///
/// 세 번째 사용처가 생기면 `core`로 옮긴다. 지금은 목록 유효 시간만 쓴다.

final class ClockProvider
    extends
        $FunctionalProvider<
          DateTime Function(),
          DateTime Function(),
          DateTime Function()
        >
    with $Provider<DateTime Function()> {
  /// 현재 시각.
  ///
  /// 시간은 시스템 경계라 갈아끼울 자리가 필요하다 — 유효 시간 판정을 테스트하려면
  /// 시계를 앞으로 돌릴 수 있어야 한다. 값이 아니라 함수를 담는 이유는 호출하는
  /// 시점의 시각을 원하기 때문이다.
  ///
  /// 세 번째 사용처가 생기면 `core`로 옮긴다. 지금은 목록 유효 시간만 쓴다.
  ClockProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'clockProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$clockHash();

  @$internal
  @override
  $ProviderElement<DateTime Function()> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DateTime Function() create(Ref ref) {
    return clock(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime Function() value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime Function()>(value),
    );
  }
}

String _$clockHash() => r'3b571c5a0c08b7391c0eed04391003191bab6ccf';

/// 기기 로케일의 국가 코드. 로케일에 국가가 없으면(`en` 같은 경우) 주 시장인
/// 한국으로 둔다 — 국가를 못 정하면 목록 자체를 못 부른다.
///
/// provider로 감싼 이유: `PlatformDispatcher`는 시스템 경계라 테스트에서 값을
/// 바꿀 수 없다. 폴백 분기를 검증하려면 갈아끼울 자리가 필요하다.

@ProviderFor(deviceCountryCode)
final deviceCountryCodeProvider = DeviceCountryCodeProvider._();

/// 기기 로케일의 국가 코드. 로케일에 국가가 없으면(`en` 같은 경우) 주 시장인
/// 한국으로 둔다 — 국가를 못 정하면 목록 자체를 못 부른다.
///
/// provider로 감싼 이유: `PlatformDispatcher`는 시스템 경계라 테스트에서 값을
/// 바꿀 수 없다. 폴백 분기를 검증하려면 갈아끼울 자리가 필요하다.

final class DeviceCountryCodeProvider
    extends $FunctionalProvider<String, String, String>
    with $Provider<String> {
  /// 기기 로케일의 국가 코드. 로케일에 국가가 없으면(`en` 같은 경우) 주 시장인
  /// 한국으로 둔다 — 국가를 못 정하면 목록 자체를 못 부른다.
  ///
  /// provider로 감싼 이유: `PlatformDispatcher`는 시스템 경계라 테스트에서 값을
  /// 바꿀 수 없다. 폴백 분기를 검증하려면 갈아끼울 자리가 필요하다.
  DeviceCountryCodeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deviceCountryCodeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deviceCountryCodeHash();

  @$internal
  @override
  $ProviderElement<String> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String create(Ref ref) {
    return deviceCountryCode(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$deviceCountryCodeHash() => r'd4b198fec31c6b21a5a2139af6a226ec346db3d3';

/// 목록을 어느 국가로 조회할지 정한다 — 앱 세션 내내 한 번.
///
/// 목록 API는 좌표를 받지 않고 `countryCode`만 받으므로, 그 값을 여기서 먼저
/// 구한다(DEC-0021). 서버 조회는 벤더를 한 번 부르고 Geoapify 일 3,000건 한도를
/// 공유하므로, provider가 결과를 들고 있어 페이지를 넘길 때마다 다시 부르지 않는다.
///
/// **절대 예외를 던지지 않는다.** 좌표가 없든, 벤더가 죽었든, 서버가 값을
/// 빠뜨렸든 기기 로케일로 물러선다 — 국가 하나 못 알아냈다고 목록 전체가 에러
/// 화면이 되는 것이 이 API를 목록에서 떼어낸 이유와 정면으로 어긋난다.
///
/// 무효화 경로는 `CommunityFeedList._ensureLocationForDistance()`가 거리순 선택
/// 시 위치 권한을 새로 얻었을 때 한 번 부르는 `ref.invalidate`가 유일하다 —
/// 그 전까지는 세션 내내 처음 판정한 값을 그대로 쓴다.
///
/// `keepAlive`인 이유: `CommunityFeedNotifier`(목록)가 이 provider를 watch하지만
/// 그 자신도 autoDispose라, 리스너 없이 무효화되면(글 작성·수정·삭제 등이 인자
/// 없는 invalidate를 부른다) 함께 폐기될 수 있다 — 그러면 다음 진입에서 GPS와
/// `/country`(Geoapify 일 3,000건 한도 공유)를 다시 태운다. 피드의 수명 관리와
/// 분리해 국가 판별만 화면 세션 내내 고정한다.

@ProviderFor(communityCountryCode)
final communityCountryCodeProvider = CommunityCountryCodeProvider._();

/// 목록을 어느 국가로 조회할지 정한다 — 앱 세션 내내 한 번.
///
/// 목록 API는 좌표를 받지 않고 `countryCode`만 받으므로, 그 값을 여기서 먼저
/// 구한다(DEC-0021). 서버 조회는 벤더를 한 번 부르고 Geoapify 일 3,000건 한도를
/// 공유하므로, provider가 결과를 들고 있어 페이지를 넘길 때마다 다시 부르지 않는다.
///
/// **절대 예외를 던지지 않는다.** 좌표가 없든, 벤더가 죽었든, 서버가 값을
/// 빠뜨렸든 기기 로케일로 물러선다 — 국가 하나 못 알아냈다고 목록 전체가 에러
/// 화면이 되는 것이 이 API를 목록에서 떼어낸 이유와 정면으로 어긋난다.
///
/// 무효화 경로는 `CommunityFeedList._ensureLocationForDistance()`가 거리순 선택
/// 시 위치 권한을 새로 얻었을 때 한 번 부르는 `ref.invalidate`가 유일하다 —
/// 그 전까지는 세션 내내 처음 판정한 값을 그대로 쓴다.
///
/// `keepAlive`인 이유: `CommunityFeedNotifier`(목록)가 이 provider를 watch하지만
/// 그 자신도 autoDispose라, 리스너 없이 무효화되면(글 작성·수정·삭제 등이 인자
/// 없는 invalidate를 부른다) 함께 폐기될 수 있다 — 그러면 다음 진입에서 GPS와
/// `/country`(Geoapify 일 3,000건 한도 공유)를 다시 태운다. 피드의 수명 관리와
/// 분리해 국가 판별만 화면 세션 내내 고정한다.

final class CommunityCountryCodeProvider
    extends $FunctionalProvider<AsyncValue<String>, String, FutureOr<String>>
    with $FutureModifier<String>, $FutureProvider<String> {
  /// 목록을 어느 국가로 조회할지 정한다 — 앱 세션 내내 한 번.
  ///
  /// 목록 API는 좌표를 받지 않고 `countryCode`만 받으므로, 그 값을 여기서 먼저
  /// 구한다(DEC-0021). 서버 조회는 벤더를 한 번 부르고 Geoapify 일 3,000건 한도를
  /// 공유하므로, provider가 결과를 들고 있어 페이지를 넘길 때마다 다시 부르지 않는다.
  ///
  /// **절대 예외를 던지지 않는다.** 좌표가 없든, 벤더가 죽었든, 서버가 값을
  /// 빠뜨렸든 기기 로케일로 물러선다 — 국가 하나 못 알아냈다고 목록 전체가 에러
  /// 화면이 되는 것이 이 API를 목록에서 떼어낸 이유와 정면으로 어긋난다.
  ///
  /// 무효화 경로는 `CommunityFeedList._ensureLocationForDistance()`가 거리순 선택
  /// 시 위치 권한을 새로 얻었을 때 한 번 부르는 `ref.invalidate`가 유일하다 —
  /// 그 전까지는 세션 내내 처음 판정한 값을 그대로 쓴다.
  ///
  /// `keepAlive`인 이유: `CommunityFeedNotifier`(목록)가 이 provider를 watch하지만
  /// 그 자신도 autoDispose라, 리스너 없이 무효화되면(글 작성·수정·삭제 등이 인자
  /// 없는 invalidate를 부른다) 함께 폐기될 수 있다 — 그러면 다음 진입에서 GPS와
  /// `/country`(Geoapify 일 3,000건 한도 공유)를 다시 태운다. 피드의 수명 관리와
  /// 분리해 국가 판별만 화면 세션 내내 고정한다.
  CommunityCountryCodeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'communityCountryCodeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$communityCountryCodeHash();

  @$internal
  @override
  $FutureProviderElement<String> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<String> create(Ref ref) {
    return communityCountryCode(ref);
  }
}

String _$communityCountryCodeHash() =>
    r'4313e2665ef6b2e7b9d7fcf305ef265e717a615d';

/// 커뮤니티 목록 무한 스크롤 상태 관리 Notifier
///
/// **조회 조건(스코프·정렬·검색어)마다 인스턴스가 따로 살아 있다.** 서버 커서에
/// 국가·정렬·검색어가 봉인돼 있어 조건이 바뀌면 커서를 재사용할 수 없으므로
/// (400), 조건을 family 키로 두면 새 인스턴스가 커서 없이 첫 페이지를 부른다 —
/// 리셋 로직이 따로 필요 없고 커서 불일치가 구조적으로 발생하지 않는다.
///
/// 목록(`keyword == null`)만 `keepAlive`한다. 예전에는 하나의 인스턴스가 선택된
/// 스코프를 watch 해서, 전체 → 우리동네 → 전체로 토글할 때마다 목록을 다시
/// 불렀다. 그때 딸려 나가는 건 목록 하나가 아니다 — 유일한 watcher가 사라지면서
/// `communityCountryCodeProvider`도 함께 폐기돼, 돌아올 때 GPS 측정과
/// `/country`(Geoapify 일 3,000건 한도 공유)까지 다시 탄다.
///
/// 반대로 검색은 자유 텍스트라 살려 두면 인스턴스가 무한히 늘어난다. 화면을
/// 나가면 폐기되게 둔다.
///
/// 목록이 낡는 문제는 이미 다른 길로 해결돼 있다 — 당겨서 새로고침, 글 작성 시
/// 무효화, 수정·삭제 시 그 자리 갱신.
///
/// 주의: `MINE`이 열리면 그건 사용자별 목록이므로, 로그인·로그아웃 때
/// 무효화하는 처리가 함께 필요하다.

@ProviderFor(CommunityFeedNotifier)
final communityFeedProvider = CommunityFeedNotifierFamily._();

/// 커뮤니티 목록 무한 스크롤 상태 관리 Notifier
///
/// **조회 조건(스코프·정렬·검색어)마다 인스턴스가 따로 살아 있다.** 서버 커서에
/// 국가·정렬·검색어가 봉인돼 있어 조건이 바뀌면 커서를 재사용할 수 없으므로
/// (400), 조건을 family 키로 두면 새 인스턴스가 커서 없이 첫 페이지를 부른다 —
/// 리셋 로직이 따로 필요 없고 커서 불일치가 구조적으로 발생하지 않는다.
///
/// 목록(`keyword == null`)만 `keepAlive`한다. 예전에는 하나의 인스턴스가 선택된
/// 스코프를 watch 해서, 전체 → 우리동네 → 전체로 토글할 때마다 목록을 다시
/// 불렀다. 그때 딸려 나가는 건 목록 하나가 아니다 — 유일한 watcher가 사라지면서
/// `communityCountryCodeProvider`도 함께 폐기돼, 돌아올 때 GPS 측정과
/// `/country`(Geoapify 일 3,000건 한도 공유)까지 다시 탄다.
///
/// 반대로 검색은 자유 텍스트라 살려 두면 인스턴스가 무한히 늘어난다. 화면을
/// 나가면 폐기되게 둔다.
///
/// 목록이 낡는 문제는 이미 다른 길로 해결돼 있다 — 당겨서 새로고침, 글 작성 시
/// 무효화, 수정·삭제 시 그 자리 갱신.
///
/// 주의: `MINE`이 열리면 그건 사용자별 목록이므로, 로그인·로그아웃 때
/// 무효화하는 처리가 함께 필요하다.
final class CommunityFeedNotifierProvider
    extends $AsyncNotifierProvider<CommunityFeedNotifier, CommunityFeedState> {
  /// 커뮤니티 목록 무한 스크롤 상태 관리 Notifier
  ///
  /// **조회 조건(스코프·정렬·검색어)마다 인스턴스가 따로 살아 있다.** 서버 커서에
  /// 국가·정렬·검색어가 봉인돼 있어 조건이 바뀌면 커서를 재사용할 수 없으므로
  /// (400), 조건을 family 키로 두면 새 인스턴스가 커서 없이 첫 페이지를 부른다 —
  /// 리셋 로직이 따로 필요 없고 커서 불일치가 구조적으로 발생하지 않는다.
  ///
  /// 목록(`keyword == null`)만 `keepAlive`한다. 예전에는 하나의 인스턴스가 선택된
  /// 스코프를 watch 해서, 전체 → 우리동네 → 전체로 토글할 때마다 목록을 다시
  /// 불렀다. 그때 딸려 나가는 건 목록 하나가 아니다 — 유일한 watcher가 사라지면서
  /// `communityCountryCodeProvider`도 함께 폐기돼, 돌아올 때 GPS 측정과
  /// `/country`(Geoapify 일 3,000건 한도 공유)까지 다시 탄다.
  ///
  /// 반대로 검색은 자유 텍스트라 살려 두면 인스턴스가 무한히 늘어난다. 화면을
  /// 나가면 폐기되게 둔다.
  ///
  /// 목록이 낡는 문제는 이미 다른 길로 해결돼 있다 — 당겨서 새로고침, 글 작성 시
  /// 무효화, 수정·삭제 시 그 자리 갱신.
  ///
  /// 주의: `MINE`이 열리면 그건 사용자별 목록이므로, 로그인·로그아웃 때
  /// 무효화하는 처리가 함께 필요하다.
  CommunityFeedNotifierProvider._({
    required CommunityFeedNotifierFamily super.from,
    required (CommunityScope, CommunitySortOption, String?) super.argument,
  }) : super(
         retry: null,
         name: r'communityFeedProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$communityFeedNotifierHash();

  @override
  String toString() {
    return r'communityFeedProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  CommunityFeedNotifier create() => CommunityFeedNotifier();

  @override
  bool operator ==(Object other) {
    return other is CommunityFeedNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$communityFeedNotifierHash() =>
    r'7fc97ef68d4ba5614460d167298875c66f95eb4f';

/// 커뮤니티 목록 무한 스크롤 상태 관리 Notifier
///
/// **조회 조건(스코프·정렬·검색어)마다 인스턴스가 따로 살아 있다.** 서버 커서에
/// 국가·정렬·검색어가 봉인돼 있어 조건이 바뀌면 커서를 재사용할 수 없으므로
/// (400), 조건을 family 키로 두면 새 인스턴스가 커서 없이 첫 페이지를 부른다 —
/// 리셋 로직이 따로 필요 없고 커서 불일치가 구조적으로 발생하지 않는다.
///
/// 목록(`keyword == null`)만 `keepAlive`한다. 예전에는 하나의 인스턴스가 선택된
/// 스코프를 watch 해서, 전체 → 우리동네 → 전체로 토글할 때마다 목록을 다시
/// 불렀다. 그때 딸려 나가는 건 목록 하나가 아니다 — 유일한 watcher가 사라지면서
/// `communityCountryCodeProvider`도 함께 폐기돼, 돌아올 때 GPS 측정과
/// `/country`(Geoapify 일 3,000건 한도 공유)까지 다시 탄다.
///
/// 반대로 검색은 자유 텍스트라 살려 두면 인스턴스가 무한히 늘어난다. 화면을
/// 나가면 폐기되게 둔다.
///
/// 목록이 낡는 문제는 이미 다른 길로 해결돼 있다 — 당겨서 새로고침, 글 작성 시
/// 무효화, 수정·삭제 시 그 자리 갱신.
///
/// 주의: `MINE`이 열리면 그건 사용자별 목록이므로, 로그인·로그아웃 때
/// 무효화하는 처리가 함께 필요하다.

final class CommunityFeedNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          CommunityFeedNotifier,
          AsyncValue<CommunityFeedState>,
          CommunityFeedState,
          FutureOr<CommunityFeedState>,
          (CommunityScope, CommunitySortOption, String?)
        > {
  CommunityFeedNotifierFamily._()
    : super(
        retry: null,
        name: r'communityFeedProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 커뮤니티 목록 무한 스크롤 상태 관리 Notifier
  ///
  /// **조회 조건(스코프·정렬·검색어)마다 인스턴스가 따로 살아 있다.** 서버 커서에
  /// 국가·정렬·검색어가 봉인돼 있어 조건이 바뀌면 커서를 재사용할 수 없으므로
  /// (400), 조건을 family 키로 두면 새 인스턴스가 커서 없이 첫 페이지를 부른다 —
  /// 리셋 로직이 따로 필요 없고 커서 불일치가 구조적으로 발생하지 않는다.
  ///
  /// 목록(`keyword == null`)만 `keepAlive`한다. 예전에는 하나의 인스턴스가 선택된
  /// 스코프를 watch 해서, 전체 → 우리동네 → 전체로 토글할 때마다 목록을 다시
  /// 불렀다. 그때 딸려 나가는 건 목록 하나가 아니다 — 유일한 watcher가 사라지면서
  /// `communityCountryCodeProvider`도 함께 폐기돼, 돌아올 때 GPS 측정과
  /// `/country`(Geoapify 일 3,000건 한도 공유)까지 다시 탄다.
  ///
  /// 반대로 검색은 자유 텍스트라 살려 두면 인스턴스가 무한히 늘어난다. 화면을
  /// 나가면 폐기되게 둔다.
  ///
  /// 목록이 낡는 문제는 이미 다른 길로 해결돼 있다 — 당겨서 새로고침, 글 작성 시
  /// 무효화, 수정·삭제 시 그 자리 갱신.
  ///
  /// 주의: `MINE`이 열리면 그건 사용자별 목록이므로, 로그인·로그아웃 때
  /// 무효화하는 처리가 함께 필요하다.

  CommunityFeedNotifierProvider call(
    CommunityScope scope,
    CommunitySortOption sort,
    String? keyword,
  ) => CommunityFeedNotifierProvider._(
    argument: (scope, sort, keyword),
    from: this,
  );

  @override
  String toString() => r'communityFeedProvider';
}

/// 커뮤니티 목록 무한 스크롤 상태 관리 Notifier
///
/// **조회 조건(스코프·정렬·검색어)마다 인스턴스가 따로 살아 있다.** 서버 커서에
/// 국가·정렬·검색어가 봉인돼 있어 조건이 바뀌면 커서를 재사용할 수 없으므로
/// (400), 조건을 family 키로 두면 새 인스턴스가 커서 없이 첫 페이지를 부른다 —
/// 리셋 로직이 따로 필요 없고 커서 불일치가 구조적으로 발생하지 않는다.
///
/// 목록(`keyword == null`)만 `keepAlive`한다. 예전에는 하나의 인스턴스가 선택된
/// 스코프를 watch 해서, 전체 → 우리동네 → 전체로 토글할 때마다 목록을 다시
/// 불렀다. 그때 딸려 나가는 건 목록 하나가 아니다 — 유일한 watcher가 사라지면서
/// `communityCountryCodeProvider`도 함께 폐기돼, 돌아올 때 GPS 측정과
/// `/country`(Geoapify 일 3,000건 한도 공유)까지 다시 탄다.
///
/// 반대로 검색은 자유 텍스트라 살려 두면 인스턴스가 무한히 늘어난다. 화면을
/// 나가면 폐기되게 둔다.
///
/// 목록이 낡는 문제는 이미 다른 길로 해결돼 있다 — 당겨서 새로고침, 글 작성 시
/// 무효화, 수정·삭제 시 그 자리 갱신.
///
/// 주의: `MINE`이 열리면 그건 사용자별 목록이므로, 로그인·로그아웃 때
/// 무효화하는 처리가 함께 필요하다.

abstract class _$CommunityFeedNotifier
    extends $AsyncNotifier<CommunityFeedState> {
  late final _$args =
      ref.$arg as (CommunityScope, CommunitySortOption, String?);
  CommunityScope get scope => _$args.$1;
  CommunitySortOption get sort => _$args.$2;
  String? get keyword => _$args.$3;

  FutureOr<CommunityFeedState> build(
    CommunityScope scope,
    CommunitySortOption sort,
    String? keyword,
  );
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<CommunityFeedState>, CommunityFeedState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<CommunityFeedState>, CommunityFeedState>,
              AsyncValue<CommunityFeedState>,
              Object?,
              Object?
            >;
    return element.handleCreate(
      ref,
      () => build(_$args.$1, _$args.$2, _$args.$3),
    );
  }
}
