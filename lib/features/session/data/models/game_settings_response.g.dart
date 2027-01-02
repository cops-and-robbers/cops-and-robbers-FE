// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_settings_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GameSettingsResponse _$GameSettingsResponseFromJson(
  Map<String, dynamic> json,
) => _GameSettingsResponse(
  roundDurationMinutes: (json['roundDurationMinutes'] as num).toInt(),
  locationRevealIntervalMinutes: (json['locationRevealIntervalMinutes'] as num)
      .toInt(),
  policeWaitMinutes: (json['policeWaitMinutes'] as num).toInt(),
  maxParticipants: (json['maxParticipants'] as num).toInt(),
  gameStartTime: json['gameStartTime'] as String?,
  isEventGame: json['isEventGame'] as bool? ?? false,
  shrinkFinalRadiusInMeters: (json['shrinkFinalRadiusInMeters'] as num?)
      ?.toInt(),
  radioEnabled: json['radioEnabled'] as bool? ?? false,
  gameMode: json['gameMode'] == null
      ? GameMode.copsAndRobbers
      : GameMode.fromJson(json['gameMode'] as String?),
  startChaserCount: (json['startChaserCount'] as num?)?.toInt() ?? 1,
  wanted: json['wanted'] == null
      ? null
      : WantedSettings.fromJson(json['wanted'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GameSettingsResponseToJson(
  _GameSettingsResponse instance,
) => <String, dynamic>{
  'roundDurationMinutes': instance.roundDurationMinutes,
  'locationRevealIntervalMinutes': instance.locationRevealIntervalMinutes,
  'policeWaitMinutes': instance.policeWaitMinutes,
  'maxParticipants': instance.maxParticipants,
  'gameStartTime': instance.gameStartTime,
  'isEventGame': instance.isEventGame,
  'shrinkFinalRadiusInMeters': instance.shrinkFinalRadiusInMeters,
  'radioEnabled': instance.radioEnabled,
  'gameMode': _modeToJson(instance.gameMode),
  'startChaserCount': instance.startChaserCount,
  'wanted': instance.wanted?.toJson(),
};
