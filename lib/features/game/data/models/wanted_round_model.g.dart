// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wanted_round_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WantedRoundModel _$WantedRoundModelFromJson(Map<String, dynamic> json) =>
    _WantedRoundModel(
      wantedRound: (json['wantedRound'] as num).toInt(),
      roundNumber: (json['roundNumber'] as num).toInt(),
      totalRounds: (json['totalRounds'] as num).toInt(),
      runner: WantedRunner.fromJson(json['runner'] as Map<String, dynamic>),
      startedAt: json['startedAt'] as String,
      bounty: (json['bounty'] as num?)?.toInt() ?? 0,
      previousRound: json['previousRound'] == null
          ? null
          : WantedPreviousRound.fromJson(
              json['previousRound'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$WantedRoundModelToJson(_WantedRoundModel instance) =>
    <String, dynamic>{
      'wantedRound': instance.wantedRound,
      'roundNumber': instance.roundNumber,
      'totalRounds': instance.totalRounds,
      'runner': instance.runner.toJson(),
      'startedAt': instance.startedAt,
      'bounty': instance.bounty,
      'previousRound': instance.previousRound?.toJson(),
    };

_WantedRunner _$WantedRunnerFromJson(Map<String, dynamic> json) =>
    _WantedRunner(
      participantId: (json['participantId'] as num).toInt(),
      nickname: json['nickname'] as String? ?? '',
    );

Map<String, dynamic> _$WantedRunnerToJson(_WantedRunner instance) =>
    <String, dynamic>{
      'participantId': instance.participantId,
      'nickname': instance.nickname,
    };

_WantedPreviousRound _$WantedPreviousRoundFromJson(Map<String, dynamic> json) =>
    _WantedPreviousRound(
      winnerParticipantId: (json['winnerParticipantId'] as num?)?.toInt(),
      reason: json['reason'] as String? ?? '',
    );

Map<String, dynamic> _$WantedPreviousRoundToJson(
  _WantedPreviousRound instance,
) => <String, dynamic>{
  'winnerParticipantId': instance.winnerParticipantId,
  'reason': instance.reason,
};
