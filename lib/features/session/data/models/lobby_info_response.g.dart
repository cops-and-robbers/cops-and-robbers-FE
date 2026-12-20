// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lobby_info_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LobbyInfoResponse _$LobbyInfoResponseFromJson(Map<String, dynamic> json) =>
    _LobbyInfoResponse(
      myParticipantId: (json['myParticipantId'] as num).toInt(),
      hostParticipantId: (json['hostParticipantId'] as num).toInt(),
      participants: (json['participants'] as List<dynamic>)
          .map((e) => LobbyParticipantInfo.fromJson(e as Map<String, dynamic>))
          .toList(),
      inviteCode: json['inviteCode'] as String?,
    );

Map<String, dynamic> _$LobbyInfoResponseToJson(_LobbyInfoResponse instance) =>
    <String, dynamic>{
      'myParticipantId': instance.myParticipantId,
      'hostParticipantId': instance.hostParticipantId,
      'participants': instance.participants.map((e) => e.toJson()).toList(),
      'inviteCode': instance.inviteCode,
    };
