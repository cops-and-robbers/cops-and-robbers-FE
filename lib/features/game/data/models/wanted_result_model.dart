import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'wanted_result_model.freezed.dart';
part 'wanted_result_model.g.dart';

/// 판별 결과 목록. 깨진 판만 건너뛴다 — 기록 한 줄 때문에 순위까지 사라지면 안 된다
List<WantedRoundResultModel> wantedRoundsFromJson(Object? json) {
  final rounds = <WantedRoundResultModel>[];
  for (final row in json is List ? json : const <Object?>[]) {
    try {
      rounds.add(WantedRoundResultModel.fromJson(row as Map<String, dynamic>));
    } catch (e) {
      debugPrint('[WantedResultModel] ⚠️ 판 결과 한 줄 건너뜀: $e');
    }
  }
  return rounds;
}

/// 현상수배의 마지막 순위와 판별 결과
///
/// 마지막 `GAME_OVER`의 `data.wanted`. 결과 조회 응답에는 순위만 있다 (서버 #294).
@freezed
abstract class WantedResultModel with _$WantedResultModel {
  const factory WantedResultModel({
    @JsonKey(name: 'rankings')
    @Default(<WantedRankModel>[])
    List<WantedRankModel> ranking,
    @JsonKey(fromJson: wantedRoundsFromJson)
    @Default(<WantedRoundResultModel>[])
    List<WantedRoundResultModel> rounds,
  }) = _WantedResultModel;

  factory WantedResultModel.fromJson(Map<String, dynamic> json) =>
      _$WantedResultModelFromJson(json);
}

/// 순위 한 줄. 동점은 서버가 같은 [rank]를 준다
@freezed
abstract class WantedRankModel with _$WantedRankModel {
  const factory WantedRankModel({
    /// 참가 번호가 아니라 사용자 번호 — 중간에 나간 사람도 순위에 남는다
    required int userId,
    @Default('') String nickname,
    @Default(0) int bounty,
    required int rank,
  }) = _WantedRankModel;

  factory WantedRankModel.fromJson(Map<String, dynamic> json) =>
      _$WantedRankModelFromJson(json);
}

/// 한 판의 결과
@freezed
abstract class WantedRoundResultModel with _$WantedRoundResultModel {
  const factory WantedRoundResultModel({
    required int wantedRound,
    required int runnerUserId,
    @Default('') String runnerNickname,

    /// 현상금을 가져간 사람. 버틴 수배범이면 수배범 자신, 이월됐으면 null
    int? winnerUserId,
    String? winnerNickname,
    @Default('') String reason,
    @Default(0) int bounty,
  }) = _WantedRoundResultModel;

  factory WantedRoundResultModel.fromJson(Map<String, dynamic> json) =>
      _$WantedRoundResultModelFromJson(json);
}
