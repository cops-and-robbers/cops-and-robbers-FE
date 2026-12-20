// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_game_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LeaveGameResponse _$LeaveGameResponseFromJson(Map<String, dynamic> json) =>
    _LeaveGameResponse(
      leftUserId: (json['leftUserId'] as num).toInt(),
      remainingCount: (json['remainingCount'] as num).toInt(),
    );

Map<String, dynamic> _$LeaveGameResponseToJson(_LeaveGameResponse instance) =>
    <String, dynamic>{
      'leftUserId': instance.leftUserId,
      'remainingCount': instance.remainingCount,
    };
