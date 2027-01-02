// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_create_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GameCreateRequestModel _$GameCreateRequestModelFromJson(
  Map<String, dynamic> json,
) => _GameCreateRequestModel(
  gameMode: GameMode.fromJson(json['gameMode'] as String?),
  area: GameAreaRequestModel.fromJson(json['area'] as Map<String, dynamic>),
  settings: GameSettingsRequestModel.fromJson(
    json['settings'] as Map<String, dynamic>,
  ),
  supportsWanted: json['supportsWanted'] as bool? ?? true,
);

Map<String, dynamic> _$GameCreateRequestModelToJson(
  _GameCreateRequestModel instance,
) => <String, dynamic>{
  'gameMode': gameModeToJson(instance.gameMode),
  'area': instance.area.toJson(),
  'settings': instance.settings.toJson(),
  'supportsWanted': instance.supportsWanted,
};

_GameAreaRequestModel _$GameAreaRequestModelFromJson(
  Map<String, dynamic> json,
) => _GameAreaRequestModel(
  areaType: $enumDecode(_$GameAreaTypeEnumMap, json['areaType']),
  circle: json['circle'] == null
      ? null
      : CircleAreaRequestModel.fromJson(json['circle'] as Map<String, dynamic>),
  polygon: json['polygon'] == null
      ? null
      : PolygonAreaRequestModel.fromJson(
          json['polygon'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$GameAreaRequestModelToJson(
  _GameAreaRequestModel instance,
) => <String, dynamic>{
  'areaType': _$GameAreaTypeEnumMap[instance.areaType]!,
  'circle': ?instance.circle?.toJson(),
  'polygon': ?instance.polygon?.toJson(),
};

const _$GameAreaTypeEnumMap = {
  GameAreaType.circle: 'CIRCLE',
  GameAreaType.polygon: 'POLYGON',
};

_CircleAreaRequestModel _$CircleAreaRequestModelFromJson(
  Map<String, dynamic> json,
) => _CircleAreaRequestModel(
  playgroundCenter: CoordinatesRequestModel.fromJson(
    json['playgroundCenter'] as Map<String, dynamic>,
  ),
  playgroundRadiusInMeters: (json['playgroundRadiusInMeters'] as num).toInt(),
  jailCenter: json['jailCenter'] == null
      ? null
      : CoordinatesRequestModel.fromJson(
          json['jailCenter'] as Map<String, dynamic>,
        ),
  jailRadiusInMeters: (json['jailRadiusInMeters'] as num?)?.toInt(),
);

Map<String, dynamic> _$CircleAreaRequestModelToJson(
  _CircleAreaRequestModel instance,
) => <String, dynamic>{
  'playgroundCenter': instance.playgroundCenter.toJson(),
  'playgroundRadiusInMeters': instance.playgroundRadiusInMeters,
  'jailCenter': ?instance.jailCenter?.toJson(),
  'jailRadiusInMeters': ?instance.jailRadiusInMeters,
};

_PolygonAreaRequestModel _$PolygonAreaRequestModelFromJson(
  Map<String, dynamic> json,
) => _PolygonAreaRequestModel(
  playgroundPolygon: (json['playgroundPolygon'] as List<dynamic>)
      .map((e) => CoordinatesRequestModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  jailPolygon: (json['jailPolygon'] as List<dynamic>?)
      ?.map((e) => CoordinatesRequestModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PolygonAreaRequestModelToJson(
  _PolygonAreaRequestModel instance,
) => <String, dynamic>{
  'playgroundPolygon': instance.playgroundPolygon
      .map((e) => e.toJson())
      .toList(),
  'jailPolygon': ?instance.jailPolygon?.map((e) => e.toJson()).toList(),
};

_CoordinatesRequestModel _$CoordinatesRequestModelFromJson(
  Map<String, dynamic> json,
) => _CoordinatesRequestModel(
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
);

Map<String, dynamic> _$CoordinatesRequestModelToJson(
  _CoordinatesRequestModel instance,
) => <String, dynamic>{
  'latitude': instance.latitude,
  'longitude': instance.longitude,
};

_GameSettingsRequestModel _$GameSettingsRequestModelFromJson(
  Map<String, dynamic> json,
) => _GameSettingsRequestModel(
  roundDurationMinutes: (json['roundDurationMinutes'] as num).toInt(),
  locationRevealIntervalMinutes: (json['locationRevealIntervalMinutes'] as num)
      .toInt(),
  policeWaitMinutes: (json['chaserWaitMinutes'] as num).toInt(),
  maxParticipants: (json['maxParticipants'] as num).toInt(),
  shrinkFinalRadiusInMeters: (json['shrinkFinalRadiusInMeters'] as num?)
      ?.toInt(),
  radioEnabled: json['radioEnabled'] as bool? ?? false,
  startChaserCount: (json['startChaserCount'] as num?)?.toInt(),
  wanted: json['wanted'] == null
      ? null
      : WantedSettings.fromJson(json['wanted'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GameSettingsRequestModelToJson(
  _GameSettingsRequestModel instance,
) => <String, dynamic>{
  'roundDurationMinutes': instance.roundDurationMinutes,
  'locationRevealIntervalMinutes': instance.locationRevealIntervalMinutes,
  'chaserWaitMinutes': instance.policeWaitMinutes,
  'maxParticipants': instance.maxParticipants,
  'shrinkFinalRadiusInMeters': instance.shrinkFinalRadiusInMeters,
  'radioEnabled': instance.radioEnabled,
  'startChaserCount': ?instance.startChaserCount,
  'wanted': ?instance.wanted?.toJson(),
};
