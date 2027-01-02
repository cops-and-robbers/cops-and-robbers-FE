import 'dart:convert';

/// 보안관 한 명의 위치. [age]는 서버가 묶음을 만들 때 그 위치가 측정된 지 몇 초였는지.
typedef ChaserEntry = ({
  int participantId,
  double latitude,
  double longitude,
  double age,
});

/// 보안관 위치 채널의 한 묶음 — `{"sentAt":ms,"chasers":[[participantId,lat,lng,age]]}`.
///
/// 2초마다 모두의 위치가 한 번에 와서 사람마다 키 이름 없는 배열을 쓴다.
class ChaserSnapshot {
  const ChaserSnapshot({required this.sentAt, required this.chasers});

  /// 서버가 묶음을 만든 시각(ms). 늦게 온 옛 묶음을 가려낸다
  final int sentAt;
  final List<ChaserEntry> chasers;

  /// 모양이 다르면 null.
  static ChaserSnapshot? tryParse(String body) {
    try {
      final json = jsonDecode(body) as Map<String, dynamic>;
      return ChaserSnapshot(
        sentAt: (json['sentAt'] as num).toInt(),
        chasers: [
          for (final row in (json['chasers'] as List).cast<List<dynamic>>())
            (
              participantId: (row[0] as num).toInt(),
              latitude: (row[1] as num).toDouble(),
              longitude: (row[2] as num).toDouble(),
              age: (row[3] as num).toDouble(),
            ),
        ],
      );
    } on FormatException {
      return null;
    } on TypeError {
      return null;
    } on RangeError {
      return null;
    }
  }
}
