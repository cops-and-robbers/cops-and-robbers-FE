// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_message_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChatMessageDto _$ChatMessageDtoFromJson(Map<String, dynamic> json) =>
    _ChatMessageDto(
      id: json['id'] as String,
      gameId: (json['gameId'] as num).toInt(),
      sender: ChatSenderDto.fromJson(json['sender'] as Map<String, dynamic>),
      message: json['message'] as String,
      timestamp: json['timestamp'] as String,
      scope: json['scope'] as String,
    );

Map<String, dynamic> _$ChatMessageDtoToJson(_ChatMessageDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'gameId': instance.gameId,
      'sender': instance.sender.toJson(),
      'message': instance.message,
      'timestamp': instance.timestamp,
      'scope': instance.scope,
    };

_ChatSenderDto _$ChatSenderDtoFromJson(Map<String, dynamic> json) =>
    _ChatSenderDto(
      participantId: (json['participantId'] as num).toInt(),
      nickname: json['nickname'] as String,
      team: json['team'] as String,
    );

Map<String, dynamic> _$ChatSenderDtoToJson(_ChatSenderDto instance) =>
    <String, dynamic>{
      'participantId': instance.participantId,
      'nickname': instance.nickname,
      'team': instance.team,
    };
