// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_change_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TeamChangeRequest _$TeamChangeRequestFromJson(Map<String, dynamic> json) =>
    _TeamChangeRequest(targetTeam: json['targetTeam'] as String);

Map<String, dynamic> _$TeamChangeRequestToJson(_TeamChangeRequest instance) =>
    <String, dynamic>{'targetTeam': toServerTeam(instance.targetTeam)};
