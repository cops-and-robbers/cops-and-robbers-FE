import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/models/chaser_snapshot.dart';
import '../../domain/entities/area_shape.dart';
import 'game_event_provider.dart'; // gameEventStompDatasourceProvider

part 'chaser_positions_provider.g.dart';

/// 보안관 위치 채널의 지금 상태 (participantId → 위치). [isStale]이면 흐리게 그린다.
///
/// 2초마다 바뀌므로 [GameEventState]와 따로 둔다 — 화면 전체가 아니라 마커만 다시 그린다.
@riverpod
class ChaserPositions extends _$ChaserPositions {
  /// 위치가 이보다 오래됐거나, 이만큼 묶음이 안 오면 믿을 수 없다
  static const _staleAfter = Duration(seconds: 10);

  int? _lastSentAt;
  Timer? _silenceTimer;

  @override
  Map<int, ({GeoPoint point, bool isStale})> build() {
    final sub = ref
        .watch(gameEventStompDatasourceProvider)
        .onChasers
        .listen(apply);
    ref.onDispose(() {
      sub.cancel();
      _silenceTimer?.cancel();
    });
    return const {};
  }

  void apply(ChaserSnapshot s) {
    final last = _lastSentAt;
    if (last != null && s.sentAt <= last) return;
    _lastSentAt = s.sentAt;
    _silenceTimer?.cancel();
    _silenceTimer = Timer(_staleAfter, () {
      state = {
        for (final MapEntry(:key, :value) in state.entries)
          key: (point: value.point, isStale: true),
      };
    });
    state = {
      for (final c in s.chasers)
        c.participantId: (
          point: GeoPoint(latitude: c.latitude, longitude: c.longitude),
          isStale: c.age > _staleAfter.inSeconds,
        ),
    };
  }

  /// 판이 바뀌거나 게임이 끝났다
  void clear() {
    _silenceTimer?.cancel();
    _lastSentAt = null;
    state = const {};
  }
}
