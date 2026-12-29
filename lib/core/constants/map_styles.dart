/// 지도 종류 (Mapbox 스타일 주소)
abstract final class MapStyles {
  static const String light = 'mapbox://styles/mapbox/streets-v12';

  /// 도둑 팀 다크 테마. dark-v11은 길과 건물이 배경에 묻혀 야간 내비게이션용을 쓴다.
  /// 함께 오는 실시간 교통 정보는 `AppMap`이 뺀다
  static const String dark = 'mapbox://styles/mapbox/navigation-night-v1';

  /// 위성 사진 + 도로·지명
  static const String satellite =
      'mapbox://styles/mapbox/satellite-streets-v12';
}
