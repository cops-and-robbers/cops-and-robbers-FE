import 'dart:async';

import 'package:cops_and_robbers/core/widgets/map/satellite_toggle_button.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/fake_mapbox.dart';

/// 모든 테스트에 네이티브 지도 페이크를 깐다 — 지도가 화면 일부로 들어간 테스트가 많다.
/// 지도 상태를 봐야 하는 테스트는 [useFakeMapbox]를 직접 불러 돌려받는다.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  setUp(() {
    useFakeMapbox();
    satelliteMap.value = false; // 앱을 새로 켠 상태
  });
  await testMain();
}
