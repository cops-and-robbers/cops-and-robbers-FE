// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nickname_check_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NicknameCheckResponseModel _$NicknameCheckResponseModelFromJson(
  Map<String, dynamic> json,
) => _NicknameCheckResponseModel(
  isAvailable: json['isAvailable'] as bool,
  code: json['code'] as String?,
  message: json['message'] as String,
);

Map<String, dynamic> _$NicknameCheckResponseModelToJson(
  _NicknameCheckResponseModel instance,
) => <String, dynamic>{
  'isAvailable': instance.isAvailable,
  'code': instance.code,
  'message': instance.message,
};
