import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/features/game/domain/entities/area_shape.dart';
import 'package:cops_and_robbers/features/session/data/datasources/session_remote_datasource.dart';
import 'package:cops_and_robbers/features/session/data/models/create_session_response.dart';
import 'package:cops_and_robbers/features/session/data/models/game_create_request_model.dart';
import 'package:cops_and_robbers/features/session/data/models/join_game_request.dart';
import 'package:cops_and_robbers/features/session/data/repositories/session_repository_impl.dart';
import 'package:cops_and_robbers/features/session/domain/entities/wanted_settings.dart';
import 'package:flutter_test/flutter_test.dart';

/// createGame만 받아 요청을 기록하는 가짜 서버 경계. 나머지 호출은 쓰이지 않는다.
class _FakeDataSource implements SessionRemoteDataSource {
  GameCreateRequestModel? lastRequest;

  @override
  Future<CreateSessionResponse> createGame(
    GameCreateRequestModel request,
  ) async {
    lastRequest = request;
    return CreateSessionResponse.fromJson({
      'gameId': 1,
      'inviteCode': 'ABC123',
      'status': 'WAITING',
      'roundDurationMinutes': 30,
      'locationRevealIntervalMinutes': 5,
      'policeWaitMinutes': 3,
      'maxParticipants': 10,
      'createdAt': '2026-01-16T01:25:37+09:00',
    });
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

Future<void> _create(
  SessionRepositoryImpl repo,
  GameMode mode,
  int? startChaserCount, {
  WantedSettings? wanted,
}) => repo.createGame(
  gameMode: mode,
  area: const GameAreaEntity(
    playground: AreaShape.circle(
      center: GeoPoint(latitude: 37.5, longitude: 127.0),
      radiusInMeters: 500,
    ),
  ),
  roundDurationMinutes: 30,
  locationRevealIntervalMinutes: 5,
  policeWaitMinutes: 3,
  maxParticipants: 10,
  startChaserCount: startChaserCount,
  wanted: wanted,
);

void main() {
  test(
    'create_request_carries_two_start_zombies_when_host_creates_zombie_room',
    () async {
      final fake = _FakeDataSource();
      await _create(SessionRepositoryImpl(fake), GameMode.zombie, 2);

      expect(fake.lastRequest!.toJson()['settings']['startChaserCount'], 2);
    },
  );

  test(
    'create_request_carries_wanted_block_and_support_flag_when_wanted',
    () async {
      final fake = _FakeDataSource();
      await _create(
        SessionRepositoryImpl(fake),
        GameMode.wanted,
        null,
        wanted: WantedSettings.recommended(participants: 10),
      );

      expect(fake.lastRequest!.toJson(), {
        'gameMode': 'WANTED',
        'area': {
          'areaType': 'CIRCLE',
          'circle': {
            'playgroundCenter': {'latitude': 37.5, 'longitude': 127.0},
            'playgroundRadiusInMeters': 500,
          },
        },
        'settings': {
          // 현상수배는 초 단위 값만 쓴다 — 분 필드는 서버 검증을 지나는 자리 채움
          'roundDurationMinutes': 30,
          'locationRevealIntervalMinutes': 5,
          'chaserWaitMinutes': 5,
          'maxParticipants': 10,
          'shrinkFinalRadiusInMeters': null,
          'radioEnabled': false,
          'wanted': {
            'rounds': 7,
            'roundSeconds': 180,
            'headStartSeconds': 30,
            'revealIntervalSeconds': 60,
          },
        },
        'supportsWanted': true,
      });
    },
  );

  test('join_request_carries_support_flag_when_joining_by_invite_code', () {
    // 초대 코드·딥링크·QR·커뮤니티 참여가 모두 이 모델 하나를 지난다
    expect(const JoinGameRequest(inviteCode: 'ABC123').toJson(), {
      'inviteCode': 'ABC123',
      'supportsWanted': true,
    });
  });

  test(
    'create_request_omits_start_zombies_when_host_creates_wanted_room',
    () async {
      // 현상수배도 팀은 서버가 뽑지만 시작 인원을 방장이 정하지 않는다
      final fake = _FakeDataSource();
      await _create(SessionRepositoryImpl(fake), GameMode.wanted, 2);

      final json = fake.lastRequest!.toJson();
      expect(json['gameMode'], 'WANTED');
      expect(
        (json['settings'] as Map).containsKey('startChaserCount'),
        isFalse,
      );
    },
  );

  test(
    'create_request_omits_start_zombies_when_host_creates_hide_and_seek_room',
    () async {
      final fake = _FakeDataSource();
      await _create(SessionRepositoryImpl(fake), GameMode.hideAndSeek, 2);

      expect(
        (fake.lastRequest!.toJson()['settings'] as Map).containsKey(
          'startChaserCount',
        ),
        isFalse,
      );
    },
  );
}
