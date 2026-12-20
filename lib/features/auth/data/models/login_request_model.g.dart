// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoginRequestModel _$LoginRequestModelFromJson(Map<String, dynamic> json) =>
    _LoginRequestModel(
      socialPlatform: json['socialPlatform'] as String,
      idToken: json['idToken'] as String,
      fcmToken: json['fcmToken'] as String,
      deviceType: json['deviceType'] as String,
      deviceId: json['deviceId'] as String,
    );

Map<String, dynamic> _$LoginRequestModelToJson(_LoginRequestModel instance) =>
    <String, dynamic>{
      'socialPlatform': instance.socialPlatform,
      'idToken': instance.idToken,
      'fcmToken': instance.fcmToken,
      'deviceType': instance.deviceType,
      'deviceId': instance.deviceId,
    };
