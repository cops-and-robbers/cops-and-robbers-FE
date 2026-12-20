// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoginResponseModel _$LoginResponseModelFromJson(Map<String, dynamic> json) =>
    _LoginResponseModel(
      userId: (json['userId'] as num).toInt(),
      nickname: json['nickname'] as String,
      tokens: TokensModel.fromJson(json['tokens'] as Map<String, dynamic>),
      isNewUser: json['isNewUser'] as bool,
      requiresAgreement: json['requiresAgreement'] as bool,
    );

Map<String, dynamic> _$LoginResponseModelToJson(_LoginResponseModel instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'nickname': instance.nickname,
      'tokens': instance.tokens.toJson(),
      'isNewUser': instance.isNewUser,
      'requiresAgreement': instance.requiresAgreement,
    };

_TokensModel _$TokensModelFromJson(Map<String, dynamic> json) => _TokensModel(
  accessToken: json['accessToken'] as String,
  refreshToken: json['refreshToken'] as String,
);

Map<String, dynamic> _$TokensModelToJson(_TokensModel instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'refreshToken': instance.refreshToken,
    };
