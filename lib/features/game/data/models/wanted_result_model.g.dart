// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wanted_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WantedResultModel _$WantedResultModelFromJson(Map<String, dynamic> json) =>
    _WantedResultModel(
      ranking:
          (json['rankings'] as List<dynamic>?)
              ?.map((e) => WantedRankModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <WantedRankModel>[],
      rounds: json['rounds'] == null
          ? const <WantedRoundResultModel>[]
          : wantedRoundsFromJson(json['rounds']),
    );

Map<String, dynamic> _$WantedResultModelToJson(_WantedResultModel instance) =>
    <String, dynamic>{
      'rankings': instance.ranking.map((e) => e.toJson()).toList(),
      'rounds': instance.rounds.map((e) => e.toJson()).toList(),
    };

_WantedRankModel _$WantedRankModelFromJson(Map<String, dynamic> json) =>
    _WantedRankModel(
      userId: (json['userId'] as num).toInt(),
      nickname: json['nickname'] as String? ?? '',
      bounty: (json['bounty'] as num?)?.toInt() ?? 0,
      rank: (json['rank'] as num).toInt(),
    );

Map<String, dynamic> _$WantedRankModelToJson(_WantedRankModel instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'nickname': instance.nickname,
      'bounty': instance.bounty,
      'rank': instance.rank,
    };

_WantedRoundResultModel _$WantedRoundResultModelFromJson(
  Map<String, dynamic> json,
) => _WantedRoundResultModel(
  wantedRound: (json['wantedRound'] as num).toInt(),
  runnerUserId: (json['runnerUserId'] as num).toInt(),
  runnerNickname: json['runnerNickname'] as String? ?? '',
  winnerUserId: (json['winnerUserId'] as num?)?.toInt(),
  winnerNickname: json['winnerNickname'] as String?,
  reason: json['reason'] as String? ?? '',
  bounty: (json['bounty'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$WantedRoundResultModelToJson(
  _WantedRoundResultModel instance,
) => <String, dynamic>{
  'wantedRound': instance.wantedRound,
  'runnerUserId': instance.runnerUserId,
  'runnerNickname': instance.runnerNickname,
  'winnerUserId': instance.winnerUserId,
  'winnerNickname': instance.winnerNickname,
  'reason': instance.reason,
  'bounty': instance.bounty,
};
