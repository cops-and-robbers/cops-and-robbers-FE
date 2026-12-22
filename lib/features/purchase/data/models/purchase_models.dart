import 'package:freezed_annotation/freezed_annotation.dart';

part 'purchase_models.freezed.dart';
part 'purchase_models.g.dart';

// 서버 API는 아직 없다. 아래 모양은 앱이 제안한 안이다 (#768).
// 무엇을 팔지와 상관없는 필드만 둔다. 잔액이나 크레딧 수 같은 값은
// 응답에 있어도 읽지 않는다.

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

@freezed
abstract class PurchaseProductModel with _$PurchaseProductModel {
  const factory PurchaseProductModel({required String productId}) =
      _PurchaseProductModel;

  factory PurchaseProductModel.fromJson(Map<String, dynamic> json) =>
      _$PurchaseProductModelFromJson(json);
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
