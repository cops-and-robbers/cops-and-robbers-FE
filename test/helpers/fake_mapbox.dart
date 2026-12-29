// ignore_for_file: experimental_member_use, library_private_types_in_public_api

// 네이티브 Mapbox 지도만 대신하는 시스템 경계 페이크. 앱의 지도 위젯과 컨트롤러는 실제 객체를 쓴다.
import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:google_maps_flutter_platform_interface/google_maps_flutter_platform_interface.dart'
    show LatLng;
// ignore: depend_on_referenced_packages
import 'package:mapbox_maps_flutter_platform_interface/mapbox_maps_flutter_platform_interface_internal.dart'
    hide Size;
// ignore: depend_on_referenced_packages
import 'package:turf/turf.dart' show Point, Position;

/// 이 테스트의 네이티브 지도를 페이크로 바꾸고 돌려준다
FakeMapbox useFakeMapbox() {
  final fake = FakeMapbox();
  MapboxMapsFlutterPlatform.instance = fake;
  return fake;
}

/// 정해 두지 않은 네이티브 호출은 성공한 것으로 친다
mixin _NativeCallsSucceed {
  @override
  dynamic noSuchMethod(Invocation invocation) => Future<void>.value();
}

final class FakeMapbox extends MapboxMapsFlutterPlatform
    with _NativeCallsSucceed {
  /// 지금까지 만들어진 지도 (만든 순서)
  final maps = <FakeMapboxMap>[];

  /// 네이티브 지도 생성을 늦춘다
  Completer<void>? creationGate;

  FakeMapboxMap get single => maps.single;

  @override
  Widget buildView({
    required String styleUri,
    PlatformMapCreatedCallback? onMapCreated,
    ViewportState? viewport,
    ViewportTransition? viewportTransition,
    void Function(bool)? viewportTransitionCompletion,
    void Function(MapEvent)? onMapEvent,
    MapOptions? mapOptions,
    bool? textureView,
    required AndroidPlatformViewHostingMode androidHostingMode,
    Set<Factory<OneSequenceGestureRecognizer>>? gestureRecognizers,
    bool? isOpaque = true,
  }) => _FakeView(
    create: () {
      final camera = viewport! as CameraViewportState;
      final map = FakeMapboxMap._(styleUri, camera.center!, camera.zoom!);
      maps.add(map);
      return map;
    },
    gate: creationGate?.future,
    onMapCreated: onMapCreated,
    onMapEvent: onMapEvent,
  );
}

class _FakeView extends StatefulWidget {
  const _FakeView({
    required this.create,
    required this.gate,
    required this.onMapCreated,
    required this.onMapEvent,
  });

  final FakeMapboxMap Function() create;
  final Future<void>? gate;
  final PlatformMapCreatedCallback? onMapCreated;
  final void Function(MapEvent)? onMapEvent;

  @override
  State<_FakeView> createState() => _FakeViewState();
}

class _FakeViewState extends State<_FakeView> {
  late final _map = widget.create();

  @override
  void initState() {
    super.initState();
    _map._emit = (event) {
      if (mounted) widget.onMapEvent?.call(event);
    };
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (widget.gate case final gate?) await gate;
      if (!mounted) return;
      widget.onMapCreated?.call(_map);
      _map._emitStyleLoaded();
    });
  }

  @override
  Widget build(BuildContext context) => const SizedBox.expand();
}

