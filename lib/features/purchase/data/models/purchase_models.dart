import 'package:freezed_annotation/freezed_annotation.dart';

part 'purchase_models.freezed.dart';
part 'purchase_models.g.dart';

// 서버 API는 아직 없다. 아래 모양은 앱이 제안한 안이다 (#768).
// 구매 확인 응답에 잔액이 섞여 와도 읽지 않는다. 남은 장수는
// `GET /api/purchases/tickets`로만 받는다.

/// `GET /api/purchases/account-token` 응답
@freezed
abstract class AccountTokenResponseModel with _$AccountTokenResponseModel {
  const factory AccountTokenResponseModel({required String accountToken}) =
      _AccountTokenResponseModel;

  factory AccountTokenResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AccountTokenResponseModelFromJson(json);
}

/// `GET /api/purchases/products` 응답
@freezed
abstract class PurchaseProductsResponseModel
    with _$PurchaseProductsResponseModel {
  const factory PurchaseProductsResponseModel({
    @Default(<PurchaseProductModel>[]) List<PurchaseProductModel> products,
  }) = _PurchaseProductsResponseModel;

  factory PurchaseProductsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$PurchaseProductsResponseModelFromJson(json);
}

/// [count]는 이 상품을 사면 받는 티켓 장수다 (앱이 추가로 제안한 필드 #786).
/// 상품 ID에서 장수를 읽어 내면 서버 상품표와 어긋날 수 있어 따로 받는다.
@freezed
abstract class PurchaseProductModel with _$PurchaseProductModel {
  const factory PurchaseProductModel({required String productId, int? count}) =
      _PurchaseProductModel;

  factory PurchaseProductModel.fromJson(Map<String, dynamic> json) =>
      _$PurchaseProductModelFromJson(json);
}

/// `GET /api/purchases/tickets` 응답
///
/// 쓴 티켓이 환불되면 [count]가 음수일 수 있다.
@freezed
abstract class TicketCountResponseModel with _$TicketCountResponseModel {
  const factory TicketCountResponseModel({required int count}) =
      _TicketCountResponseModel;

  factory TicketCountResponseModel.fromJson(Map<String, dynamic> json) =>
      _$TicketCountResponseModelFromJson(json);
}

/// `POST /api/purchases/apple` 요청 본문
@freezed
abstract class ApplePurchaseRequestModel with _$ApplePurchaseRequestModel {
  const factory ApplePurchaseRequestModel({required String transactionId}) =
      _ApplePurchaseRequestModel;

  factory ApplePurchaseRequestModel.fromJson(Map<String, dynamic> json) =>
      _$ApplePurchaseRequestModelFromJson(json);
}

/// `POST /api/purchases/google` 요청 본문
@freezed
abstract class GooglePurchaseRequestModel with _$GooglePurchaseRequestModel {
  const factory GooglePurchaseRequestModel({
    required String productId,
    required String purchaseToken,
  }) = _GooglePurchaseRequestModel;

  factory GooglePurchaseRequestModel.fromJson(Map<String, dynamic> json) =>
      _$GooglePurchaseRequestModelFromJson(json);
}

/// 구매 확인 응답
///
/// [result]는 문자열로 받는다. enum으로 받으면 서버가 새 값을 추가했을 때
/// 구버전 앱이 파싱에서 죽는다.
/// [finish]가 없으면 false다. 거래를 끝내 버리면 지급되지 않은 결제를
/// 다시 확인할 방법이 없어지기 때문이다.
@freezed
abstract class PurchaseVerificationResponseModel
    with _$PurchaseVerificationResponseModel {
  const factory PurchaseVerificationResponseModel({
    String? result,
    @Default(false) bool finish,
  }) = _PurchaseVerificationResponseModel;

  factory PurchaseVerificationResponseModel.fromJson(
    Map<String, dynamic> json,
  ) => _$PurchaseVerificationResponseModelFromJson(json);
}
