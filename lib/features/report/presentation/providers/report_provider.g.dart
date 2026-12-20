// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// ReportRemoteDataSource Provider (Retrofit)

@ProviderFor(reportRemoteDataSource)
final reportRemoteDataSourceProvider = ReportRemoteDataSourceProvider._();

/// ReportRemoteDataSource Provider (Retrofit)

final class ReportRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          ReportRemoteDataSource,
          ReportRemoteDataSource,
          ReportRemoteDataSource
        >
    with $Provider<ReportRemoteDataSource> {
  /// ReportRemoteDataSource Provider (Retrofit)
  ReportRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reportRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reportRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<ReportRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ReportRemoteDataSource create(Ref ref) {
    return reportRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReportRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReportRemoteDataSource>(value),
    );
  }
}

String _$reportRemoteDataSourceHash() =>
    r'089b36cb0a8960669d6d4efa5994fc62615aaabb';

/// ReportRepository Provider

@ProviderFor(reportRepository)
final reportRepositoryProvider = ReportRepositoryProvider._();

/// ReportRepository Provider

final class ReportRepositoryProvider
    extends
        $FunctionalProvider<
          ReportRepository,
          ReportRepository,
          ReportRepository
        >
    with $Provider<ReportRepository> {
  /// ReportRepository Provider
  ReportRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reportRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reportRepositoryHash();

  @$internal
  @override
  $ProviderElement<ReportRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ReportRepository create(Ref ref) {
    return reportRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReportRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReportRepository>(value),
    );
  }
}

String _$reportRepositoryHash() => r'619dd9197c77714f555ae5100aef641680e96c99';
