import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/dio_client.dart';
import '../../data/datasources/in_app_purchase_store_gateway.dart';
import '../../data/datasources/purchase_remote_datasource.dart';
import '../../data/repositories/purchase_repository_impl.dart';
import '../../domain/repositories/store_gateway.dart';
import '../../domain/repositories/purchase_repository.dart';
import '../../domain/usecases/purchase_coordinator.dart';

part 'purchase_provider.g.dart';

// 아직 앱의 다른 코드와 연결하지 않았다 (#768). 서버 API가 생긴 뒤
// 구매 스트림 구독과 화면을 붙인다.

// ============================================================================
// Data Layer Providers
// ============================================================================

/// PurchaseRemoteDataSource Provider (Retrofit)
@riverpod
PurchaseRemoteDataSource purchaseRemoteDataSource(Ref ref) {
  final dio = ref.watch(dioProvider);
  return PurchaseRemoteDataSource(dio);
}

/// 스토어 결제 창구. 구매 스트림이 하나여야 해서 유지한다
@Riverpod(keepAlive: true)
StoreGateway storeGateway(Ref ref) => InAppPurchaseStoreGateway();

// ============================================================================
// Domain Layer Providers
// ============================================================================

/// PurchaseRepository Provider
@riverpod
PurchaseRepository purchaseRepository(Ref ref) {
  return PurchaseRepositoryImpl(ref.watch(purchaseRemoteDataSourceProvider));
}

/// 구매 처리기. 처리 중인 거래 목록을 들고 있어 유지한다
@Riverpod(keepAlive: true)
PurchaseCoordinator purchaseCoordinator(Ref ref) {
  return PurchaseCoordinator(
    repository: ref.watch(purchaseRepositoryProvider),
    gateway: ref.watch(storeGatewayProvider),
  );
}
