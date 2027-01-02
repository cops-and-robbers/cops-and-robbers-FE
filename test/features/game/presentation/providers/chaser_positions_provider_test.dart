import 'package:cops_and_robbers/features/game/data/models/chaser_snapshot.dart';
import 'package:cops_and_robbers/features/game/presentation/providers/chaser_positions_provider.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  /// 마커 상태를 지켜보는 컨테이너 — 아무도 안 보면 autoDispose가 상태를 버린다
  ProviderContainer watching() {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.listen(chaserPositionsProvider, (_, _) {});
    return container;
  }

  ChaserSnapshot snapshot(
    int t,
    List<(int, double, int)> chasers,
  ) => ChaserSnapshot.tryParse(
    '{"sentAt":$t,"chasers":[${[for (final (id, lat, age) in chasers) '[$id,$lat,126.978,$age]'].join(',')}]}',
  )!;

  test('older_snapshot_is_ignored_when_t_goes_backwards', () {
    final container = watching();
    final chasers = container.read(chaserPositionsProvider.notifier);

    chasers.apply(snapshot(2000, [(12, 37.5665, 0)]));
    chasers.apply(snapshot(1000, [(12, 37.5000, 0)]));
    chasers.apply(snapshot(2000, [(12, 37.4000, 0)])); // 같은 t도 옛것이다

    expect(
      container.read(chaserPositionsProvider)[12]!.point.latitude,
      37.5665,
    );
  });

  test('marker_is_dimmed_when_age_exceeds_ten_seconds', () {
    final container = watching();

    container
        .read(chaserPositionsProvider.notifier)
        .apply(snapshot(1000, [(12, 37.5, 11), (13, 37.5, 3), (14, 37.5, 10)]));

    expect(
      container
          .read(chaserPositionsProvider)
          .map((id, c) => MapEntry(id, c.isStale)),
      {12: true, 13: false, 14: false},
    );
  });

  test('all_markers_dim_when_no_snapshot_for_ten_seconds', () {
    fakeAsync((async) {
      final container = watching();
      final chasers = container.read(chaserPositionsProvider.notifier);
      Iterable<bool> stale() =>
          container.read(chaserPositionsProvider).values.map((c) => c.isStale);
      chasers.apply(snapshot(1000, [(12, 37.5, 0), (13, 37.5, 0)]));
      async.elapse(const Duration(seconds: 8));
      // 새 묶음이 오면 10초를 처음부터 다시 센다
      chasers.apply(snapshot(2000, [(12, 37.5, 0), (13, 37.5, 0)]));

      async.elapse(const Duration(seconds: 9));
      expect(stale(), [false, false]);
      async.elapse(const Duration(seconds: 1));

      expect(stale(), [true, true]);
    });
  });

  // 판이 바뀌면 비운다. 새 판의 첫 묶음은 지난 판의 t와 견주지 않는다
  test('new_snapshot_is_accepted_when_positions_were_cleared', () {
    final container = watching();
    final chasers = container.read(chaserPositionsProvider.notifier)
      ..apply(snapshot(2000, [(12, 37.5, 0)]))
      ..clear();
    expect(container.read(chaserPositionsProvider), isEmpty);

    chasers.apply(snapshot(1000, [(13, 37.5, 0)]));

    expect(container.read(chaserPositionsProvider).keys, [13]);
  });

  test('tryParse_returns_null_when_body_is_malformed', () {
    expect(
      [
        'not json',
        '[]',
        '{"chasers":[]}',
        '{"sentAt":1}',
        '{"sentAt":"1","chasers":[]}',
        '{"sentAt":1,"chasers":[[12,37.5]]}',
        '{"sentAt":1,"chasers":[[12,"37.5",126.9,0]]}',
      ].map(ChaserSnapshot.tryParse),
      everyElement(isNull),
    );
    // 모양이 맞으면 읽는다
    expect(
      ChaserSnapshot.tryParse('{"sentAt":1,"chasers":[[12,37.5,126.9,4]]}')!
          .chasers,
      [(participantId: 12, latitude: 37.5, longitude: 126.9, age: 4.0)],
    );
  });
}
