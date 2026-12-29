/// 도둑 다크 지도(`MapStyles.dark`)에 더 얹는 기본 지도 레이어 (Mapbox 스타일 JSON).
///
/// 이 스타일은 차량용이라 산책로와 지하철역이 없고 골목 이름과 식당·극장 같은 장소도 거의 걸러 낸다.
/// 데이터는 약도(streets-v12)와 같으므로, 경찰과 같은 정보가 보이게 약도의 표시 조건을
/// 그대로 옮기고 색만 어두운 배경에 맞췄다.
library;

/// 역 이름. 약도의 표시 조건은 그대로 두고 이름만 한 번 적는다.
///
/// iOS SDK의 `localizeLabels`는 레이어마다 첫 번째 `name_en`만 앱 언어로 바꾼다. Mapbox 원본은
/// 확대 단계마다 이름을 다시 적어 두어, 크게 확대하면 역 이름이 영어로 나온다
const stationNameField =
    '["let", "station", ["coalesce", ["get", "name_en"], ["get", "name"]], '
    '["step", ["zoom"], "", '
    '13, ["match", ["get", "mode"], ["rail", "metro_rail"], ["var", "station"], ""], '
    '14, ["match", ["get", "mode"], ["bus", "bicycle"], "", ["var", "station"]], '
    '18, ["var", "station"]]]';

/// 산책로·보행자 길·계단. 찻길 옆 인도와 횡단보도는 겹쳐 보여 뺀다
const nightFootpathLayer = '''
{
  "id": "app-footpaths",
  "type": "line",
  "source": "composite",
  "source-layer": "road",
  "minzoom": 13,
  "filter": ["all", ["in", ["get", "class"], ["literal", ["path", "pedestrian"]]], ["!", ["in", ["get", "type"], ["literal", ["sidewalk", "crossing"]]]]],
  "layout": {
    "line-cap": "round",
    "line-join": "round"
  },
  "paint": {
    "line-color": "rgb(147,162,179)",
    "line-opacity": 0.6,
    "line-width": ["interpolate", ["linear"], ["zoom"], 14, 1, 18, 4]
  }
}''';

