// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AccountTokenResponseModel _$AccountTokenResponseModelFromJson(
  Map<String, dynamic> json,
) => _AccountTokenResponseModel(accountToken: json['accountToken'] as String);

Map<String, dynamic> _$AccountTokenResponseModelToJson(
  _AccountTokenResponseModel instance,
) => <String, dynamic>{'accountToken': instance.accountToken};

_PurchaseProductsResponseModel _$PurchaseProductsResponseModelFromJson(
  Map<String, dynamic> json,
) => _PurchaseProductsResponseModel(
  products:
      (json['products'] as List<dynamic>?)
          ?.map((e) => PurchaseProductModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PurchaseProductModel>[],
);

Map<String, dynamic> _$PurchaseProductsResponseModelToJson(
  _PurchaseProductsResponseModel instance,
) => <String, dynamic>{
  'products': instance.products.map((e) => e.toJson()).toList(),
};

_PurchaseProductModel _$PurchaseProductModelFromJson(
  Map<String, dynamic> json,
) => _PurchaseProductModel(
  productId: json['productId'] as String,
  count: (json['count'] as num?)?.toInt(),
);

Map<String, dynamic> _$PurchaseProductModelToJson(
  _PurchaseProductModel instance,
) => <String, dynamic>{
  'productId': instance.productId,
  'count': instance.count,
};

_TicketCountResponseModel _$TicketCountResponseModelFromJson(
  Map<String, dynamic> json,
) => _TicketCountResponseModel(count: (json['count'] as num).toInt());

Map<String, dynamic> _$TicketCountResponseModelToJson(
  _TicketCountResponseModel instance,
) => <String, dynamic>{'count': instance.count};

_ApplePurchaseRequestModel _$ApplePurchaseRequestModelFromJson(
  Map<String, dynamic> json,
) => _ApplePurchaseRequestModel(transactionId: json['transactionId'] as String);

Map<String, dynamic> _$ApplePurchaseRequestModelToJson(
  _ApplePurchaseRequestModel instance,
) => <String, dynamic>{'transactionId': instance.transactionId};

_GooglePurchaseRequestModel _$GooglePurchaseRequestModelFromJson(
  Map<String, dynamic> json,
) => _GooglePurchaseRequestModel(
  productId: json['productId'] as String,
  purchaseToken: json['purchaseToken'] as String,
);

Map<String, dynamic> _$GooglePurchaseRequestModelToJson(
  _GooglePurchaseRequestModel instance,
) => <String, dynamic>{
  'productId': instance.productId,
  'purchaseToken': instance.purchaseToken,
};

_PurchaseVerificationResponseModel _$PurchaseVerificationResponseModelFromJson(
  Map<String, dynamic> json,
) => _PurchaseVerificationResponseModel(
  result: json['result'] as String?,
  finish: json['finish'] as bool? ?? false,
);

Map<String, dynamic> _$PurchaseVerificationResponseModelToJson(
  _PurchaseVerificationResponseModel instance,
) => <String, dynamic>{'result': instance.result, 'finish': instance.finish};
