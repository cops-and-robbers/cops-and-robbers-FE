// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'in_game_participants_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InGameParticipant _$InGameParticipantFromJson(Map<String, dynamic> json) =>
    _InGameParticipant(
      participantId: (json['participantId'] as num).toInt(),
      nickname: json['nickname'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$InGameParticipantToJson(_InGameParticipant instance) =>
    <String, dynamic>{
      'participantId': instance.participantId,
      'nickname': instance.nickname,
      'status': instance.status,
    };

_InGameParticipantsResponse _$InGameParticipantsResponseFromJson(
  Map<String, dynamic> json,
) => _InGameParticipantsResponse(
  police: (json['police'] as List<dynamic>)
      .map((e) => InGameParticipant.fromJson(e as Map<String, dynamic>))
      .toList(),
  robbers: (json['robbers'] as List<dynamic>)
      .map((e) => InGameParticipant.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$InGameParticipantsResponseToJson(
  _InGameParticipantsResponse instance,
) => <String, dynamic>{
  'police': instance.police.map((e) => e.toJson()).toList(),
  'robbers': instance.robbers.map((e) => e.toJson()).toList(),
};
