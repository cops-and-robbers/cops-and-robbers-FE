// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_mode_update_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GameModeUpdateRequestModel _$GameModeUpdateRequestModelFromJson(
  Map<String, dynamic> json,
) => _GameModeUpdateRequestModel(
  gameMode: GameMode.fromJson(json['gameMode'] as String?),
  area: GameAreaRequestModel.fromJson(json['area'] as Map<String, dynamic>),
);

Map<String, dynamic> _$GameModeUpdateRequestModelToJson(
  _GameModeUpdateRequestModel instance,
) => <String, dynamic>{
  'gameMode': gameModeToJson(instance.gameMode),
  'area': instance.area.toJson(),
};
