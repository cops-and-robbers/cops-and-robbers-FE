import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter_platform_interface/google_maps_flutter_platform_interface.dart'
    hide ScreenCoordinate;
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart'
    hide Polygon, Polyline, Size;

import '../../constants/map_styles.dart';
import 'app_map_layers.dart';
import 'night_map_layers.dart';
import 'satellite_toggle_button.dart';

// 좌표·마커 같은 값 타입은 구글 지도 엔진이 들어 있지 않은 순수 Dart 패키지 것을 그대로 쓴다.
// 화면 코드는 이 파일만 import하고, 지도 SDK 타입은 여기 밖으로 내보내지 않는다.
export 'package:google_maps_flutter_platform_interface/google_maps_flutter_platform_interface.dart'
    show
        BitmapDescriptor,
        BytesMapBitmap,
        CameraPosition,
        CameraTargetBounds,
        CameraUpdate,
        Circle,
        CircleId,
        GroundOverlay,
        GroundOverlayId,
        LatLng,
        LatLngBounds,
        MapBitmapScaling,
        Marker,
        MarkerId,
        MinMaxZoomPreference,
        PatternItem,
        Polygon,
        PolygonId,
        Polyline,
        PolylineId;

/// Mapbox는 512px 타일을 써서 같은 축척의 줌 숫자가 앱(256px 타일 기준)보다 1 작다.
/// 앱 코드의 줌 값은 그대로 두고 여기서만 바꾼다.
const _zoomOffset = 1.0;

/// 앱 전체가 쓰는 지도 위젯. Mapbox 위에 앱 오버레이(원·다각형·선·안개·마커)를 그린다.
class AppMap extends StatefulWidget {
  const AppMap({
    super.key,
    required this.initialCameraPosition,
    this.style = MapStyles.light,
    this.onMapCreated,
    this.onCameraMoveStarted,
    this.onCameraMove,
    this.onCameraIdle,
    this.onTap,
    this.onLongPress,
    this.minMaxZoomPreference = MinMaxZoomPreference.unbounded,
    this.cameraTargetBounds = CameraTargetBounds.unbounded,
    this.circles = const {},
    this.polygons = const {},
    this.polylines = const {},
    this.markers = const {},
    this.groundOverlays = const {},
    this.gestureRecognizers = const {},
    this.myLocationEnabled = false,
    this.logoTop,
    this.scrollGesturesEnabled = true,
    this.zoomGesturesEnabled = true,
    this.rotateGesturesEnabled = true,
    this.tiltGesturesEnabled = true,
  });

  final CameraPosition initialCameraPosition;

  /// [MapStyles] 값. 위성이 켜져 있으면([satelliteMap]) 위성이 우선한다
  final String style;

  final ValueChanged<AppMapController>? onMapCreated;
  final VoidCallback? onCameraMoveStarted;
  final ValueChanged<CameraPosition>? onCameraMove;
  final VoidCallback? onCameraIdle;
  final ValueChanged<LatLng>? onTap;
  final ValueChanged<LatLng>? onLongPress;
  final MinMaxZoomPreference minMaxZoomPreference;
  final CameraTargetBounds cameraTargetBounds;
  final Set<Circle> circles;
  final Set<Polygon> polygons;
  final Set<Polyline> polylines;
  final Set<Marker> markers;

  /// 안개 그림. 한 장만 그린다
  final Set<GroundOverlay> groundOverlays;

  final Set<Factory<OneSequenceGestureRecognizer>> gestureRecognizers;
  final bool myLocationEnabled;

  /// Mapbox 로고와 ⓘ는 약관상 늘 보여야 한다. 왼쪽 위에 둘 때 지도 위쪽에서 띄우는 거리이고,
  /// null이면 왼쪽 아래에 둔다
  final double? logoTop;

  final bool scrollGesturesEnabled;
  final bool zoomGesturesEnabled;
  final bool rotateGesturesEnabled;
  final bool tiltGesturesEnabled;