class FakeMapboxMap
    with _NativeCallsSucceed
    implements MapboxMapPlatformInterface {
  FakeMapboxMap._(this.styleUri, Point center, this.zoom)
    : center = _latLng(center) {
    cameraTargets.add(this.center);
    style._load(styleUri);
  }

  String styleUri;
  LatLng center;

  /// Mapbox 기준 줌 (앱 줌 − 1)
  double zoom;

  /// 처음 위치와 그 뒤 카메라가 향한 곳
  final cameraTargets = <LatLng>[];

  CameraBoundsOptions? bounds;
  bool failCameraMove = false;

  /// 오프라인처럼 새 스타일을 못 받는 동안 — 그때까지 이전 지도가 그대로 남는다
  Completer<void>? styleLoadGate;
  late void Function(MapEvent) _emit;
  TypedInteraction? _longTap;

  @override
  final FakeMapboxStyle style = FakeMapboxStyle();
  @override
  final _FakeGestures gestures = _FakeGestures();
  @override
  final _FakeLocation location = _FakeLocation();
  @override
  final _FakeScaleBar scaleBar = _FakeScaleBar();
  @override
  final _FakeCompass compass = _FakeCompass();
  @override
  final _FakeLogo logo = _FakeLogo();
  @override
  final _FakeAttribution attribution = _FakeAttribution();

  void _emitStyleLoaded() => _emit(
    StyleLoadedEventData(
      timeInterval: EventTimeInterval(
        begin: DateTime.utc(2026),
        end: DateTime.utc(2026),
      ),
    ),
  );

  /// 손가락으로 지도를 옮긴 상황
  void userMovesTo(LatLng target) {
    center = target;
    cameraTargets.add(target);
    _emit(CameraChangedEventData(timestamp: 0, cameraState: _state));
  }

  void userLongPresses(LatLng at) => _longTap!.action(
    null,
    MapContentGestureContext(
      touchPosition: ScreenCoordinate(x: 0, y: 0),
      point: _point(at),
      gestureState: GestureState.ended,
    ),
  );

  CameraState get _state => CameraState(
    center: _point(center),
    padding: MbxEdgeInsets(top: 0, left: 0, bottom: 0, right: 0),
    zoom: zoom,
    bearing: 0,
    pitch: 0,
  );

  /// 새 스타일은 얹어 둔 소스·레이어·그림을 모두 지운다
  @override
  Future<void> loadStyleURI(String styleURI) async {
    if (styleLoadGate case final gate?) await gate.future;
    styleUri = styleURI;
    style._load(styleURI);
    await Future<void>.value();
    _emitStyleLoaded();
  }

  @override
  Future<void> easeTo(CameraOptions options, MapAnimationOptions? _) =>
      setCamera(options);

  @override
  Future<void> setCamera(CameraOptions options) async {
    if (failCameraMove) throw PlatformException(code: 'camera_unavailable');
    zoom = options.zoom ?? zoom;
    if (options.center case final target?) userMovesTo(_latLng(target));
  }

  @override
  Future<CameraOptions> cameraForCoordinateBounds(
    CoordinateBounds bounds,
    MbxEdgeInsets padding,
    double? bearing,
    double? pitch,
    double? maxZoom,
    ScreenCoordinate? offset,
  ) async => CameraOptions(center: bounds.southwest);

  @override
  Future<void> setBounds(CameraBoundsOptions options) async => bounds = options;

  @override
  Future<CameraState> getCameraState() async => _state;

  // 화면 한 칸을 위경도 .00001도로 보고, 지도 중심이 화면 (100, 100)이라고 치는 선형 변환
  @override
  Future<ScreenCoordinate> pixelForCoordinate(Point coordinate) async {
    final p = _latLng(coordinate);
    return ScreenCoordinate(
      x: 100 + (p.longitude - center.longitude) / .00001,
      y: 100 - (p.latitude - center.latitude) / .00001,
    );
  }

  @override
  Future<Point> coordinateForPixel(ScreenCoordinate pixel) async => _point(
    LatLng(
      center.latitude - (pixel.y - 100) * .00001,
      center.longitude + (pixel.x - 100) * .00001,
    ),
  );

  @override
  void addInteraction<T extends TypedFeaturesetFeature<FeaturesetDescriptor>>(
    TypedInteraction<T> interaction, {
    String? interactionID,
  }) {
    if (interaction.interactionType == InteractionType.longTap) {
      _longTap = interaction;
    }
  }
}

const _transitTextField =
    '["step", ["zoom"], "", 13, ["match", ["get", "mode"], ["rail", "metro_rail"], ["coalesce", ["get", "name_en"], ["get", "name"]], ""], 14, ["match", ["get", "mode"], ["bus", "bicycle"], "", ["coalesce", ["get", "name_en"], ["get", "name"]]], 18, ["coalesce", ["get", "name_en"], ["get", "name"]]]';

