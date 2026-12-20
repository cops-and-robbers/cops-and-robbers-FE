// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'token_reissue_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TokenReissueResponseModel _$TokenReissueResponseModelFromJson(
  Map<String, dynamic> json,
) => _TokenReissueResponseModel(
  tokens: TokensModel.fromJson(json['tokens'] as Map<String, dynamic>),
);

Map<String, dynamic> _$TokenReissueResponseModelToJson(
  _TokenReissueResponseModel instance,
) => <String, dynamic>{'tokens': instance.tokens.toJson()};