  @override
  State<AppMap> createState() => _AppMapState();
}

class _AppMapState extends State<AppMap> {
  /// 카메라 변화가 이만큼 끊기면 멈춘 것으로 본다. Mapbox의 idle 이벤트는 타일을 다 받을 때까지
  /// 오지 않아, 통신이 느리면 구역 중심 갱신이 밀린다.
  static const _idleDelay = Duration(milliseconds: 150);

  /// 처음 한 번만 쓰인다. 다시 빌드할 때 값이 바뀌면 카메라가 되돌아가므로 고정해 둔다
  late final ViewportState _viewport = CameraViewportState(
    center: _point(widget.initialCameraPosition.target),
    zoom: widget.initialCameraPosition.zoom - _zoomOffset,
    bearing: widget.initialCameraPosition.bearing,
    pitch: widget.initialCameraPosition.tilt,
  );
  late final String _initialStyle = _style;
  late String _loadedStyle = _initialStyle;

  String get _style => satelliteMap.value ? MapStyles.satellite : widget.style;

  MapboxMap? _map;
  late CameraPosition _camera = widget.initialCameraPosition;
  bool _moving = false;
  Timer? _idleTimer;

  /// 스타일이 바뀌면 얹어 둔 소스·레이어·그림이 모두 지워진다. 새 스타일마다 다시 얹고,
  /// 그동안 온 갱신은 [_dirty]로 모아 둔다.
  int _styleGeneration = 0;
  bool _styleLoaded = false;
  bool _overlaysReady = false;
  bool _syncing = false;
  bool _dirty = false;

  /// 지금 지도에 올라가 있는 값 — 바뀐 것만 보낸다
  Map<String, String> _sentSources = {};
  final Map<BitmapDescriptor, String> _iconIds = Map.identity();
  Set<String> _sentIcons = {};
  MapBitmap? _sentFogImage;
  LatLngBounds? _sentFogBounds;
  double _sentFogOpacity = 0;

  @override
  void initState() {
    super.initState();
    satelliteMap.addListener(_applyStyle);
  }

  @override
  void didUpdateWidget(AppMap old) {
    super.didUpdateWidget(old);
    if (_map == null) return;
    _applyStyle();
    if (old.minMaxZoomPreference != widget.minMaxZoomPreference) {
      _run('줌 범위', _applyZoomRange);
    }
    if (old.cameraTargetBounds != widget.cameraTargetBounds) {
      _run('이동 범위', _returnToBounds);
    }
    if (old.scrollGesturesEnabled != widget.scrollGesturesEnabled ||
        old.zoomGesturesEnabled != widget.zoomGesturesEnabled ||
        old.rotateGesturesEnabled != widget.rotateGesturesEnabled ||
        old.tiltGesturesEnabled != widget.tiltGesturesEnabled) {
      _run('제스처 설정', _applyGestures);
    }
    if (old.myLocationEnabled != widget.myLocationEnabled && _overlaysReady) {
      _run('내 위치 표시', _applyMyLocation);
    }
    _syncOverlays();
  }

  @override
  void dispose() {
    satelliteMap.removeListener(_applyStyle);
    _idleTimer?.cancel();
    super.dispose();
  }

  void _applyStyle() {
    final map = _map;
    if (map == null || _loadedStyle == _style) return;
    final style = _loadedStyle = _style;
    _styleLoaded = false;
    // 새 지도를 못 받는 동안(오프라인)에는 이전 지도가 남는다 — 그 위의 구역·표시는 계속 갱신한다.
    // 연결이 돌아오면 Mapbox가 새 지도를 마저 받고, 그때 [_onStyleLoaded]가 다시 얹는다
    _run('지도 종류 변경', () => map.loadStyleURI(style));
  }

  /// 네이티브 호출 실패가 화면을 막지 않게 기록만 남긴다
  Future<void> _run(String what, Future<void> Function() action) async {
    try {
      await action();
    } catch (e) {
      if (mounted) debugPrint('❌ AppMap: $what 실패 - $e');
    }
  }

