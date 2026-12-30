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

/// 내 티켓 장수. 서버 값만 쓰고 앱에서 더하거나 빼지 않는다

@ProviderFor(ticketBalance)
final ticketBalanceProvider = TicketBalanceProvider._();

/// 내 티켓 장수. 서버 값만 쓰고 앱에서 더하거나 빼지 않는다

final class TicketBalanceProvider
    extends
        $FunctionalProvider<
          AsyncValue<TicketCountResponseModel>,
          TicketCountResponseModel,
          FutureOr<TicketCountResponseModel>
        >
    with
        $FutureModifier<TicketCountResponseModel>,
        $FutureProvider<TicketCountResponseModel> {
  /// 내 티켓 장수. 서버 값만 쓰고 앱에서 더하거나 빼지 않는다
  TicketBalanceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ticketBalanceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ticketBalanceHash();

  @$internal
  @override
  $FutureProviderElement<TicketCountResponseModel> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<TicketCountResponseModel> create(Ref ref) {
    return ticketBalance(ref);
  }
}

String _$ticketBalanceHash() => r'56a4cb5dc4fa93b867fbf8da84648570d07dcb81';
