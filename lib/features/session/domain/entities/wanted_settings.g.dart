// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wanted_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WantedSettings _$WantedSettingsFromJson(Map<String, dynamic> json) =>
    _WantedSettings(
      rounds: (json['rounds'] as num).toInt(),
      roundSeconds: (json['roundSeconds'] as num).toInt(),
      headStartSeconds: (json['headStartSeconds'] as num).toInt(),
      revealIntervalSeconds: (json['revealIntervalSeconds'] as num).toInt(),
    );

Map<String, dynamic> _$WantedSettingsToJson(_WantedSettings instance) =>
    <String, dynamic>{
      'rounds': instance.rounds,
      'roundSeconds': instance.roundSeconds,
      'headStartSeconds': instance.headStartSeconds,
      'revealIntervalSeconds': instance.revealIntervalSeconds,
    };
