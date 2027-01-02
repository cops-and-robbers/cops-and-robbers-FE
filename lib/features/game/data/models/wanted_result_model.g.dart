// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wanted_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WantedResultModel _$WantedResultModelFromJson(Map<String, dynamic> json) =>
    _WantedResultModel(
      ranking:
          (json['ranking'] as List<dynamic>?)
              ?.map((e) => WantedRankModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <WantedRankModel>[],
      rounds: json['rounds'] == null
          ? const <WantedRoundResultModel>[]
          : wantedRoundsFromJson(json['rounds']),
    );

Map<String, dynamic> _$WantedResultModelToJson(_WantedResultModel instance) =>
    <String, dynamic>{
      'ranking': instance.ranking.map((e) => e.toJson()).toList(),
      'rounds': instance.rounds.map((e) => e.toJson()).toList(),
    };

_WantedRankModel _$WantedRankModelFromJson(Map<String, dynamic> json) =>
    _WantedRankModel(
      participantId: (json['participantId'] as num).toInt(),
      nickname: json['nickname'] as String? ?? '',
      score: (json['score'] as num?)?.toInt() ?? 0,
      rank: (json['rank'] as num).toInt(),
    );

Map<String, dynamic> _$WantedRankModelToJson(_WantedRankModel instance) =>
    <String, dynamic>{
      'participantId': instance.participantId,
      'nickname': instance.nickname,
      'score': instance.score,
      'rank': instance.rank,
    };

_WantedRoundResultModel _$WantedRoundResultModelFromJson(
  Map<String, dynamic> json,
) => _WantedRoundResultModel(
  roundNumber: (json['roundNumber'] as num).toInt(),
  wantedParticipantId: (json['wantedParticipantId'] as num).toInt(),
  wantedNickname: json['wantedNickname'] as String? ?? '',
  winnerParticipantId: (json['winnerParticipantId'] as num?)?.toInt(),
  winnerNickname: json['winnerNickname'] as String?,
  reason: json['reason'] as String? ?? '',
  bounty: (json['bounty'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$WantedRoundResultModelToJson(
  _WantedRoundResultModel instance,
) => <String, dynamic>{
  'roundNumber': instance.roundNumber,
  'wantedParticipantId': instance.wantedParticipantId,
  'wantedNickname': instance.wantedNickname,
  'winnerParticipantId': instance.winnerParticipantId,
  'winnerNickname': instance.winnerNickname,
  'reason': instance.reason,
  'bounty': instance.bounty,
};
