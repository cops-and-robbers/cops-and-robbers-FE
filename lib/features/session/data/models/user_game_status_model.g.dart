// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_game_status_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserGameStatusModel _$UserGameStatusModelFromJson(Map<String, dynamic> json) =>
    _UserGameStatusModel(
      isParticipating: json['isParticipating'] as bool,
      participationInfo: json['participationInfo'] == null
          ? null
          : UserGameParticipationModel.fromJson(
              json['participationInfo'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$UserGameStatusModelToJson(
  _UserGameStatusModel instance,
) => <String, dynamic>{
  'isParticipating': instance.isParticipating,
  'participationInfo': instance.participationInfo?.toJson(),
};

_UserGameParticipationModel _$UserGameParticipationModelFromJson(
  Map<String, dynamic> json,
) => _UserGameParticipationModel(
  gameId: (json['gameId'] as num).toInt(),
  participantId: (json['participantId'] as num).toInt(),
  gameStatus: json['gameStatus'] as String,
  team: json['team'] as String,
);

Map<String, dynamic> _$UserGameParticipationModelToJson(
  _UserGameParticipationModel instance,
) => <String, dynamic>{
  'gameId': instance.gameId,
  'participantId': instance.participantId,
  'gameStatus': instance.gameStatus,
  'team': instance.team,
};
