import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/dio_client.dart';
import '../../data/datasources/purchase_remote_datasource.dart';
import '../../data/models/purchase_models.dart';

part 'purchase_provider.g.dart';

/// PurchaseRemoteDataSource Provider (Retrofit)
@riverpod
PurchaseRemoteDataSource purchaseRemoteDataSource(Ref ref) {
  final dio = ref.watch(dioProvider);
  return PurchaseRemoteDataSource(dio);
}

/// 내 티켓 장수. 서버 값만 쓰고 앱에서 더하거나 빼지 않는다
@riverpod
Future<TicketCountResponseModel> ticketBalance(Ref ref) =>
    ref.watch(purchaseRemoteDataSourceProvider).getTicketCount();
