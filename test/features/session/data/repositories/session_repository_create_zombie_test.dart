import 'package:cops_and_robbers/core/constants/game_mode.dart';
import 'package:cops_and_robbers/features/game/domain/entities/area_shape.dart';
import 'package:cops_and_robbers/features/session/data/datasources/session_remote_datasource.dart';
import 'package:cops_and_robbers/features/session/data/models/create_session_response.dart';
import 'package:cops_and_robbers/features/session/data/models/game_create_request_model.dart';
import 'package:cops_and_robbers/features/session/data/repositories/session_repository_impl.dart';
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
  int? startChaserCount,
) => repo.createGame(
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
