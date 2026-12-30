// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lobby_event_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LobbyEventDto _$LobbyEventDtoFromJson(Map<String, dynamic> json) =>
    _LobbyEventDto(
      eventId: json['eventId'] as String,
      gameId: (json['gameId'] as num).toInt(),
      type: json['type'] as String,
      timestamp: json['timestamp'] as String,
      data: json['data'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$LobbyEventDtoToJson(_LobbyEventDto instance) =>
    <String, dynamic>{
      'eventId': instance.eventId,
      'gameId': instance.gameId,
      'type': instance.type,
      'timestamp': instance.timestamp,
      'data': instance.data,
    };

_GameStartData _$GameStartDataFromJson(Map<String, dynamic> json) =>
    _GameStartData(
      message: json['message'] as String,
      startTime: json['startTime'] as String,
    );

Map<String, dynamic> _$GameStartDataToJson(_GameStartData instance) =>
    <String, dynamic>{
      'message': instance.message,
      'startTime': instance.startTime,
    };

_LobbyParticipantInfo _$LobbyParticipantInfoFromJson(
  Map<String, dynamic> json,
) => _LobbyParticipantInfo(
  participantId: (json['participantId'] as num).toInt(),
  nickname: json['nickname'] as String,
  team: json['team'] as String,
  ticketReady: json['ticketReady'] as bool?,
  trialReady: json['trialReady'] as bool?,
);

Map<String, dynamic> _$LobbyParticipantInfoToJson(
  _LobbyParticipantInfo instance,
) => <String, dynamic>{
  'participantId': instance.participantId,
  'nickname': instance.nickname,
  'team': instance.team,
  'ticketReady': instance.ticketReady,
  'trialReady': instance.trialReady,
};
