// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_send_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChatSendRequest _$ChatSendRequestFromJson(Map<String, dynamic> json) =>
    _ChatSendRequest(
      message: json['message'] as String,
      scope: json['scope'] as String,
    );

Map<String, dynamic> _$ChatSendRequestToJson(_ChatSendRequest instance) =>
    <String, dynamic>{'message': instance.message, 'scope': instance.scope};
