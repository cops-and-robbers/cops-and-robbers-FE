import 'package:geolocator/geolocator.dart';

import 'entities/area_shape.dart';

/// 서버가 공개한 한 사람의 위치와 팀 (앱 이름 POLICE/ROBBER)
typedef RevealedPoint = ({String team, GeoPoint point});

/// 내 팀이 쓰는 반경. 좀비면 chaser, 생존자면 runner. null = 구역 전체
///
/// 반경은 서버가 감염 비율로 정한다 — 앱은 고르기만 한다.
int? visionRadiusFor({
  required bool isPolice,
  required int? chaserRadiusMeters,
  required int? runnerRadiusMeters,
}) => isPolice ? chaserRadiusMeters : runnerRadiusMeters;

/// 지도에 그릴 공개 위치. 나는 빼고, 같은 편은 전부, 상대는 거리 ≤ 반경인 것만(경계 위는 보인다).
/// 반경 null → 상대 전부. 내 위치 null → 상대 없음.
Map<int, GeoPoint> visibleReveals({
  required Map<int, RevealedPoint> reveals,
  required int myParticipantId,
  required String myTeam,
  required GeoPoint? myPosition,
  required int? visionRadiusMeters,
}) {
  bool canSee(GeoPoint p) {
    if (visionRadiusMeters == null) return true;
    if (myPosition == null) return false;
    return Geolocator.distanceBetween(
          myPosition.latitude,
          myPosition.longitude,
          p.latitude,
          p.longitude,
        ) <=
        visionRadiusMeters;
  }

  return {
    for (final MapEntry(key: id, value: r) in reveals.entries)
      if (id != myParticipantId && (r.team == myTeam || canSee(r.point)))
        id: r.point,
  };
}
