// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_result_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GameResultResponseModel _$GameResultResponseModelFromJson(
  Map<String, dynamic> json,
) => _GameResultResponseModel(
  winnerTeam: json['winnerTeam'] as String?,
  durationSeconds: (json['durationSeconds'] as num).toInt(),
  totalArrestCount: (json['totalArrestCount'] as num).toInt(),
  remainingRobberCount: (json['remainingRobberCount'] as num).toInt(),
  policeMvp: json['policeMvp'] == null
      ? null
      : GameMvpModel.fromJson(json['policeMvp'] as Map<String, dynamic>),
  robberMvp: json['robberMvp'] == null
      ? null
      : GameMvpModel.fromJson(json['robberMvp'] as Map<String, dynamic>),
  ranking:
      (json['ranking'] as List<dynamic>?)
          ?.map((e) => WantedRankModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WantedRankModel>[],
  rounds: json['rounds'] == null
      ? const <WantedRoundResultModel>[]
      : wantedRoundsFromJson(json['rounds']),
);

Map<String, dynamic> _$GameResultResponseModelToJson(
  _GameResultResponseModel instance,
) => <String, dynamic>{
  'winnerTeam': instance.winnerTeam,
  'durationSeconds': instance.durationSeconds,
  'totalArrestCount': instance.totalArrestCount,
  'remainingRobberCount': instance.remainingRobberCount,
  'policeMvp': instance.policeMvp?.toJson(),
  'robberMvp': instance.robberMvp?.toJson(),
  'ranking': instance.ranking.map((e) => e.toJson()).toList(),
  'rounds': instance.rounds.map((e) => e.toJson()).toList(),
};

_GameMvpModel _$GameMvpModelFromJson(Map<String, dynamic> json) =>
    _GameMvpModel(nickname: json['nickname'] as String);

Map<String, dynamic> _$GameMvpModelToJson(_GameMvpModel instance) =>
    <String, dynamic>{'nickname': instance.nickname};