  void _onMapCreated(MapboxMap map) {
    if (!mounted) return;
    _map = map;
    if (widget.onTap != null) {
      map.addInteraction(
        TapInteraction.onMap((c) => widget.onTap?.call(_latLng(c.point))),
      );
    }
    if (widget.onLongPress != null) {
      map.addInteraction(
        LongTapInteraction.onMap(
          (c) => widget.onLongPress?.call(_latLng(c.point)),
        ),
      );
    }
    _run('지도 장식', () async {
      await map.scaleBar.updateSettings(ScaleBarSettings(enabled: false));
      await map.compass.updateSettings(CompassSettings(enabled: false));
      final isIOS = defaultTargetPlatform == TargetPlatform.iOS;
      final top = widget.logoTop ?? 8;
      final position = widget.logoTop != null
          ? OrnamentPosition.TOP_LEFT
          : OrnamentPosition.BOTTOM_LEFT;
      await map.logo.updateSettings(
        LogoSettings(
          position: position,
          marginLeft: 8,
          marginTop: top,
          marginBottom: 8,
        ),
      );
      // iOS 기본값은 오른쪽 아래라 버튼과 겹친다 — 양쪽 다 로고 바로 옆에 붙인다
      await map.attribution.updateSettings(
        AttributionSettings(
          position: position,
          // iOS의 ⓘ는 44 크기 터치 영역 가운데 그려져, 그만큼 당겨야 로고와 줄이 맞는다
          marginLeft: isIOS ? 87 : 98,
          marginTop: isIOS ? top - 21 : top,
          marginBottom: 8,
        ),
      );
    });
    _run('제스처 설정', _applyGestures);
    _run('줌 범위', _applyZoomRange);
    // 만드는 사이 다크·위성으로 바뀌었으면 맞춘다
    _applyStyle();
    widget.onMapCreated?.call(AppMapController._(map));
    if (_styleLoaded) _setUpOverlays();
  }

  /// 줌 범위만 Mapbox에 맡긴다. 이동 범위까지 넘기면 지도 중심이 아니라 화면 세로 전체를 가둬서,
  /// 구역이 한눈에 안 들어오고 위아래로 끌리지도 않는다 — 이동 범위는 [_returnToBounds]가 지킨다
  Future<void> _applyZoomRange() async {
    final zoom = widget.minMaxZoomPreference;
    await _map?.setBounds(
      CameraBoundsOptions(
        minZoom: (zoom.minZoom ?? _zoomOffset) - _zoomOffset,
        maxZoom: (zoom.maxZoom ?? 22) - _zoomOffset,
      ),
    );
  }

  /// 지도 중심이 허용 범위를 벗어났으면 가장 가까운 가장자리로 되돌린다
  Future<void> _returnToBounds() async {
    final bounds = widget.cameraTargetBounds.bounds;
    final at = _camera.target;
    if (bounds == null || bounds.contains(at)) return;
    final LatLngBounds(southwest: sw, northeast: ne) = bounds;
    await _map?.easeTo(
      CameraOptions(
        center: _point(
          LatLng(
            at.latitude.clamp(sw.latitude, ne.latitude),
            at.longitude.clamp(sw.longitude, ne.longitude),
          ),
        ),
      ),
      MapAnimationOptions(duration: 200),
    );
  }

  Future<void> _applyGestures() async {
    await _map?.gestures.updateSettings(
      GesturesSettings(
        scrollEnabled: widget.scrollGesturesEnabled,
        pinchPanEnabled: widget.scrollGesturesEnabled,
        pinchToZoomEnabled: widget.zoomGesturesEnabled,
        doubleTapToZoomInEnabled: widget.zoomGesturesEnabled,
        doubleTouchToZoomOutEnabled: widget.zoomGesturesEnabled,
        quickZoomEnabled: widget.zoomGesturesEnabled,
        rotateEnabled: widget.rotateGesturesEnabled,
        pitchEnabled: widget.tiltGesturesEnabled,
      ),
    );
  }

