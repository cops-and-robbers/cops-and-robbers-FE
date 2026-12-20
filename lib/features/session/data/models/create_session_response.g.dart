// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_session_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateSessionResponse _$CreateSessionResponseFromJson(
  Map<String, dynamic> json,
) => _CreateSessionResponse(
  gameId: (json['gameId'] as num).toInt(),
  inviteCode: json['inviteCode'] as String,
  status: json['status'] as String,
  roundDurationMinutes: (json['roundDurationMinutes'] as num).toInt(),
  locationRevealIntervalMinutes: (json['locationRevealIntervalMinutes'] as num)
      .toInt(),
  policeWaitMinutes: (json['policeWaitMinutes'] as num).toInt(),
  maxParticipants: (json['maxParticipants'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$CreateSessionResponseToJson(
  _CreateSessionResponse instance,
) => <String, dynamic>{
  'gameId': instance.gameId,
  'inviteCode': instance.inviteCode,
  'status': instance.status,
  'roundDurationMinutes': instance.roundDurationMinutes,
  'locationRevealIntervalMinutes': instance.locationRevealIntervalMinutes,
  'policeWaitMinutes': instance.policeWaitMinutes,
  'maxParticipants': instance.maxParticipants,
  'createdAt': _dateTimeToIso(instance.createdAt),
};
