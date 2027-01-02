// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_state_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ParticipantInfoModel _$ParticipantInfoModelFromJson(
  Map<String, dynamic> json,
) => _ParticipantInfoModel(
  participantId: (json['participantId'] as num).toInt(),
  nickname: json['nickname'] as String,
  team: json['team'] as String,
  status: json['status'] as String,
);

Map<String, dynamic> _$ParticipantInfoModelToJson(
  _ParticipantInfoModel instance,
) => <String, dynamic>{
  'participantId': instance.participantId,
  'nickname': instance.nickname,
  'team': instance.team,
  'status': instance.status,
};

_RobberLocationInfoModel _$RobberLocationInfoModelFromJson(
  Map<String, dynamic> json,
) => _RobberLocationInfoModel(
  participantId: (json['participantId'] as num).toInt(),
  nickname: json['nickname'] as String,
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  team: json['team'] as String? ?? 'ROBBER',
);

Map<String, dynamic> _$RobberLocationInfoModelToJson(
  _RobberLocationInfoModel instance,
) => <String, dynamic>{
  'participantId': instance.participantId,
  'nickname': instance.nickname,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'team': instance.team,
};

_GameStateModel _$GameStateModelFromJson(Map<String, dynamic> json) =>
    _GameStateModel(
      robberLocations:
          (json['robberLocations'] as List<dynamic>?)
              ?.map(
                (e) =>
                    RobberLocationInfoModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
      participants:
          (json['participants'] as List<dynamic>?)
              ?.map(
                (e) => ParticipantInfoModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
      chaserVisionRadiusInMeters: (json['chaserVisionRadiusInMeters'] as num?)
          ?.toInt(),
      runnerVisionRadiusInMeters: (json['runnerVisionRadiusInMeters'] as num?)
          ?.toInt(),
      wanted: json['wanted'] == null
          ? null
          : WantedRoundModel.fromJson(json['wanted'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GameStateModelToJson(
  _GameStateModel instance,
) => <String, dynamic>{
  'robberLocations': instance.robberLocations.map((e) => e.toJson()).toList(),
  'participants': instance.participants.map((e) => e.toJson()).toList(),
  'chaserVisionRadiusInMeters': instance.chaserVisionRadiusInMeters,
  'runnerVisionRadiusInMeters': instance.runnerVisionRadiusInMeters,
  'wanted': instance.wanted?.toJson(),
};
