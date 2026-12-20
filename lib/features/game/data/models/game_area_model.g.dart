// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_area_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LatLngModel _$LatLngModelFromJson(Map<String, dynamic> json) => _LatLngModel(
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
);

Map<String, dynamic> _$LatLngModelToJson(_LatLngModel instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };

_CircleAreaModel _$CircleAreaModelFromJson(Map<String, dynamic> json) =>
    _CircleAreaModel(
      playgroundCenter: LatLngModel.fromJson(
        json['playgroundCenter'] as Map<String, dynamic>,
      ),
      playgroundRadiusInMeters: (json['playgroundRadiusInMeters'] as num)
          .toDouble(),
      jailCenter: json['jailCenter'] == null
          ? null
          : LatLngModel.fromJson(json['jailCenter'] as Map<String, dynamic>),
      jailRadiusInMeters: (json['jailRadiusInMeters'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$CircleAreaModelToJson(_CircleAreaModel instance) =>
    <String, dynamic>{
      'playgroundCenter': instance.playgroundCenter.toJson(),
      'playgroundRadiusInMeters': instance.playgroundRadiusInMeters,
      'jailCenter': instance.jailCenter?.toJson(),
      'jailRadiusInMeters': instance.jailRadiusInMeters,
    };

_PolygonAreaModel _$PolygonAreaModelFromJson(Map<String, dynamic> json) =>
    _PolygonAreaModel(
      playgroundPolygon: (json['playgroundPolygon'] as List<dynamic>)
          .map((e) => LatLngModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      jailPolygon: (json['jailPolygon'] as List<dynamic>?)
          ?.map((e) => LatLngModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PolygonAreaModelToJson(_PolygonAreaModel instance) =>
    <String, dynamic>{
      'playgroundPolygon': instance.playgroundPolygon
          .map((e) => e.toJson())
          .toList(),
      'jailPolygon': instance.jailPolygon?.map((e) => e.toJson()).toList(),
    };

_GameAreaModel _$GameAreaModelFromJson(Map<String, dynamic> json) =>
    _GameAreaModel(
      areaType: $enumDecode(_$GameAreaTypeEnumMap, json['areaType']),
      circle: json['circle'] == null
          ? null
          : CircleAreaModel.fromJson(json['circle'] as Map<String, dynamic>),
      polygon: json['polygon'] == null
          ? null
          : PolygonAreaModel.fromJson(json['polygon'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GameAreaModelToJson(_GameAreaModel instance) =>
    <String, dynamic>{
      'areaType': _$GameAreaTypeEnumMap[instance.areaType]!,
      'circle': instance.circle?.toJson(),
      'polygon': instance.polygon?.toJson(),
    };

const _$GameAreaTypeEnumMap = {
  GameAreaType.circle: 'CIRCLE',
  GameAreaType.polygon: 'POLYGON',
};
