import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/dio_client.dart';
import '../../../../core/services/remote_config/remote_config_service.dart';
import '../../data/datasources/in_app_purchase_store_gateway.dart';
import '../../data/datasources/purchase_remote_datasource.dart';
import '../../data/repositories/purchase_repository_impl.dart';
import '../../domain/entities/ticket_pack.dart';
import '../../domain/repositories/store_gateway.dart';
import '../../domain/repositories/purchase_repository.dart';
import '../../domain/usecases/purchase_coordinator.dart';

part 'purchase_provider.g.dart';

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

// ============================================================================
// Presentation Layer Providers
// ============================================================================

/// 티켓 상점 입구를 열지. 콘솔에서 바꾸면 앱이 켜진 채로 따라간다
@riverpod
bool ticketShopEnabled(Ref ref) {
  final config = RemoteConfigService.instance;
  final sub = config.onConfigUpdated.listen((_) => ref.invalidateSelf());
  ref.onDispose(sub.cancel);
  return config.ticketShopEnabled;
}

/// 상점에 놓을 티켓 팩 (적은 장수부터)
///
/// 장수는 서버가, 가격은 스토어가 정한다. 스토어가 돌려주지 않은 상품은
/// 살 수 없으므로 뺀다.
///
/// 빈 목록은 서버가 판매를 멈췄다는 뜻이다. 파는 상품이 있는데 스토어가 하나도
/// 돌려주지 않으면 불러오기 실패다.
@riverpod
Future<List<TicketPack>> ticketPacks(Ref ref) async {
  // await 뒤에 watch하면 그 사이 바뀐 의존성을 놓칠 수 있어 먼저 읽는다
  final gateway = ref.watch(storeGatewayProvider);
  final counts = await ref
      .watch(purchaseRepositoryProvider)
      .getTicketProducts();
  if (counts.isEmpty) return const [];
  final products = await gateway.queryProducts(counts.keys.toSet());
  final packs = [
    for (final p in products)
      if (counts[p.id] case final count?) TicketPack(product: p, count: count),
  ]..sort((a, b) => a.count.compareTo(b.count));
  if (packs.isEmpty) throw StateError('스토어에 티켓 상품이 없음');
  return packs;
}

/// 남은 티켓 장수. 서버 값만 쓰고 앱에서 더하거나 빼지 않는다
@riverpod
Future<int> ticketCount(Ref ref) =>
    ref.watch(purchaseRepositoryProvider).getTicketCount();
