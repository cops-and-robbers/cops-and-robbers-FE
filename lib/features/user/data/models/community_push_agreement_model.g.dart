// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_push_agreement_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CommunityPushAgreementResponseModel
_$CommunityPushAgreementResponseModelFromJson(Map<String, dynamic> json) =>
    _CommunityPushAgreementResponseModel(
      allowCommunityPush: json['allowCommunityPush'] as bool? ?? true,
    );

Map<String, dynamic> _$CommunityPushAgreementResponseModelToJson(
  _CommunityPushAgreementResponseModel instance,
) => <String, dynamic>{'allowCommunityPush': instance.allowCommunityPush};

_CommunityPushAgreementRequestModel
_$CommunityPushAgreementRequestModelFromJson(Map<String, dynamic> json) =>
    _CommunityPushAgreementRequestModel(
      allowCommunityPush: json['allowCommunityPush'] as bool,
    );

Map<String, dynamic> _$CommunityPushAgreementRequestModelToJson(
  _CommunityPushAgreementRequestModel instance,
) => <String, dynamic>{'allowCommunityPush': instance.allowCommunityPush};
