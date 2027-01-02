// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wanted_round_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WantedRoundModel _$WantedRoundModelFromJson(Map<String, dynamic> json) =>
    _WantedRoundModel(
      roundNumber: (json['roundNumber'] as num).toInt(),
      totalRounds: (json['totalRounds'] as num).toInt(),
      wantedParticipantId: (json['wantedParticipantId'] as num).toInt(),
      startedAt: json['startedAt'] as String,
      gameStartedAt: json['gameStartedAt'] as String?,
      bounty: (json['bounty'] as num?)?.toInt() ?? 0,
      previous: json['previous'] == null
          ? null
          : WantedPreviousRound.fromJson(
              json['previous'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$WantedRoundModelToJson(_WantedRoundModel instance) =>
    <String, dynamic>{
      'roundNumber': instance.roundNumber,
      'totalRounds': instance.totalRounds,
      'wantedParticipantId': instance.wantedParticipantId,
      'startedAt': instance.startedAt,
      'gameStartedAt': instance.gameStartedAt,
      'bounty': instance.bounty,
      'previous': instance.previous?.toJson(),
    };

_WantedPreviousRound _$WantedPreviousRoundFromJson(Map<String, dynamic> json) =>
    _WantedPreviousRound(
      roundNumber: (json['roundNumber'] as num).toInt(),
      winnerParticipantId: (json['winnerParticipantId'] as num?)?.toInt(),
      reason: json['reason'] as String? ?? '',
    );

Map<String, dynamic> _$WantedPreviousRoundToJson(
  _WantedPreviousRound instance,
) => <String, dynamic>{
  'roundNumber': instance.roundNumber,
  'winnerParticipantId': instance.winnerParticipantId,
  'reason': instance.reason,
};
