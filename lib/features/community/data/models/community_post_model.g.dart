// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_post_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CommunityLocationModel _$CommunityLocationModelFromJson(
  Map<String, dynamic> json,
) => _CommunityLocationModel(
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  region: json['region'] as String?,
  address: json['address'] as String?,
  placeName: json['placeName'] as String?,
  countryCode: json['countryCode'] as String?,
);

Map<String, dynamic> _$CommunityLocationModelToJson(
  _CommunityLocationModel instance,
) => <String, dynamic>{
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'region': instance.region,
  'address': instance.address,
  'placeName': instance.placeName,
  'countryCode': instance.countryCode,
};

_CommunityAddressResponseModel _$CommunityAddressResponseModelFromJson(
  Map<String, dynamic> json,
) => _CommunityAddressResponseModel(
  region: json['region'] as String?,
  address: json['address'] as String?,
  countryCode: json['countryCode'] as String?,
);

Map<String, dynamic> _$CommunityAddressResponseModelToJson(
  _CommunityAddressResponseModel instance,
) => <String, dynamic>{
  'region': instance.region,
  'address': instance.address,
  'countryCode': instance.countryCode,
};

_CursorInfoModel _$CursorInfoModelFromJson(Map<String, dynamic> json) =>
    _CursorInfoModel(
      nextCursor: json['nextCursor'] as String?,
      hasNext: json['hasNext'] as bool,
    );

Map<String, dynamic> _$CursorInfoModelToJson(_CursorInfoModel instance) =>
    <String, dynamic>{
      'nextCursor': instance.nextCursor,
      'hasNext': instance.hasNext,
    };

_CommunityPostNotificationSettingModel
_$CommunityPostNotificationSettingModelFromJson(Map<String, dynamic> json) =>
    _CommunityPostNotificationSettingModel(
      commentNotificationsEnabled: json['commentNotificationsEnabled'] as bool,
      replyNotificationsEnabled: json['replyNotificationsEnabled'] as bool,
    );

Map<String, dynamic> _$CommunityPostNotificationSettingModelToJson(
  _CommunityPostNotificationSettingModel instance,
) => <String, dynamic>{
  'commentNotificationsEnabled': instance.commentNotificationsEnabled,
  'replyNotificationsEnabled': instance.replyNotificationsEnabled,
};

_CommunityPostNotificationSettingRequestModel
_$CommunityPostNotificationSettingRequestModelFromJson(
  Map<String, dynamic> json,
) => _CommunityPostNotificationSettingRequestModel(
  commentNotificationsEnabled: json['commentNotificationsEnabled'] as bool,
  replyNotificationsEnabled: json['replyNotificationsEnabled'] as bool,
);

Map<String, dynamic> _$CommunityPostNotificationSettingRequestModelToJson(
  _CommunityPostNotificationSettingRequestModel instance,
) => <String, dynamic>{
  'commentNotificationsEnabled': instance.commentNotificationsEnabled,
  'replyNotificationsEnabled': instance.replyNotificationsEnabled,
};

