// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_notification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CommunityNotificationResponseModel
_$CommunityNotificationResponseModelFromJson(Map<String, dynamic> json) =>
    _CommunityNotificationResponseModel(
      id: (json['id'] as num).toInt(),
      type: json['type'] as String,
      communityPostId: (json['communityPostId'] as num).toInt(),
      postTitle: json['postTitle'] as String,
      content: json['content'] as String,
      read: json['read'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$CommunityNotificationResponseModelToJson(
  _CommunityNotificationResponseModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'type': instance.type,
  'communityPostId': instance.communityPostId,
  'postTitle': instance.postTitle,
  'content': instance.content,
  'read': instance.read,
  'createdAt': instance.createdAt.toIso8601String(),
};

_CommunityNotificationListResponseModel
_$CommunityNotificationListResponseModelFromJson(Map<String, dynamic> json) =>
    _CommunityNotificationListResponseModel(
      content: (json['content'] as List<dynamic>)
          .map(
            (e) => CommunityNotificationResponseModel.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
      hasNext: json['hasNext'] as bool,
      nextCursor: (json['nextCursor'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CommunityNotificationListResponseModelToJson(
  _CommunityNotificationListResponseModel instance,
) => <String, dynamic>{
  'content': instance.content.map((e) => e.toJson()).toList(),
  'hasNext': instance.hasNext,
  'nextCursor': instance.nextCursor,
};

_CommunityNotificationUnreadCountResponseModel
_$CommunityNotificationUnreadCountResponseModelFromJson(
  Map<String, dynamic> json,
) => _CommunityNotificationUnreadCountResponseModel(
  unreadCount: (json['unreadCount'] as num).toInt(),
);

Map<String, dynamic> _$CommunityNotificationUnreadCountResponseModelToJson(
  _CommunityNotificationUnreadCountResponseModel instance,
) => <String, dynamic>{'unreadCount': instance.unreadCount};
