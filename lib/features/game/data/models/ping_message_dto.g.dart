// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ping_message_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PingMessageDto _$PingMessageDtoFromJson(Map<String, dynamic> json) =>
    _PingMessageDto(
      id: json['id'] as String,
      gameId: (json['gameId'] as num).toInt(),
      pingType: json['pingType'] as String,
      location: PingLocationDto.fromJson(
        json['location'] as Map<String, dynamic>,
      ),
      pingSender: PingSenderDto.fromJson(
        json['pingSender'] as Map<String, dynamic>,
      ),
      timestamp: json['timestamp'] as String,
    );

Map<String, dynamic> _$PingMessageDtoToJson(_PingMessageDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'gameId': instance.gameId,
      'pingType': instance.pingType,
      'location': instance.location.toJson(),
      'pingSender': instance.pingSender.toJson(),
      'timestamp': instance.timestamp,
    };

_PingLocationDto _$PingLocationDtoFromJson(Map<String, dynamic> json) =>
    _PingLocationDto(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );

Map<String, dynamic> _$PingLocationDtoToJson(_PingLocationDto instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };

_PingSenderDto _$PingSenderDtoFromJson(Map<String, dynamic> json) =>
    _PingSenderDto(
      participantId: (json['participantId'] as num).toInt(),
      nickname: json['nickname'] as String,
    );

Map<String, dynamic> _$PingSenderDtoToJson(_PingSenderDto instance) =>
    <String, dynamic>{
      'participantId': instance.participantId,
      'nickname': instance.nickname,
    };
