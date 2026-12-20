// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bug_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// BugRemoteDataSource Provider (Retrofit)

@ProviderFor(bugRemoteDataSource)
final bugRemoteDataSourceProvider = BugRemoteDataSourceProvider._();

/// BugRemoteDataSource Provider (Retrofit)

final class BugRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          BugRemoteDataSource,
          BugRemoteDataSource,
          BugRemoteDataSource
        >
    with $Provider<BugRemoteDataSource> {
  /// BugRemoteDataSource Provider (Retrofit)
  BugRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'bugRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bugRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<BugRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BugRemoteDataSource create(Ref ref) {
    return bugRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BugRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BugRemoteDataSource>(value),
    );
  }
}

String _$bugRemoteDataSourceHash() =>
    r'499550f195b3cbc23b5cb90b4983fbde989a8b7f';

/// BugRepository Provider

@ProviderFor(bugRepository)
final bugRepositoryProvider = BugRepositoryProvider._();

/// BugRepository Provider

final class BugRepositoryProvider
    extends $FunctionalProvider<BugRepository, BugRepository, BugRepository>
    with $Provider<BugRepository> {
  /// BugRepository Provider
  BugRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'bugRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bugRepositoryHash();

  @$internal
  @override
  $ProviderElement<BugRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  BugRepository create(Ref ref) {
    return bugRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BugRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BugRepository>(value),
    );
  }
}

String _$bugRepositoryHash() => r'1c2e5da2037c09a3f339fbf6f4f5ab079a752ba9';