  Future<void> _applyMyLocation() async {
    await _map?.location.updateSettings(
      LocationComponentSettings(
        enabled: widget.myLocationEnabled,
        showAccuracyRing: true,
        puckBearingEnabled: true,
        puckBearing: PuckBearing.HEADING,
        layerAbove: topShapeLayerId,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 오버레이
  // ---------------------------------------------------------------------------

  void _onStyleLoaded() {
    if (!mounted) return;
    _styleLoaded = true;
    if (_map != null) _setUpOverlays();
  }

  Future<void> _setUpOverlays() async {
    final map = _map!;
    final generation = ++_styleGeneration;
    _overlaysReady = false;
    final language = Localizations.localeOf(context).languageCode;
    if (_loadedStyle == MapStyles.dark) {
      await _run('다크 지도 보강', () => _addNightDetails(map));
      await _run('교통 정보 숨김', () => _removeTraffic(map));
    } else {
      await _run(
        '역 이름 언어',
        () => map.setStyleLayerProperty(
          'transit-label',
          'text-field',
          stationNameField,
        ),
      );
    }
    await _run('지명 언어', () => map.localizeLabels(language, null));
    await _run('오버레이 준비', () async {
      const empty =
          '{"type":"geojson","data":{"type":"FeatureCollection","features":[]}}';
      for (final id in overlaySourceIds) {
        await map.addStyleSource(id, empty);
      }
      await map.addSource(
        ImageSource(
          id: fogLayerId,
          coordinates: imageCorners(
            LatLngBounds(
              southwest: const LatLng(0, 0),
              northeast: const LatLng(.001, .001),
            ),
          ),
        ),
      );
      for (final layer in overlayLayers) {
        await map.addStyleLayer(jsonEncode(layer), null);
      }
      if (!mounted || generation != _styleGeneration) return;
      _sentSources = {};
      _sentIcons = {};
      _sentFogImage = null;
      _sentFogBounds = null;
      _sentFogOpacity = 0;
      _overlaysReady = true;
    });
    if (!mounted || generation != _styleGeneration || !_overlaysReady) return;
    if (widget.myLocationEnabled) await _run('내 위치 표시', _applyMyLocation);
    _syncOverlays();
  }

  /// 차량용 스타일에 빠진 산책로와 골목·장소·역 이름을 얹는다
  Future<void> _addNightDetails(MapboxMap map) async {
    await map.addStyleLayer(
      nightFootpathLayer,
      LayerPosition(below: 'road-label-navigation'),
    );
    await map.removeStyleLayer('road-label-navigation');
    await map.removeStyleLayer('poi-label');
    for (final layer in nightLabelLayers) {
      await map.addStyleLayer(layer, null);
    }
  }

  /// 막히는 길이 빨강·주황으로 칠해져 발자국·감옥 표시와 헷갈린다
  Future<void> _removeTraffic(MapboxMap map) async {
    for (final layer in await map.getStyleLayers()) {
      final id = layer?.id ?? '';
      if (id.startsWith('traffic-') || id.startsWith('incident-')) {
        await map.removeStyleLayer(id);
      }
    }
    await map.removeStyleSource('mapbox-traffic');
    await map.removeStyleSource('mapbox-incidents');
  }

  /// 지금 위젯의 오버레이를 지도에 맞춘다. 한 번에 하나만 돌고, 도는 사이 바뀐 것은 마지막
  /// 상태로 한 번 더 맞춘다 — 구역 축소처럼 프레임마다 바뀌어도 호출이 쌓이지 않는다.
  Future<void> _syncOverlays() async {
    _dirty = true;
    if (_syncing || !_overlaysReady) return;
    _syncing = true;
    try {
      while (_dirty && mounted && _overlaysReady) {
        _dirty = false;
        await _run('오버레이 갱신', _sendOverlays);
      }
    } finally {
      _syncing = false;
    }
  }

  Future<void> _sendOverlays() async {
    final map = _map!;
    final generation = _styleGeneration;
    bool stale() => !mounted || generation != _styleGeneration;

    final icons = <String, BitmapDescriptor>{};
    final sources = overlaySources(
      circles: widget.circles,
      polygons: widget.polygons,
      polylines: widget.polylines,
      markers: widget.markers,
      iconId: (icon) {
        final id = _iconIds[icon] ??= 'app-icon-${_iconIds.length}';
        icons[id] = icon;
        return id;
      },
    );
    final fog = widget.groundOverlays.firstOrNull;

    for (final MapEntry(key: id, value: icon) in icons.entries) {
      if (_sentIcons.contains(id)) continue;
      final (:png, :scale) = await _iconImage(icon);
      if (stale()) return;
      await map.addImage(id, scale, StyleImage.bytes(png));
      if (stale()) return;
      _sentIcons.add(id);
    }
    for (final MapEntry(key: id, value: data) in sources.entries) {
      if (_sentSources[id] == data) continue;
      await map.setStyleSourceProperty(id, 'data', data);
      if (stale()) return;
      _sentSources[id] = data;
    }
    await _sendFog(map, fog, stale);
  }

  Future<void> _sendFog(
    MapboxMap map,
    GroundOverlay? fog,
    bool Function() stale,
  ) async {
    if (fog != null) {
      final image = fog.image as BytesMapBitmap;
      final bounds = fog.bounds!;
      // 그림과 범위는 한 묶음이다 — 이어서 보내 어긋난 채로 보이는 시간을 줄인다
      await Future.wait([
        if (bounds != _sentFogBounds)
          map.setStyleSourceProperty(
            fogLayerId,
            'coordinates',
            imageCorners(bounds),
          ),
        if (!identical(image, _sentFogImage))
          map.updateImageForSource(
            fogLayerId,
            StyleImage.bytes(image.byteData),
          ),
      ]);
      if (stale()) return;
      _sentFogBounds = bounds;
      _sentFogImage = image;
    }
    final opacity = fog == null ? 0.0 : 1 - fog.transparency;
    if (opacity == _sentFogOpacity) return;
    await map.setStyleLayerProperty(fogLayerId, 'raster-opacity', opacity);
    if (stale()) return;
    _sentFogOpacity = opacity;
  }

  Future<({Uint8List png, double scale})> _iconImage(BitmapDescriptor icon) =>
      switch (icon) {
        BytesMapBitmap() => Future.value((
          png: icon.byteData,
          scale: icon.imagePixelRatio,
        )),
        DefaultMarker(:final hue) => defaultPin(hue ?? BitmapDescriptor.hueRed),
        _ => throw UnsupportedError('지원하지 않는 마커 그림: ${icon.runtimeType}'),
      };

  // ---------------------------------------------------------------------------
  // 카메라
  // ---------------------------------------------------------------------------

  void _onCameraChanged(CameraState state) {
    if (!mounted) return;
    final position = CameraPosition(
      target: _latLng(state.center),
      zoom: state.zoom + _zoomOffset,
      bearing: state.bearing,
      tilt: state.pitch,
    );
    // 스타일·범위를 바꿀 때도 같은 위치로 이벤트가 온다 — 움직인 것이 아니다
    if (_isSameCamera(position, _camera)) return;
    _camera = position;
    if (!_moving) {
      _moving = true;
      widget.onCameraMoveStarted?.call();
    }
    widget.onCameraMove?.call(position);
    _scheduleIdle();
  }

  static bool _isSameCamera(CameraPosition a, CameraPosition b) =>
      (a.target.latitude - b.target.latitude).abs() < 1e-7 &&
      (a.target.longitude - b.target.longitude).abs() < 1e-7 &&
      (a.zoom - b.zoom).abs() < 1e-4 &&
      (a.bearing - b.bearing).abs() < 1e-3 &&
      (a.tilt - b.tilt).abs() < 1e-3;

  void _scheduleIdle() {
    _idleTimer?.cancel();
    _idleTimer = Timer(_idleDelay, () {
      _moving = false;
      if (!mounted) return;
      widget.onCameraIdle?.call();
      _run('이동 범위', _returnToBounds);
    });
  }

  @override
  Widget build(BuildContext context) => MapWidget(
    styleUri: _initialStyle,
    viewport: _viewport,
    gestureRecognizers: widget.gestureRecognizers,
    // Android 기본값(HC)은 Flutter 그리기를 플랫폼 스레드로 옮겨, 마커 그림을 굽는 중에 앱이 죽는다.
    // 구글 지도와 같은 텍스처 방식으로 붙인다
    textureView: true,
    // ignore: experimental_member_use
    androidHostingMode: AndroidPlatformViewHostingMode.TLHC_HC,
    onMapCreated: (map) {
      _onMapCreated(map);
      // 처음 뜬 뒤 한 번은 멈춤을 알린다 — 화면들이 이걸로 첫 상태를 확정한다
      _scheduleIdle();
    },
    onStyleLoadedListener: (_) => _onStyleLoaded(),
    onCameraChangeListener: (e) => _onCameraChanged(e.cameraState),
    onMapLoadErrorListener: (e) =>
        debugPrint('❌ AppMap: 지도 불러오기 실패 - ${e.type} ${e.message}'),
  );
}

/// 지도 조작. 화면 좌표는 iOS·Android 모두 논리 픽셀이다.
class AppMapController {
  AppMapController._(this._map);

  final MapboxMap _map;

  /// 애니메이션이 시작되면 끝난다 — 다 움직일 때까지 기다리지 않는다
  Future<void> animateCamera(
    CameraUpdate update, {
    Duration duration = const Duration(milliseconds: 500),
  }) async => _map.easeTo(
    await _camera(update),
    MapAnimationOptions(duration: duration.inMilliseconds),
  );

  Future<void> moveCamera(CameraUpdate update) async =>
      _map.setCamera(await _camera(update));

  Future<CameraOptions> _camera(CameraUpdate update) async => switch (update) {
    CameraUpdateNewCameraPosition(:final cameraPosition) => CameraOptions(
      center: _point(cameraPosition.target),
      zoom: cameraPosition.zoom - _zoomOffset,
      bearing: cameraPosition.bearing,
      pitch: cameraPosition.tilt,
    ),
    CameraUpdateNewLatLng(:final latLng) => CameraOptions(
      center: _point(latLng),
    ),
    CameraUpdateNewLatLngBounds(:final bounds, :final padding) =>
      await _map.cameraForCoordinateBounds(
        _coordinateBounds(bounds),
        MbxEdgeInsets(
          top: padding,
          left: padding,
          bottom: padding,
          right: padding,
        ),
        null,
        null,
        null,
        null,
      ),
    _ => throw UnsupportedError('지원하지 않는 카메라 이동: ${update.updateType}'),
  };

  /// 화면 한가운데의 좌표
  Future<LatLng> getCenter() async =>
      _latLng((await _map.getCameraState()).center);

  Future<Offset> toScreenOffset(LatLng position) async {
    final pixel = await _map.pixelForCoordinate(_point(position));
    return Offset(pixel.x, pixel.y);
  }

  Future<LatLng> toLatLng(Offset offset) async => _latLng(
    await _map.coordinateForPixel(ScreenCoordinate(x: offset.dx, y: offset.dy)),
  );

  Future<Uint8List> takeSnapshot() => _map.snapshot();
}

Point _point(LatLng p) => Point(coordinates: Position(p.longitude, p.latitude));

LatLng _latLng(Point p) =>
    LatLng(p.coordinates.lat.toDouble(), p.coordinates.lng.toDouble());

CoordinateBounds _coordinateBounds(LatLngBounds b) => CoordinateBounds(
  southwest: _point(b.southwest),
  northeast: _point(b.northeast),
  infiniteBounds: false,
);
