import 'package:freezed_annotation/freezed_annotation.dart';

part 'wanted_round_model.freezed.dart';
part 'wanted_round_model.g.dart';

/// 현상수배의 한 판
///
/// `WANTED_ROUND_START` 이벤트의 data와 상태 조회의 `wanted` 블록이 같은 모양이다.
/// 서버 계약이 아직 제안 단계라 화면 전환에 꼭 필요하지 않은 값은 없어도 읽는다.
@freezed
abstract class WantedRoundModel with _$WantedRoundModel {
  const factory WantedRoundModel({
    required int roundNumber,
    required int totalRounds,

    /// 이번 판의 수배범. 나머지는 모두 보안관이다
    required int wantedParticipantId,

    /// 이번 판 시작 시각 (ISO-8601)
    required String startedAt,

    /// 게임 전체(1판) 시작 시각
    String? gameStartedAt,
    @Default(0) int bounty,

    /// 지난 판 결과. 첫 판과 상태 조회에는 없다
    WantedPreviousRound? previous,
  }) = _WantedRoundModel;

  factory WantedRoundModel.fromJson(Map<String, dynamic> json) =>
      _$WantedRoundModelFromJson(json);
}

/// 지난 판 결과
@freezed
abstract class WantedPreviousRound with _$WantedPreviousRound {
  const factory WantedPreviousRound({
    required int roundNumber,

    /// 수배범을 잡은 보안관. 잡히지 않고 끝났으면 null
    int? winnerParticipantId,
    @Default('') String reason,
  }) = _WantedPreviousRound;

  factory WantedPreviousRound.fromJson(Map<String, dynamic> json) =>
      _$WantedPreviousRoundFromJson(json);
}
