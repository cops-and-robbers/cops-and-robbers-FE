import 'package:cops_and_robbers/core/network/server_term_compat.dart';
import 'package:cops_and_robbers/features/game/data/models/game_state_model.dart';
import 'package:cops_and_robbers/features/session/data/models/in_game_participants_response.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('state_reads_my_team_when_server_drew_me_as_zombie_at_start', () {
    final state = GameStateModel.fromJson(
      toAppTerms({
            'participants': [
              {
                'participantId': 11,
                'nickname': '민수',
                'team': 'POLICE',
                'status': 'POLICE_WAITING',
              },
              {
                'participantId': 22,
                'nickname': '지우',
                'team': 'ROBBER',
                'status': 'ALIVE',
              },
            ],
          })!
          as Map<String, dynamic>,
    );
    expect(state.teamOf(11), 'POLICE');
    expect(state.teamOf(22), 'ROBBER');
    expect(state.teamOf(99), isNull);
  });

  test(
    'reveal_locations_keep_sides_apart_when_server_uses_new_chaser_runner_names',
    () {
      final state = GameStateModel.fromJson(
        toAppTerms({
              'runnerLocations': [
                {
                  'participantId': 11,
                  'nickname': '민수',
                  'team': 'CHASER',
                  'latitude': 37.55,
                  'longitude': 127.07,
                },
                {
                  'participantId': 22,
                  'nickname': '지우',
                  'team': 'RUNNER',
                  'latitude': 37.551,
                  'longitude': 127.07,
                },
              ],
              'chaserVisionRadiusInMeters': 300,
              'runnerVisionRadiusInMeters': null,
            })!
            as Map<String, dynamic>,
      );
      expect(state.robberLocations.map((l) => l.team), ['POLICE', 'ROBBER']);
      expect(state.chaserVisionRadiusInMeters, 300);
      expect(state.runnerVisionRadiusInMeters, isNull);
    },
  );

  test(
    'reveal_location_counts_as_runner_when_classic_room_response_has_no_team',
    () {
      final loc = RobberLocationInfoModel.fromJson({
        'participantId': 22,
        'nickname': '지우',
        'latitude': 37.55,
        'longitude': 127.07,
      });
      expect(loc.team, 'ROBBER');
    },
  );

  test(
    'participants_list_reports_me_as_zombie_when_i_was_infected_while_app_was_away',
    () {
      final roster = InGameParticipantsResponse.fromJson({
        'police': [
          {'participantId': 11, 'nickname': '민수', 'status': 'ALIVE'},
          {'participantId': 22, 'nickname': '지우', 'status': 'ALIVE'},
        ],
        'robbers': [
          {'participantId': 33, 'nickname': '하늘', 'status': 'ALIVE'},
        ],
      });
      expect(roster.teamOf(22), 'POLICE');
      expect(roster.teamOf(33), 'ROBBER');
      expect(roster.teamOf(99), isNull);
    },
  );
}
