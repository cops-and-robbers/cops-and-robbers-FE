import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../models/purchase_models.dart';

part 'purchase_remote_datasource.g.dart';

/// 티켓 백엔드 API 클라이언트
///
/// 서버 API는 아직 없다. 경로와 본문은 앱이 제안한 안이다 (#768, #816).
@RestApi()
abstract class PurchaseRemoteDataSource {
  factory PurchaseRemoteDataSource(Dio dio) = _PurchaseRemoteDataSource;

  @GET(ApiEndpoints.purchaseAccountToken)
  Future<AccountTokenResponseModel> getAccountToken();

  @GET(ApiEndpoints.purchaseTickets)
  Future<TicketCountResponseModel> getTicketCount();
}
