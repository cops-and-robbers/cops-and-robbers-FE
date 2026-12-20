// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_chat_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CommunityChatLastMessageResponseModel
_$CommunityChatLastMessageResponseModelFromJson(Map<String, dynamic> json) =>
    _CommunityChatLastMessageResponseModel(
      id: (json['id'] as num).toInt(),
      message: json['message'] as String?,
      messageType: json['messageType'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      senderNickname: json['senderNickname'] as String?,
      senderProfileIcon: (json['senderProfileIcon'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CommunityChatLastMessageResponseModelToJson(
  _CommunityChatLastMessageResponseModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'message': instance.message,
  'messageType': instance.messageType,
  'createdAt': instance.createdAt?.toIso8601String(),
  'senderNickname': instance.senderNickname,
  'senderProfileIcon': instance.senderProfileIcon,
};

_CommunityChatRoomResponseModel _$CommunityChatRoomResponseModelFromJson(
  Map<String, dynamic> json,
) => _CommunityChatRoomResponseModel(
  postId: (json['postId'] as num).toInt(),
  title: json['title'] as String?,
  status: json['status'] as String?,
  meetingAt: json['meetingAt'] == null
      ? null
      : DateTime.parse(json['meetingAt'] as String),
  memberCount: (json['memberCount'] as num?)?.toInt(),
  lastMessage: json['lastMessage'] == null
      ? null
      : CommunityChatLastMessageResponseModel.fromJson(
          json['lastMessage'] as Map<String, dynamic>,
        ),
  unreadCount: (json['unreadCount'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$CommunityChatRoomResponseModelToJson(
  _CommunityChatRoomResponseModel instance,
) => <String, dynamic>{
  'postId': instance.postId,
  'title': instance.title,
  'status': instance.status,
  'meetingAt': instance.meetingAt?.toIso8601String(),
  'memberCount': instance.memberCount,
  'lastMessage': instance.lastMessage?.toJson(),
  'unreadCount': instance.unreadCount,
};

_CommunityChatRoomListResponseModel
_$CommunityChatRoomListResponseModelFromJson(Map<String, dynamic> json) =>
    _CommunityChatRoomListResponseModel(
      chatRooms:
          (json['chatRooms'] as List<dynamic>?)
              ?.map(
                (e) => CommunityChatRoomResponseModel.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList() ??
          const <CommunityChatRoomResponseModel>[],
    );

Map<String, dynamic> _$CommunityChatRoomListResponseModelToJson(
  _CommunityChatRoomListResponseModel instance,
) => <String, dynamic>{
  'chatRooms': instance.chatRooms.map((e) => e.toJson()).toList(),
};

_CommunityChatMessageResponseModel _$CommunityChatMessageResponseModelFromJson(
  Map<String, dynamic> json,
) => _CommunityChatMessageResponseModel(
  id: (json['id'] as num).toInt(),
  messageKey: json['messageKey'] as String?,
  senderId: (json['senderId'] as num?)?.toInt(),
  senderNickname: json['senderNickname'] as String?,
  senderProfileIcon: (json['senderProfileIcon'] as num?)?.toInt(),
  communityPostId: (json['communityPostId'] as num?)?.toInt(),
  message: json['message'] as String?,
  messageType: json['messageType'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$CommunityChatMessageResponseModelToJson(
  _CommunityChatMessageResponseModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'messageKey': instance.messageKey,
  'senderId': instance.senderId,
  'senderNickname': instance.senderNickname,
  'senderProfileIcon': instance.senderProfileIcon,
  'communityPostId': instance.communityPostId,
  'message': instance.message,
  'messageType': instance.messageType,
  'createdAt': instance.createdAt?.toIso8601String(),
};

_CommunityChatHistoryResponseModel _$CommunityChatHistoryResponseModelFromJson(
  Map<String, dynamic> json,
) => _CommunityChatHistoryResponseModel(
  messages:
      (json['messages'] as List<dynamic>?)
          ?.map(
            (e) => CommunityChatMessageResponseModel.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList() ??
      const <CommunityChatMessageResponseModel>[],
  nextCursor: (json['nextCursor'] as num?)?.toInt(),
  hasNext: json['hasNext'] as bool? ?? false,
);

Map<String, dynamic> _$CommunityChatHistoryResponseModelToJson(
  _CommunityChatHistoryResponseModel instance,
) => <String, dynamic>{
  'messages': instance.messages.map((e) => e.toJson()).toList(),
  'nextCursor': instance.nextCursor,
  'hasNext': instance.hasNext,
};

_CommunityChatMemberResponseModel _$CommunityChatMemberResponseModelFromJson(
  Map<String, dynamic> json,
) => _CommunityChatMemberResponseModel(
  userId: (json['userId'] as num).toInt(),
  nickname: json['nickname'] as String?,
  profileIcon: (json['profileIcon'] as num?)?.toInt(),
  isAuthor: json['isAuthor'] as bool? ?? false,
);

Map<String, dynamic> _$CommunityChatMemberResponseModelToJson(
  _CommunityChatMemberResponseModel instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'nickname': instance.nickname,
  'profileIcon': instance.profileIcon,
  'isAuthor': instance.isAuthor,
};

_CommunityChatMemberListResponseModel
_$CommunityChatMemberListResponseModelFromJson(Map<String, dynamic> json) =>
    _CommunityChatMemberListResponseModel(
      notificationEnabled: json['notificationEnabled'] as bool? ?? true,
      members:
          (json['members'] as List<dynamic>?)
              ?.map(
                (e) => CommunityChatMemberResponseModel.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList() ??
          const <CommunityChatMemberResponseModel>[],
    );

Map<String, dynamic> _$CommunityChatMemberListResponseModelToJson(
  _CommunityChatMemberListResponseModel instance,
) => <String, dynamic>{
  'notificationEnabled': instance.notificationEnabled,
  'members': instance.members.map((e) => e.toJson()).toList(),
};

_CommunityChatReadRequestModel _$CommunityChatReadRequestModelFromJson(
  Map<String, dynamic> json,
) => _CommunityChatReadRequestModel(
  lastReadMessageId: (json['lastReadMessageId'] as num).toInt(),
);

Map<String, dynamic> _$CommunityChatReadRequestModelToJson(
  _CommunityChatReadRequestModel instance,
) => <String, dynamic>{'lastReadMessageId': instance.lastReadMessageId};

_CommunityChatNotificationRequestModel
_$CommunityChatNotificationRequestModelFromJson(Map<String, dynamic> json) =>
    _CommunityChatNotificationRequestModel(
      allowNotification: json['allowNotification'] as bool,
    );

Map<String, dynamic> _$CommunityChatNotificationRequestModelToJson(
  _CommunityChatNotificationRequestModel instance,
) => <String, dynamic>{'allowNotification': instance.allowNotification};

_CommunityChatPinResponseModel _$CommunityChatPinResponseModelFromJson(
  Map<String, dynamic> json,
) => _CommunityChatPinResponseModel(
  postId: (json['postId'] as num?)?.toInt(),
  id: (json['id'] as num?)?.toInt(),
  writerId: (json['writerId'] as num?)?.toInt(),
  writerNickname: json['writerNickname'] as String?,
  writerProfileIcon: (json['writerProfileIcon'] as num?)?.toInt(),
  content: json['content'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$CommunityChatPinResponseModelToJson(
  _CommunityChatPinResponseModel instance,
) => <String, dynamic>{
  'postId': instance.postId,
  'id': instance.id,
  'writerId': instance.writerId,
  'writerNickname': instance.writerNickname,
  'writerProfileIcon': instance.writerProfileIcon,
  'content': instance.content,
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
};

_CommunityChatPinRequestModel _$CommunityChatPinRequestModelFromJson(
  Map<String, dynamic> json,
) => _CommunityChatPinRequestModel(content: json['content'] as String);

Map<String, dynamic> _$CommunityChatPinRequestModelToJson(
  _CommunityChatPinRequestModel instance,
) => <String, dynamic>{'content': instance.content};
