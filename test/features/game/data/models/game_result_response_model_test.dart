import 'package:cops_and_robbers/features/game/data/models/game_result_response_model.dart';
import 'package:cops_and_robbers/features/game/data/models/wanted_result_model.dart';
import 'package:cops_and_robbers/features/game/domain/entities/game_result_entity.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const base = {
    'winnerTeam': 'POLICE',
    'durationSeconds': 1800,
    'totalArrestCount': 12,
    'remainingRobberCount': 0,
  };

  test('maps_team_mvp_nicknames_to_entity_when_both_present', () {
    final model = GameResultResponseModel.fromJson({
      ...base,
      'policeMvp': {'nickname': '번개경찰'},
      'robberMvp': {'nickname': '그림자'},
    });

    expect(
      model.toEntity(),
      const GameResultEntity(
        winnerTeam: 'POLICE',
        durationSeconds: 1800,
        totalArrestCount: 12,
        remainingRobberCount: 0,
        policeMvpNickname: '번개경찰',
        robberMvpNickname: '그림자',
      ),
    );
  });

  // 도둑이 전원 중도 퇴장해 후보가 없으면 서버는 그 팀만 null로 준다.
  test('keeps_police_mvp_and_drops_robber_mvp_when_every_robber_left', () {
    final model = GameResultResponseModel.fromJson({
      ...base,
      'policeMvp': {'nickname': '번개경찰'},
      'robberMvp': null,
    });

    expect(model.toEntity().policeMvpNickname, '번개경찰');
    expect(model.toEntity().robberMvpNickname, isNull);
  });

  // 마지막 `GAME_OVER` — 한 판의 기록이 깨져도 순위와 나머지 판은 보여야 한다
  test('skips_only_broken_rounds_when_wanted_result_has_one', () {
    const good = {'wantedRound': 2, 'runnerUserId': 11, 'bounty': 1};
    final result = WantedResultModel.fromJson({
      'rankings': [
        {'userId': 5, 'nickname': '번개', 'bounty': 1, 'rank': 1, 'left': false},
      ],
      'rounds': [
        {'wantedRound': 1, 'runnerUserId': null},
        'x',
        good,
      ],
    });

    expect(
      result,
      WantedResultModel(
        ranking: const [
          WantedRankModel(userId: 5, nickname: '번개', bounty: 1, rank: 1),
        ],
        rounds: [WantedRoundResultModel.fromJson(good)],
      ),
    );
  });

  // 결과 조회에는 순위만 있고 판별 기록이 없다
  test('keeps_ranking_when_lookup_has_wanted_rankings', () {
    final model = GameResultResponseModel.fromJson({
      ...base,
      'winnerTeam': null,
      'wantedRankings': [
        {'userId': 5, 'nickname': '번개', 'bounty': 3, 'rank': 1},
      ],
    });

    expect(
      model.toEntity().wantedResult,
      const WantedResultModel(
        ranking: [
          WantedRankModel(userId: 5, nickname: '번개', bounty: 3, rank: 1),
        ],
      ),
    );
  });

  // 다른 모드의 서버 응답은 `wantedRankings: null`이다
  test('has_no_wanted_result_when_rankings_are_null', () {
    final model = GameResultResponseModel.fromJson({
      ...base,
      'wantedRankings': null,
    });

    expect(model.toEntity().wantedResult, isNull);
  });

  // 앱이 BE #212보다 먼저 배포되면 서버는 두 필드를 아예 내려주지 않는다.
  test('parses_without_mvp_when_server_predates_mvp_fields', () {
    final model = GameResultResponseModel.fromJson(base);

    expect(
      model.toEntity(),
      const GameResultEntity(
        winnerTeam: 'POLICE',
        durationSeconds: 1800,
        totalArrestCount: 12,
        remainingRobberCount: 0,
      ),
    );
  });
}