_CommunityPostResponseModel _$CommunityPostResponseModelFromJson(
  Map<String, dynamic> json,
) => _CommunityPostResponseModel(
  id: (json['id'] as num).toInt(),
  writerId: (json['writerId'] as num).toInt(),
  title: json['title'] as String,
  content: json['content'] as String,
  meetingAt: DateTime.parse(json['meetingAt'] as String),
  location: CommunityLocationModel.fromJson(
    json['location'] as Map<String, dynamic>,
  ),
  maxParticipants: (json['maxParticipants'] as num).toInt(),
  status: json['status'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  writerNickname: json['writerNickname'] as String?,
  likeCount: (json['likeCount'] as num).toInt(),
  scrapCount: (json['scrapCount'] as num).toInt(),
  liked: json['isLikedByRequester'] as bool,
  scrapped: json['isScrappedByRequester'] as bool,
  notificationSettings: json['notificationSettings'] == null
      ? null
      : CommunityPostNotificationSettingModel.fromJson(
          json['notificationSettings'] as Map<String, dynamic>,
        ),
  currentParticipants: (json['currentParticipants'] as num?)?.toInt(),
  chatJoined: json['chatJoined'] as bool?,
);

Map<String, dynamic> _$CommunityPostResponseModelToJson(
  _CommunityPostResponseModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'writerId': instance.writerId,
  'title': instance.title,
  'content': instance.content,
  'meetingAt': instance.meetingAt.toIso8601String(),
  'location': instance.location.toJson(),
  'maxParticipants': instance.maxParticipants,
  'status': instance.status,
  'createdAt': instance.createdAt.toIso8601String(),
  'writerNickname': instance.writerNickname,
  'likeCount': instance.likeCount,
  'scrapCount': instance.scrapCount,
  'isLikedByRequester': instance.liked,
  'isScrappedByRequester': instance.scrapped,
  'notificationSettings': instance.notificationSettings?.toJson(),
  'currentParticipants': instance.currentParticipants,
  'chatJoined': instance.chatJoined,
};

_CommunityPostListResponseModel _$CommunityPostListResponseModelFromJson(
  Map<String, dynamic> json,
) => _CommunityPostListResponseModel(
  content: (json['content'] as List<dynamic>)
      .map(
        (e) => CommunityPostResponseModel.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  cursor: CursorInfoModel.fromJson(json['cursor'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CommunityPostListResponseModelToJson(
  _CommunityPostListResponseModel instance,
) => <String, dynamic>{
  'content': instance.content.map((e) => e.toJson()).toList(),
  'cursor': instance.cursor.toJson(),
};

_CommunityScrapListResponseModel _$CommunityScrapListResponseModelFromJson(
  Map<String, dynamic> json,
) => _CommunityScrapListResponseModel(
  content: (json['content'] as List<dynamic>)
      .map(
        (e) => CommunityPostResponseModel.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  hasNext: json['hasNext'] as bool,
  nextCursor: (json['nextCursor'] as num?)?.toInt(),
);

Map<String, dynamic> _$CommunityScrapListResponseModelToJson(
  _CommunityScrapListResponseModel instance,
) => <String, dynamic>{
  'content': instance.content.map((e) => e.toJson()).toList(),
  'hasNext': instance.hasNext,
  'nextCursor': instance.nextCursor,
};

_CommunityCountryResponseModel _$CommunityCountryResponseModelFromJson(
  Map<String, dynamic> json,
) =>
    _CommunityCountryResponseModel(countryCode: json['countryCode'] as String?);

Map<String, dynamic> _$CommunityCountryResponseModelToJson(
  _CommunityCountryResponseModel instance,
) => <String, dynamic>{'countryCode': instance.countryCode};

_CommunityLocationRequestModel _$CommunityLocationRequestModelFromJson(
  Map<String, dynamic> json,
) => _CommunityLocationRequestModel(
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  placeName: json['placeName'] as String,
);

Map<String, dynamic> _$CommunityLocationRequestModelToJson(
  _CommunityLocationRequestModel instance,
) => <String, dynamic>{
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'placeName': instance.placeName,
};

_CommunityPostWriteRequestModel _$CommunityPostWriteRequestModelFromJson(
  Map<String, dynamic> json,
) => _CommunityPostWriteRequestModel(
  title: json['title'] as String,
  content: json['content'] as String,
  meetingAt: DateTime.parse(json['meetingAt'] as String),
  location: CommunityLocationRequestModel.fromJson(
    json['location'] as Map<String, dynamic>,
  ),
  maxParticipants: (json['maxParticipants'] as num).toInt(),
);

Map<String, dynamic> _$CommunityPostWriteRequestModelToJson(
  _CommunityPostWriteRequestModel instance,
) => <String, dynamic>{
  'title': instance.title,
  'content': instance.content,
  'meetingAt': _dateTimeToIso(instance.meetingAt),
  'location': instance.location.toJson(),
  'maxParticipants': instance.maxParticipants,
};

_CommunityPostStatusRequestModel _$CommunityPostStatusRequestModelFromJson(
  Map<String, dynamic> json,
) => _CommunityPostStatusRequestModel(status: json['status'] as String);

Map<String, dynamic> _$CommunityPostStatusRequestModelToJson(
  _CommunityPostStatusRequestModel instance,
) => <String, dynamic>{'status': instance.status};
