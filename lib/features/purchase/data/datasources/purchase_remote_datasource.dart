import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../models/purchase_models.dart';

part 'purchase_remote_datasource.g.dart';

/// Purchase(인앱 결제) 백엔드 API 클라이언트
///
/// 서버 API는 아직 없다. 경로와 본문은 앱이 제안한 안이다 (#768).
///
/// **엔드포인트** (모두 JWT 필요):
/// - `GET /api/purchases/account-token` - 결제용 UUID
/// - `GET /api/purchases/products` - 판매 상품 목록
/// - `GET /api/purchases/tickets` - 남은 티켓 장수
/// - `POST /api/purchases/apple` - App Store 구매 확인
/// - `POST /api/purchases/google` - Google Play 구매 확인
@RestApi()
abstract class PurchaseRemoteDataSource {
  factory PurchaseRemoteDataSource(Dio dio) = _PurchaseRemoteDataSource;

  @GET(ApiEndpoints.purchaseAccountToken)
  Future<AccountTokenResponseModel> getAccountToken();

  @GET(ApiEndpoints.purchaseProducts)
  Future<PurchaseProductsResponseModel> getProducts();

  @GET(ApiEndpoints.purchaseTickets)
  Future<TicketCountResponseModel> getTicketCount();

  @POST(ApiEndpoints.purchaseApple)
  Future<PurchaseVerificationResponseModel> verifyApplePurchase(
    @Body() ApplePurchaseRequestModel request,
  );

  @POST(ApiEndpoints.purchaseGoogle)
  Future<PurchaseVerificationResponseModel> verifyGooglePurchase(
    @Body() GooglePurchaseRequestModel request,
  );
}