/// 지도에 실제로 올라간 소스·레이어·그림
class FakeMapboxStyle
    with _NativeCallsSucceed
    implements StylePlatformInterface {
  final sources = <String, Map<String, dynamic>>{};
  final layers = <String, Map<String, dynamic>>{};
  final images = <String>{};

  /// 새 스타일을 얹는다. 내비게이션 스타일에는 실시간 교통 정보가 딸려 온다
  void _load(String styleUri) {
    sources.clear();
    layers.clear();
    images.clear();
    sources['composite'] = {'type': 'vector'};
    layers['road-street'] = {'id': 'road-street', 'source': 'composite'};
    layers['poi-label'] = {'id': 'poi-label', 'source': 'composite'};
    if (!styleUri.contains('navigation')) {
      // streets-v12·satellite-streets-v12의 실제 값
      layers['transit-label'] = {
        'id': 'transit-label',
        'source': 'composite',
        'layout': {'text-field': jsonDecode(_transitTextField)},
      };
      return;
    }
    layers['road-label-navigation'] = {
      'id': 'road-label-navigation',
      'source': 'composite',
    };
    for (final (id, source) in [
      ('traffic-bridge-road-street-navigation', 'mapbox-traffic'),
      ('incident-closure-lines-navigation', 'mapbox-incidents'),
    ]) {
      sources[source] = {'type': 'vector'};
      layers[id] = {'id': id, 'source': source};
    }
  }

  /// iOS SDK는 레이어마다 첫 번째 언어 이름만 바꾼다 (`updateOnceExpression`)
  @override
  Future<void> localizeLabels(String locale, List<String>? layerIds) async {
    for (final layer in layers.values) {
      final layout = layer['layout'] as Map?;
      if (layout?['text-field'] case final List<dynamic> field) {
        layout!['text-field'] = jsonDecode(
          jsonEncode(field).replaceFirst(
            RegExp(r'\["get","name_\w+"\]'),
            '["get","name_$locale"]',
          ),
        );
      }
    }
  }

  @override
  Future<List<StyleObjectInfo?>> getStyleLayers() async => [
    for (final id in layers.keys) StyleObjectInfo(id: id, type: 'line'),
  ];

  @override
  Future<void> removeStyleLayer(String layerId) async => layers.remove(layerId);

  /// 레이어가 쓰고 있는 소스는 네이티브가 지우지 않는다
  @override
  Future<void> removeStyleSource(String sourceId) async {
    if (layers.values.any((l) => l['source'] == sourceId)) {
      throw PlatformException(code: 'source $sourceId is in use');
    }
    sources.remove(sourceId);
  }

  /// 그 소스에 올라간 도형들 (GeoJSON Feature)
  List<Map<String, dynamic>> features(String sourceId) {
    final data = sources[sourceId]!['data'];
    final json = data is String ? jsonDecode(data) : data;
    return ((json as Map)['features'] as List).cast<Map<String, dynamic>>();
  }

  @override
  Future<void> addStyleSource(String sourceId, String properties) async =>
      sources[sourceId] = jsonDecode(properties) as Map<String, dynamic>;

  @override
  Future<void> addStyleLayer(String properties, LayerPosition? _) async {
    final layer = jsonDecode(properties) as Map<String, dynamic>;
    // 없는 소스를 가리키는 레이어는 네이티브가 거절한다
    if (!sources.containsKey(layer['source'])) {
      throw PlatformException(code: 'source ${layer['source']} not found');
    }
    // 실제 SDK는 점선 무늬에 도형 속성을 읽는 식을 받지 않는다
    final dash = (layer['paint'] as Map?)?['line-dasharray'] as List?;
    if (dash != null && dash.any((v) => v is! num)) {
      throw PlatformException(code: 'data expressions not supported');
    }
    layers[layer['id'] as String] = layer;
  }

  @override
  Future<void> setStyleSourceProperty(
    String sourceId,
    String property,
    Object value,
  ) async {
    final source = sources[sourceId];
    if (source == null) throw PlatformException(code: 'source not found');
    source[property] = value;
  }

  @override
  Future<void> setStyleLayerProperty(
    String layerId,
    String property,
    Object value,
  ) async {
    final layer = layers[layerId];
    if (layer == null) throw PlatformException(code: 'layer not found');
    if (property == 'text-field') {
      (layer['layout'] as Map)[property] = jsonDecode(value as String);
      return;
    }
    (layer['paint'] as Map)[property] = value;
  }

  @override
  Future<void> updateStyleImageSourceImage(
    String sourceId,
    StyleImage image,
  ) async {
    final source = sources[sourceId];
    if (source == null) throw PlatformException(code: 'source not found');
    source['image'] = image;
  }

  @override
  Future<void> addStyleImage(
    String imageId,
    double scale,
    StyleImage image,
    bool sdf,
    List<ImageStretches?> stretchX,
    List<ImageStretches?> stretchY,
    ImageContent? content,
  ) async => images.add(imageId);
}

class _FakeGestures
    with _NativeCallsSucceed
    implements GesturesSettingsPlatformInterface {
  @override
  Stream<MapContentGestureContext> get panEvents => const Stream.empty();
  @override
  Stream<MapContentGestureContext> get zoomEvents => const Stream.empty();
  @override
  Stream<MapContentGestureContext> get rotateEvents => const Stream.empty();
  @override
  Stream<MapContentGestureContext> get pitchEvents => const Stream.empty();
  @override
  Stream<MapKeyboardGestureContext> get keyboardEvents => const Stream.empty();
}

class _FakeLocation
    with _NativeCallsSucceed
    implements LocationSettingsPlatformInterface {
  LocationComponentSettings? settings;
  @override
  Future<void> updateSettings(LocationComponentSettings value) async =>
      settings = value;
}

class _FakeScaleBar
    with _NativeCallsSucceed
    implements ScaleBarSettingsPlatformInterface {}

class _FakeCompass
    with _NativeCallsSucceed
    implements CompassSettingsPlatformInterface {}

class _FakeLogo
    with _NativeCallsSucceed
    implements LogoSettingsPlatformInterface {}

class _FakeAttribution
    with _NativeCallsSucceed
    implements AttributionSettingsPlatformInterface {}

Point _point(LatLng p) => Point(coordinates: Position(p.longitude, p.latitude));

LatLng _latLng(Point p) =>
    LatLng(p.coordinates.lat.toDouble(), p.coordinates.lng.toDouble());
