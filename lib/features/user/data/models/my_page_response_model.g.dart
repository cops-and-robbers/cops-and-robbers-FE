// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_page_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MyPageResponseModel _$MyPageResponseModelFromJson(Map<String, dynamic> json) =>
    _MyPageResponseModel(
      userId: (json['userId'] as num).toInt(),
      nickname: json['nickname'] as String,
      socialPlatform: json['socialPlatform'] as String,
      allowGamePush: json['allowGamePush'] as bool,
      allowMarketingPush: json['allowMarketingPush'] as bool,
      allowCommunityPush: json['allowCommunityPush'] as bool? ?? true,
      profileIcon: (json['profileIcon'] as num?)?.toInt() ?? 1,
    );

Map<String, dynamic> _$MyPageResponseModelToJson(
  _MyPageResponseModel instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'nickname': instance.nickname,
  'socialPlatform': instance.socialPlatform,
  'allowGamePush': instance.allowGamePush,
  'allowMarketingPush': instance.allowMarketingPush,
  'allowCommunityPush': instance.allowCommunityPush,
  'profileIcon': instance.profileIcon,
};
