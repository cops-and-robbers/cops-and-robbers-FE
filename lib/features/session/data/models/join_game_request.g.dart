// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'join_game_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_JoinGameRequest _$JoinGameRequestFromJson(Map<String, dynamic> json) =>
    _JoinGameRequest(
      inviteCode: json['inviteCode'] as String,
      supportsWanted: json['supportsWanted'] as bool? ?? true,
    );

Map<String, dynamic> _$JoinGameRequestToJson(_JoinGameRequest instance) =>
    <String, dynamic>{
      'inviteCode': instance.inviteCode,
      'supportsWanted': instance.supportsWanted,
    };