/// 이름표. 스타일에 있던 `road-label-navigation`과 `poi-label`을 대신한다
const nightLabelLayers = [
  // 길 이름 (골목 포함)
  '''
{
  "id": "app-road-label",
  "type": "symbol",
  "source": "composite",
  "source-layer": "road",
  "minzoom": 10,
  "filter": ["all", ["has", "name"], ["step", ["zoom"], ["match", ["get", "class"], ["motorway", "trunk", "primary", "secondary", "tertiary"], true, false], 12, ["match", ["get", "class"], ["motorway", "trunk", "primary", "secondary", "tertiary", "street", "street_limited"], true, false], 15, ["match", ["get", "class"], ["path", "pedestrian", "golf", "ferry", "aerialway"], false, true]]],
  "layout": {
    "text-size": ["interpolate", ["linear"], ["zoom"], 10, ["match", ["get", "class"], ["motorway", "trunk", "primary", "secondary", "tertiary"], 10, ["motorway_link", "trunk_link", "primary_link", "secondary_link", "tertiary_link", "street", "street_limited"], 9, 6.5], 18, ["match", ["get", "class"], ["motorway", "trunk", "primary", "secondary", "tertiary"], 16, ["motorway_link", "trunk_link", "primary_link", "secondary_link", "tertiary_link", "street", "street_limited"], 14, 13]],
    "text-max-angle": 30,
    "text-font": ["DIN Pro Regular", "Arial Unicode MS Regular"],
    "symbol-placement": "line",
    "text-padding": 1,
    "text-rotation-alignment": "map",
    "text-pitch-alignment": "viewport",
    "text-field": ["coalesce", ["get", "name_en"], ["get", "name"]],
    "text-letter-spacing": 0.01
  },
  "paint": {
    "text-color": "hsl(210, 20%, 85%)",
    "text-halo-color": "hsl(214, 24%, 18%)",
    "text-halo-width": 1,
    "text-halo-blur": 1
  }
}''',
  // 식당·극장·학교 같은 장소
  '''
{
  "id": "app-poi",
  "type": "symbol",
  "source": "composite",
  "source-layer": "poi_label",
  "minzoom": 6,
  "filter": ["<=", ["get", "filterrank"], ["+", ["step", ["zoom"], 0, 16, 1, 17, 2], 3]],
  "layout": {
    "text-size": ["step", ["zoom"], ["step", ["get", "sizerank"], 18, 5, 12], 17, ["step", ["get", "sizerank"], 18, 13, 12]],
    "icon-image": ["image", ["concat", ["get", "maki"], "-15"]],
    "text-font": ["DIN Pro Medium", "Arial Unicode MS Regular"],
    "text-offset": ["step", ["zoom"], ["step", ["get", "sizerank"], ["literal", [0, 0]], 5, ["literal", [0, 0.8]]], 17, ["step", ["get", "sizerank"], ["literal", [0, 0]], 13, ["literal", [0, 0.8]]]],
    "text-anchor": ["step", ["zoom"], ["step", ["get", "sizerank"], "center", 5, "top"], 17, ["step", ["get", "sizerank"], "center", 13, "top"]],
    "text-field": ["coalesce", ["get", "name_en"], ["get", "name"]]
  },
  "paint": {
    "icon-opacity": ["step", ["zoom"], ["step", ["get", "sizerank"], 0, 5, 1], 17, ["step", ["get", "sizerank"], 0, 13, 1]],
    "text-halo-color": "hsl(214, 24%, 18%)",
    "text-halo-width": 1,
    "text-halo-blur": 0.5,
    "text-color": ["match", ["get", "class"], "food_and_drink", "hsl(40, 95%, 70%)", "park_like", "hsl(110, 50%, 72%)", "education", "hsl(30, 60%, 78%)", "medical", "hsl(0, 85%, 80%)", "sport_and_leisure", "hsl(190, 60%, 72%)", ["store_like", "food_and_drink_stores"], "hsl(210, 85%, 78%)", ["commercial_services", "motorist", "lodging"], "hsl(260, 85%, 84%)", ["arts_and_entertainment", "historic", "landmark"], "hsl(320, 85%, 82%)", "hsl(210, 20%, 82%)"]
  }
}''',
  // 지하철역 (크게 확대하면 버스 정류장)
  '''
{
  "id": "app-transit",
  "type": "symbol",
  "source": "composite",
  "source-layer": "transit_stop_label",
  "minzoom": 12,
  "filter": ["step", ["zoom"], ["all", ["<=", ["get", "filterrank"], 4], ["match", ["get", "mode"], "rail", true, "metro_rail", true, false], ["!=", ["get", "stop_type"], "entrance"]], 14, ["all", ["match", ["get", "mode"], "rail", true, "metro_rail", true, false], ["!=", ["get", "stop_type"], "entrance"]], 15, ["all", ["match", ["get", "mode"], "rail", true, "metro_rail", true, "ferry", true, "light_rail", true, false], ["!=", ["get", "stop_type"], "entrance"]], 16, ["all", ["match", ["get", "mode"], "bus", false, true], ["!=", ["get", "stop_type"], "entrance"]], 17, ["!=", ["get", "stop_type"], "entrance"], 19, true],
  "layout": {
    "text-size": 12,
    "icon-image": ["get", "network"],
    "text-font": ["DIN Pro Medium", "Arial Unicode MS Regular"],
    "text-justify": ["match", ["get", "stop_type"], "entrance", "left", "center"],
    "text-offset": ["match", ["get", "stop_type"], "entrance", ["literal", [1, 0]], ["literal", [0, 0.8]]],
    "text-anchor": ["match", ["get", "stop_type"], "entrance", "left", "top"],
    "text-field": $stationNameField,
    "text-letter-spacing": 0.01,
    "text-max-width": ["match", ["get", "stop_type"], "entrance", 15, 9]
  },
  "paint": {
    "text-halo-color": "hsl(214, 24%, 18%)",
    "text-halo-width": 1,
    "text-halo-blur": 0.5,
    "text-color": "hsl(225, 85%, 82%)"
  }
}''',
];
