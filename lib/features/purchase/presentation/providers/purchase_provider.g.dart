// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// PurchaseRemoteDataSource Provider (Retrofit)

@ProviderFor(purchaseRemoteDataSource)
final purchaseRemoteDataSourceProvider = PurchaseRemoteDataSourceProvider._();

/// PurchaseRemoteDataSource Provider (Retrofit)

final class PurchaseRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          PurchaseRemoteDataSource,
          PurchaseRemoteDataSource,
          PurchaseRemoteDataSource
        >
    with $Provider<PurchaseRemoteDataSource> {
  /// PurchaseRemoteDataSource Provider (Retrofit)
  PurchaseRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'purchaseRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$purchaseRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<PurchaseRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PurchaseRemoteDataSource create(Ref ref) {
    return purchaseRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PurchaseRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PurchaseRemoteDataSource>(value),
    );
  }
}

String _$purchaseRemoteDataSourceHash() =>
    r'bb8ffff8832c45f4d33697e070bac148358edf41';

/// 스토어 결제 창구. 구매 스트림이 하나여야 해서 유지한다

@ProviderFor(storeGateway)
final storeGatewayProvider = StoreGatewayProvider._();

/// 스토어 결제 창구. 구매 스트림이 하나여야 해서 유지한다

final class StoreGatewayProvider
    extends $FunctionalProvider<StoreGateway, StoreGateway, StoreGateway>
    with $Provider<StoreGateway> {
  /// 스토어 결제 창구. 구매 스트림이 하나여야 해서 유지한다
  StoreGatewayProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'storeGatewayProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$storeGatewayHash();

  @$internal
  @override
  $ProviderElement<StoreGateway> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  StoreGateway create(Ref ref) {
    return storeGateway(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StoreGateway value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StoreGateway>(value),
    );
  }
}

String _$storeGatewayHash() => r'4f6c90ce9af12e8e92f4c7e9b682a946d151912d';

/// PurchaseRepository Provider

@ProviderFor(purchaseRepository)
final purchaseRepositoryProvider = PurchaseRepositoryProvider._();

/// PurchaseRepository Provider

final class PurchaseRepositoryProvider
    extends
        $FunctionalProvider<
          PurchaseRepository,
          PurchaseRepository,
          PurchaseRepository
        >
    with $Provider<PurchaseRepository> {
  /// PurchaseRepository Provider
  PurchaseRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'purchaseRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$purchaseRepositoryHash();

  @$internal
  @override
  $ProviderElement<PurchaseRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PurchaseRepository create(Ref ref) {
    return purchaseRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PurchaseRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PurchaseRepository>(value),
    );
  }
}

String _$purchaseRepositoryHash() =>
    r'5ab446a1531767b7b1bdeb6f75d21d8ea639d185';

/// 구매 처리기. 처리 중인 거래 목록을 들고 있어 유지한다

@ProviderFor(purchaseCoordinator)
final purchaseCoordinatorProvider = PurchaseCoordinatorProvider._();

/// 구매 처리기. 처리 중인 거래 목록을 들고 있어 유지한다

final class PurchaseCoordinatorProvider
    extends
        $FunctionalProvider<
          PurchaseCoordinator,
          PurchaseCoordinator,
          PurchaseCoordinator
        >
    with $Provider<PurchaseCoordinator> {
  /// 구매 처리기. 처리 중인 거래 목록을 들고 있어 유지한다
  PurchaseCoordinatorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'purchaseCoordinatorProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$purchaseCoordinatorHash();

  @$internal
  @override
  $ProviderElement<PurchaseCoordinator> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PurchaseCoordinator create(Ref ref) {
    return purchaseCoordinator(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PurchaseCoordinator value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PurchaseCoordinator>(value),
    );
  }
}

String _$purchaseCoordinatorHash() =>
    r'0c0e34d1d709ca7b91b879e911f21fdb0b537385';
