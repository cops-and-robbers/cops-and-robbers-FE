import 'package:freezed_annotation/freezed_annotation.dart';

part 'wanted_round_model.freezed.dart';
part 'wanted_round_model.g.dart';

/// 현상수배의 지금 판 — `WANTED_ROUND_START`의 data와 상태 조회의 `wanted` (서버 #294).
@freezed
abstract class WantedRoundModel with _$WantedRoundModel {
  const WantedRoundModel._();

  const factory WantedRoundModel({
    /// 이번 게임의 몇 번째 판 (1..[totalRounds]) — 화면에 쓴다
    required int wantedRound,

    /// 방 전체에서 판마다 1씩 늘어나는 번호 — 판별 채널 주소에 쓴다
    required int roundNumber,
    required int totalRounds,

    /// 이번 판 수배범
    required WantedRunner runner,

    /// 이번 판 시작 시각. 서버는 게임 시작 시각을 따로 주지 않는다
    required String startedAt,
    @Default(0) int bounty,

    /// 지난 판 결과. 알림에만 있다
    WantedPreviousRound? previousRound,
  }) = _WantedRoundModel;

  factory WantedRoundModel.fromJson(Map<String, dynamic> json) =>
      _$WantedRoundModelFromJson(json);

  int get wantedParticipantId => runner.participantId;
}

@freezed
abstract class WantedRunner with _$WantedRunner {
  const factory WantedRunner({
    required int participantId,
    @Default('') String nickname,
  }) = _WantedRunner;

  factory WantedRunner.fromJson(Map<String, dynamic> json) =>
      _$WantedRunnerFromJson(json);
}

@freezed
abstract class WantedPreviousRound with _$WantedPreviousRound {
  const factory WantedPreviousRound({
    /// 현상금을 가져간 사람. 이월이면 null
    int? winnerParticipantId,

    /// CAUGHT / ESCAPED / RUNNER_LEFT / OUT_OF_ZONE / DISCONNECTED
    @Default('') String reason,
  }) = _WantedPreviousRound;

  factory WantedPreviousRound.fromJson(Map<String, dynamic> json) =>
      _$WantedPreviousRoundFromJson(json);
}
