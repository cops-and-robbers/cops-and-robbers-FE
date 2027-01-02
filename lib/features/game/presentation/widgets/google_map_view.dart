import 'dart:async';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart'; // SvgStringLoader + vg const re-export

import '../../../../core/widgets/map/app_map.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/constants/map_styles.dart';
import '../../../../../core/services/location/device_location_service.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/game_mode.dart';
import '../../domain/entities/area_shape.dart';
import '../../domain/entities/ping.dart';
import '../../domain/zone_grid.dart';
import 'grid_label_marker_factory.dart';
import 'map_error_widget.dart';
import 'ping_marker_factory.dart';
import 'vision_shade.dart';

enum LocationCameraResult {
  failed,
  initialized,

  /// 카메라 이동을 실행했거나 네이티브 지도 생성 후 실행하도록 예약했다.
  moved,
}

/// Google Maps 기반 게임 지도 뷰
///
/// - 내장 위치 마커 사용 (myLocationEnabled)
/// - [updateAreaCircles]로 플레이그라운드·감옥 원 추가
class GoogleMapView extends StatefulWidget {
  const GoogleMapView({
    super.key,
    this.initialTarget,
    this.onCameraMoveStarted,
    this.onLongPress,
    this.isDarkMode = false,
    this.isSatellite = false,
    this.logoTop,
    this.isArrested = false,
  });

  /// GPS를 기다리는 동안 사용할 해당 게임 구역의 중심점.
  final LatLng? initialTarget;
  final VoidCallback? onCameraMoveStarted;
  final ValueChanged<LatLng>? onLongPress;
  final bool isDarkMode;

  /// 위성 지도 위인지 — 선을 사진에서도 보이는 색으로 그린다
  final bool isSatellite;

  /// 지도 로고를 위에서 띄우는 거리 — 지도 위쪽을 덮는 앱바에 가리지 않게 한다
  final double? logoTop;
  final bool isArrested;

  @override
  State<GoogleMapView> createState() => GoogleMapViewState();
}

class GoogleMapViewState extends State<GoogleMapView>
    with WidgetsBindingObserver {
  AppMapController? _controller;
  LatLng? _initialTarget;
  LatLng? _pendingCameraTarget;
  bool _initialLocationPending = true;

  Set<Circle> _areaCircles = {};
  Set<Polygon> _areaPolygons = {};

  /// 축소 연출 직전 카메라로 돌아가기 위해 마지막 위치를 기억한다 (#668)
  CameraPosition? _lastCameraPosition;

  /// 축소 연출 중에는 지도 제스처를 막는다 — 제스처가 들어오면 카메라 애니메이션이 끊긴다
  bool _gesturesLocked = false;

  /// 다음 축소 경계 점선 (#668). Polygon은 테두리 패턴이 없어 Polyline으로 그린다.
  Set<Polyline> _boundaryPolylines = {};
  Timer? _jailPulseTimer;
  double _jailPulse = 0;

  void _syncJailPulse() {
    _jailPulseTimer?.cancel();
    _jailPulse = 0;
    if (!widget.isArrested ||
        MediaQuery.disableAnimationsOf(context) ||
        !TickerMode.of(context) ||
        (WidgetsBinding.instance.lifecycleState != null &&
            WidgetsBinding.instance.lifecycleState !=
                AppLifecycleState.resumed)) {
      return;
    }
    // 네이티브 지도 업데이트는 프레임마다 보내지 않고 200ms 간격으로 제한한다.
    _jailPulseTimer = Timer.periodic(const Duration(milliseconds: 200), (
      timer,
    ) {
      setState(() => _jailPulse = (1 - cos(timer.tick * pi / 6)) / 2);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncJailPulse();
  }

  @override
  void didUpdateWidget(GoogleMapView oldWidget) {
    super.didUpdateWidget(oldWidget);
    _initialTarget ??= widget.initialTarget;
    if (oldWidget.isArrested != widget.isArrested) _syncJailPulse();
    if (oldWidget.isDarkMode != widget.isDarkMode && _grid != null) {
      unawaited(updateGrid(_grid));
    }
    // 감염으로 화면이 어두워지면 안개도 그 색으로 다시 굽는다
    if (oldWidget.isDarkMode != widget.isDarkMode) _requestFog();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _syncJailPulse();
  }

  double _minZoom = 12.0;

  /// 카메라 이동 허용 범위 — 구역 로드 전에는 무제한
  CameraTargetBounds _cameraTargetBounds = CameraTargetBounds.unbounded;

  // 도둑 공개 위치 마커
  BitmapDescriptor? _redRobberMarker;
  BitmapDescriptor? _greenRobberMarker;

  // 좀비 모드 공개 위치 마커 — 양쪽이 섞여 공개되므로 발자국 대신 팀 얼굴로 구분한다
  BitmapDescriptor? _zombieMarker;
  BitmapDescriptor? _survivorMarker;
  Set<Marker> _robberMarkers = {};

  // 현상수배 보안관 마커 — 팀 얼굴. 판마다 내 역할(테마)이 바뀌므로 두 벌을 두고 build에서 고른다
  BitmapDescriptor? _policeLightMarker;
  BitmapDescriptor? _policeDarkMarker;
  Map<int, ({LatLng position, bool isStale})> _chasers = const {};

  /// 오래된 보안관 위치의 진하기
  static const _staleChaserAlpha = 0.4;

  // 핑 마커 (도둑 마커와 별도 세트, build에서 병합)
  Set<Marker> _pingMarkers = {};

  // 좌표 격자 (#636) — 선은 바로, 라벨은 비트맵을 만든 뒤 표시. 축소하면 라벨만 숨긴다
  ZoneGrid? _grid;
  Set<Marker> _gridLabelMarkers = {};
  bool _gridLabelsVisible = true;
  int _gridGeneration = 0;
  double _zoom = _initialZoom;
  static const _initialZoom = 16.0;

  // 페이드 애니메이션용 마커 원본 데이터 (alpha 재계산 시 사용)
  Map<int, LatLng> _robberLocations = {};
  bool _robberIsPolice = false;

  /// 좀비 모드: 같은 편 id(초록). null이면 [_robberIsPolice]로 전부 한 색
  Set<int>? _robberAllyIds;

  /// 좀비 모드 시야(중심·화면 반경·지금 구역·진하기) — 구역 원과 따로 들고 build에서 합친다.
  ({LatLng center, double radius, AreaShape zone, double opacity})? _vision;

  /// 안개 무늬 — 테마별로 한 번만 그린다. key = isDark (#759)
  final Map<bool, ui.Image> _fogPatterns = {};

  /// 지도에 붙어 있는 안개 그림과 그 입력. 그림과 범위는 같은 입력에서 나온 한 묶음으로만 바뀐다
  ({FogSpec spec, BytesMapBitmap image})? _fog;

  /// 그려야 할 안개 입력. 굽는 중에 바뀌면 끝난 뒤 이 값으로 한 번 더 굽는다
  FogSpec? _fogWanted;
  Future<void>? _fogJob;

  /// 진행 중인 안개 굽기. 없으면 null
  @visibleForTesting
  Future<void>? get fogJob => _fogJob;

  // 도둑별 발자국 회전 각도
  final _random = Random();

  /// 현재 화면에 표시 중인 회전값 (페이드 아웃 시 사용)
  Map<int, double> _robberRotations = {};

  /// 다음 페이드 인 시 적용할 회전값 — alpha=0 순간에 _robberRotations로 교체
  Map<int, double> _pendingRotations = {};

  // 페이드 깜빡임 애니메이션 (등장 시 3회, 1사이클 = 1400ms)
  Timer? _blinkTimer;
  static const _blinkCycles = 3;
  static const _fadeStepInterval = Duration(milliseconds: 140);

  // 아이콘 로드 전 수신된 업데이트 캐시
  ({Map<int, LatLng> locations, bool isPolice, Set<int>? allyIds})?
  _pendingRobbers;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    debugPrint('========================================');
    debugPrint('🗺️ GoogleMapView initState 시작');
    debugPrint('🗺️ isDarkMode: ${widget.isDarkMode}');
    debugPrint('========================================');
    _initialTarget = widget.initialTarget;
    _preloadIcons();
    _loadInitialLocation();
  }

  @override
  void dispose() {
    debugPrint('🗺️ GoogleMapView dispose');
    _blinkTimer?.cancel();
    _jailPulseTimer?.cancel();
    for (final pattern in _fogPatterns.values) {
      pattern.dispose();
    }
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // ---------------------------------------------------------------------------
  // 아이콘 사전 로드
  // ---------------------------------------------------------------------------

  /// 발자국 마커 가로·세로 크기 (logical px) — 개별 조절 가능
  static const _shoeprintWidth = 54.0;
  static const _shoeprintHeight = 38.0;

  /// 좀비 모드 팀 얼굴 마커 한 변 (logical px)
  static const _teamFaceSize = 32.0;

  /// 발자국(shoeprint) SVG 기반 도둑 공개 위치 마커 BitmapDescriptor 생성
  ///
  /// SVG fill 색상을 교체한 뒤 flutter_svg로 렌더링하여 PNG 바이트로 변환.
  /// [color] 경찰 시점: AppColors.red / 도둑 시점: AppColors.green
  Future<BitmapDescriptor> _createShoeprintDescriptor(Color color) async {
    // SVG 로드 후 fill 색상 교체 (#080A0C → 타겟 색상)
    final svgString = await rootBundle.loadString(AppIcons.shoeprint);
    final hex =
        '#${(color.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';
    final colorized = svgString.replaceAll('fill="#080A0C"', 'fill="$hex"');
    return _svgDescriptor(colorized, _shoeprintWidth, _shoeprintHeight);
  }

  /// SVG 문자열을 [width]x[height] (logical px) 마커 비트맵으로 굽는다
  Future<BitmapDescriptor> _svgDescriptor(
    String svg,
    double width,
    double height,
  ) async {
    final dpr =
        WidgetsBinding.instance.platformDispatcher.views.first.devicePixelRatio;

    final physWidth = (width * dpr).round();
    final physHeight = (height * dpr).round();

    // flutter_svg → vector_graphics Picture 생성
    final pictureInfo = await vg.loadPicture(SvgStringLoader(svg), null);

    // 물리 픽셀 크기로 스케일 조정 후 캔버스에 렌더링
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    canvas.scale(
      physWidth / pictureInfo.size.width,
      physHeight / pictureInfo.size.height,
    );
    canvas.drawPicture(pictureInfo.picture);
    pictureInfo.picture.dispose();

    final picture = recorder.endRecording();
    final image = await picture.toImage(physWidth, physHeight);
    picture.dispose(); // ui.Picture는 toImage 후 불필요 — 즉시 해제

    try {
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      if (bytes == null) {
        throw StateError('마커 비트맵 인코딩 실패 (toByteData returned null)');
      }
      return BitmapDescriptor.bytes(
        bytes.buffer.asUint8List(),
        imagePixelRatio: dpr,
      );
    } finally {
      image.dispose(); // ui.Image는 네이티브 리소스 — 예외 여부 무관하게 해제
    }
  }

  /// 도둑 공개 위치 마커 아이콘 사전 로드
  ///
  /// SVG 렌더링 실패 시 기본 마커로 폴백하여 [_pendingRobbers]가 막히지 않도록 보장.
  Future<void> _preloadIcons() async {
    try {
      _redRobberMarker = await _createShoeprintDescriptor(AppColors.red);
      _greenRobberMarker = await _createShoeprintDescriptor(AppColors.green);
      for (final isZombie in [true, false]) {
        final svg = await rootBundle.loadString(
          AppIcons.role(
            isPolice: isZombie,
            isDark: false,
            mode: GameMode.zombie,
          ),
        );
        final icon = await _svgDescriptor(svg, _teamFaceSize, _teamFaceSize);
        if (isZombie) {
          _zombieMarker = icon;
        } else {
          _survivorMarker = icon;
        }
      }
      for (final isDark in [false, true]) {
        final svg = await rootBundle.loadString(
          AppIcons.role(isPolice: true, isDark: isDark),
        );
        final icon = await _svgDescriptor(svg, _teamFaceSize, _teamFaceSize);
        if (isDark) {
          _policeDarkMarker = icon;
        } else {
          _policeLightMarker = icon;
        }
      }
      debugPrint('✅ GoogleMapView: 발자국 마커 아이콘 로드 완료');
    } catch (e) {
      // SVG 로드 실패 시 기본 마커로 대체 — null 상태로 두면 pendingRobbers가 영구 대기
      debugPrint('❌ GoogleMapView: 마커 아이콘 로드 실패, 기본 마커 사용 - $e');
      _redRobberMarker ??= BitmapDescriptor.defaultMarkerWithHue(
        BitmapDescriptor.hueRed,
      );
      _greenRobberMarker ??= BitmapDescriptor.defaultMarkerWithHue(
        BitmapDescriptor.hueGreen,
      );
      _zombieMarker ??= _greenRobberMarker;
      _survivorMarker ??= BitmapDescriptor.defaultMarkerWithHue(
        BitmapDescriptor.hueAzure,
      );
      _policeLightMarker ??= BitmapDescriptor.defaultMarkerWithHue(
        BitmapDescriptor.hueAzure,
      );
      _policeDarkMarker ??= _policeLightMarker;
    } finally {
      _applyPendingUpdates();
    }
  }

  void _applyPendingUpdates() {
    // 아이콘보다 먼저 온 보안관 위치는 다시 그리기만 하면 나온다
    if (mounted && _chasers.isNotEmpty) setState(() {});
    if (_pendingRobbers case final p?) {
      _pendingRobbers = null;
      updateRobberMarkers(
        p.locations,
        isPolice: p.isPolice,
        allyIds: p.allyIds,
      );
    }
  }

  // ---------------------------------------------------------------------------
  // 공개 메서드
  // ---------------------------------------------------------------------------

  Future<void> _loadInitialLocation() async {
    final location = await DeviceLocationService.getCurrentLatLng();
    // 게임 구역이 먼저 표시되거나 사용자가 내 위치를 요청했다면 초기 응답은 무시한다.
    if (!mounted || !_initialLocationPending || _initialTarget != null) return;
    if (location != null) setState(() => _initialTarget = location);
  }

  Future<LocationCameraResult> moveCameraToCurrentLocation() async {
    debugPrint('📍 GoogleMap: 현재 위치로 카메라 이동 시작');
    _initialLocationPending = false;
    try {
      final pos = await DeviceLocationService.getCurrentPosition();

      if (!mounted) return LocationCameraResult.failed;
      if (pos == null) {
        debugPrint('[지도/Google] 위치 조회 실패 → 게임 구역 유지');
        return LocationCameraResult.failed;
      }

      debugPrint('[지도/Google] 초기 위치: ${pos.latitude}, ${pos.longitude}');

      final target = LatLng(pos.latitude, pos.longitude);
      if (_initialTarget == null) {
        setState(() => _initialTarget = target);
        return LocationCameraResult.initialized;
      } else {
        _pendingCameraTarget = target;
        await _applyPendingCameraTarget();
      }
      debugPrint('✅ GoogleMap: 카메라 이동 완료');
      return LocationCameraResult.moved;
    } catch (e, stack) {
      debugPrint('❌ GoogleMap: 카메라 이동 실패 - $e');
      debugPrint('Stack: $stack');
      return LocationCameraResult.failed;
    }
  }

  Future<void> _applyPendingCameraTarget() async {
    final controller = _controller;
    final target = _pendingCameraTarget;
    if (controller == null || target == null) return;
    _pendingCameraTarget = null;
    await controller.animateCamera(
      CameraUpdate.newCameraPosition(CameraPosition(target: target, zoom: 16)),
    );
  }

  /// 플레이그라운드 반경(미터)에 따라 지도 최소 줌 레벨을 갱신합니다.
  ///
  /// [playgroundRadiusInMeters] 게임 구역 반경 (단위: 미터).
  /// 반경이 클수록 낮은 최소 줌이 적용되어 더 넓은 범위를 볼 수 있습니다.
  void updateMinZoom(double playgroundRadiusInMeters) {
    if (!mounted) return;
    setState(() => _minZoom = _minZoomForRadius(playgroundRadiusInMeters));
  }

  /// 플레이그라운드 반경(미터)으로부터 최소 줌 레벨을 계산합니다.
  static double _minZoomForRadius(double radiusInMeters) =>
      switch (radiusInMeters) {
        <= 200 => 15.0,
        <= 500 => 14.0,
        <= 1000 => 13.0,
        _ => 12.0,
      };

  /// 카메라 이동 허용 범위를 갱신합니다 (플레이그라운드 주변 제한).
  void updateCameraBounds(LatLngBounds bounds) {
    if (!mounted) return;
    setState(() => _cameraTargetBounds = CameraTargetBounds(bounds));
  }

  void updateAreaCircles(Set<Circle> circles) {
    if (!mounted) return;
    setState(() => _areaCircles = circles);
    debugPrint('🗺️ GoogleMap: 영역 원 ${circles.length}개 업데이트');
  }

  /// 플레이그라운드 외부 오버레이 폴리곤 업데이트
  void updateAreaPolygons(Set<Polygon> polygons) {
    if (!mounted) return;
    setState(() => _areaPolygons = polygons);
  }

  /// 구역이 줄어드는 순간의 카메라 연출 (#668, 튜토리얼 `_shrink`와 같은 흐름).
  ///
  /// 58°로 기울여 구역이 다 보이게 넓힌 뒤 [onShrink]로 원을 바꾸고,
  /// 끝나면 연출 직전 카메라로 돌아온다. 그동안 제스처와 이동 범위 제한을 잠시 푼다.
  Future<void> playShrinkCamera({
    required LatLng center,
    required double fitRadiusMeters,
    required VoidCallback onShrink,
  }) async {
    final controller = _controller;
    // 이미 연출 중이면 원만 바꾼다 — 겹치면 두 번째가 풀린 이동 범위를 원래 값으로 기억한다
    if (controller == null || !mounted || _gesturesLocked) {
      onShrink();
      return;
    }
    final before = _lastCameraPosition;
    final bounds = _cameraTargetBounds;
    final width = MediaQuery.sizeOf(context).width;
    setState(() {
      _gesturesLocked = true;
      _cameraTargetBounds = CameraTargetBounds.unbounded;
    });
    var shrunk = false;
    try {
      final bearing = before?.bearing ?? 0;
      final zoom = _zoomToFit(center.latitude, fitRadiusMeters, width);
      CameraUpdate at(double b) => CameraUpdate.newCameraPosition(
        CameraPosition(target: center, zoom: zoom, tilt: 58, bearing: b),
      );
      await controller.animateCamera(at(bearing), duration: _shrinkTiltIn);
      // 다음 경계 점선을 잠깐 보여 준 뒤 줄인다
      await Future<void>.delayed(_shrinkHoldBefore);
      shrunk = true;
      onShrink();
      // 원이 줄어드는 걸 기울인 채로 보여 준다 (원은 game_page가 0.9초에 걸쳐 줄인다)
      await Future<void>.delayed(_shrinkHoldAfter);
      await controller.animateCamera(
        CameraUpdate.newCameraPosition(
          before ?? CameraPosition(target: center, zoom: zoom),
        ),
        duration: _shrinkTiltOut,
      );
    } catch (e) {
      debugPrint('❌ 구역 축소 카메라 연출 실패: $e');
    } finally {
      if (!shrunk) onShrink();
      if (mounted) {
        setState(() {
          _gesturesLocked = false;
          _cameraTargetBounds = bounds;
        });
      }
    }
  }

  // 구역 축소 연출 시간 (#668). 실기기에서 "너무 빠르다"는 피드백으로 늘렸다 — 체감은 여기서만 조정
  static const _shrinkTiltIn = Duration(milliseconds: 1200);
  static const _shrinkHoldBefore = Duration(milliseconds: 600);
  static const _shrinkHoldAfter = Duration(milliseconds: 1400);
  static const _shrinkTiltOut = Duration(milliseconds: 1200);

  /// 반경이 화면 폭 안에 여유 있게 들어오는 줌. 웹 메르카토르 축척 공식.
  static double _zoomToFit(double latitude, double radiusMeters, double width) {
    final metersPerPx = (radiusMeters * 2.4) / width;
    final zoom =
        log(156543.03392 * cos(latitude * pi / 180) / metersPerPx) / ln2;
    return zoom.clamp(3.0, 20.0);
  }

  /// 구역 축소의 다음 경계 점선 업데이트 (#668)
  void updateBoundaryPolylines(Set<Polyline> lines) {
    if (!mounted) return;
    setState(() => _boundaryPolylines = lines);
  }

  /// 도둑 공개 위치 마커 업데이트
  ///
  /// 새 위치를 받으면 페이드 깜빡임 [_blinkCycles]회 후 영구 표시.
  /// [isPolice] true → 빨간 발자국, false → 초록 발자국.
  /// [allyIds]를 주면(좀비 모드 — 양쪽이 섞여 공개된다) 그 id는 초록, 나머지는 빨강.
  void updateRobberMarkers(
    Map<int, LatLng> locations, {
    required bool isPolice,
    Set<int>? allyIds,
  }) {
    if (_redRobberMarker == null || !mounted) {
      _pendingRobbers = (
        locations: locations,
        isPolice: isPolice,
        allyIds: allyIds,
      );
      return;
    }

    // 첫 등장 여부 확인 (locations 갱신 전에 판단)
    final isFirstAppearance = _robberLocations.isEmpty;

    _blinkTimer?.cancel();
    _blinkTimer = null;
    _robberLocations = locations;
    _robberIsPolice = isPolice;
    _robberAllyIds = allyIds;

    // 새 랜덤 회전값을 pending으로 준비
    _pendingRotations = {
      for (final id in locations.keys) id: _random.nextDouble() * 360,
    };
    // 첫 등장: 즉시 적용 (기존에 보이는 마커 없으므로 교체 불필요)
    // 갱신: alpha=0 순간에 교체 (페이드 아웃 후 보이지 않을 때 회전)
    if (isFirstAppearance) _robberRotations = Map.from(_pendingRotations);

    debugPrint('🗺️ GoogleMap: 도둑 위치 마커 ${locations.length}개 업데이트');
    _startFadeAnimation(rotationApplied: isFirstAppearance);
  }

  /// 현상수배 보안관 마커를 통째로 갈아 끼운다. 2초마다 오므로 깜빡임 연출은 없다.
  void updateChaserMarkers(
    Map<int, ({LatLng position, bool isStale})> chasers,
  ) {
    if (!mounted || mapEquals(_chasers, chasers)) return;
    setState(() => _chasers = chasers);
  }

  Set<Marker> _buildChaserMarkers() {
    final icon = widget.isDarkMode ? _policeDarkMarker : _policeLightMarker;
    if (icon == null) return const {};
    return {
      for (final MapEntry(key: id, value: chaser) in _chasers.entries)
        Marker(
          markerId: MarkerId('chaser_$id'),
          position: chaser.position,
          icon: icon,
          alpha: chaser.isStale ? _staleChaserAlpha : 1,
          anchor: const Offset(0.5, 0.5),
          consumeTapEvents: false,
        ),
    };
  }

  /// 좀비 모드 시야 안개(#759). 안개는 [zone] 모양 안에만 깔리고 [center] 둘레 [radiusMeters]만 뚫린다.
  /// 셋 중 하나라도 null이면(위치 모름·구역 전체·구역 정보 없음) 지운다.
  /// [radiusMeters]는 화면 반경(서버 반경 × 구역 비율), [zone]은 지금 그려진(줄어드는 중인) 구역,
  /// [opacity]는 안개가 생기고 사라질 때의 진하기. 색은 화면 테마를 따른다.
  void updateVisionCircle({
    LatLng? center,
    double? radiusMeters,
    AreaShape? zone,
    double opacity = 1,
  }) {
    if (!mounted) return;
    setState(() {
      _vision = center == null || radiusMeters == null || zone == null
          ? null
          : (
              center: center,
              radius: radiusMeters,
              zone: zone,
              opacity: opacity,
            );
    });
    _requestFog();
  }

  /// 지금 시야로 안개 입력을 다시 계산하고, 붙어 있는 그림과 다르면 굽기를 시작한다.
  /// 구멍 좌표가 그림 px로 반올림돼 있어 GPS 잔떨림·같은 값 재전송에는 굽지 않는다.
  void _requestFog() {
    final v = _vision;
    _fogWanted = v == null
        ? null
        : fogSpec(
            zone: v.zone,
            me: v.center,
            radiusMeters: v.radius,
            isDark: widget.isDarkMode,
          );
    // 구역이 비정상이 되면 예전 구역 그림을 남기지 않는다
    if (_fogWanted == null) _fog = null;
    if (_fogWanted == null || _fogWanted == _fog?.spec || _fogJob != null) {
      return;
    }
    _fogJob = _bakeFogLoop().whenComplete(() => _fogJob = null);
  }

  /// 한 번에 하나만 굽는다. 굽는 사이 입력이 바뀌었으면 최신 입력으로 다시 굽는다
  Future<void> _bakeFogLoop() async {
    try {
      while (mounted) {
        final want = _fogWanted;
        if (want == null || want == _fog?.spec) return;
        final pattern = _fogPatterns[want.isDark] ??= await paintFogPattern(
          isDark: want.isDark,
        );
        final watch = Stopwatch()..start();
        final png = await bakeFog(want, pattern);
        debugPrint('🌫️ 안개 굽기 ${watch.elapsedMilliseconds}ms');
        if (!mounted) return;
        setState(() {
          _fog = (
            spec: want,
            image: BytesMapBitmap(png, bitmapScaling: MapBitmapScaling.none),
          );
        });
      }
    } catch (e) {
      // 그림이 없으면 안개 없이 계속된다 — 상대 마커 가리기는 그림과 무관하게 동작한다
      debugPrint('❌ 시야 안개 그림 생성 실패: $e');
    }
  }

  /// 구역 안 안개 그림 한 장. 시야가 없거나 아직 구운 그림이 없으면 없다
  Set<GroundOverlay> _buildVisionFog() {
    final vision = _vision;
    final fog = _fog;
    if (vision == null || fog == null) return const {};
    return {
      GroundOverlay.fromBounds(
        groundOverlayId: const GroundOverlayId('vision_fog'),
        image: fog.image,
        bounds: fog.spec.bounds,
        transparency: 1 - vision.opacity.clamp(0.0, 1.0),
        zIndex: 1,
      ),
    };
  }

  /// 지도 좌표의 화면 위치 (논리 픽셀)
  Future<Offset?> latLngToScreenOffset(LatLng latLng) async =>
      _controller?.toScreenOffset(latLng);

  /// 핑 마커 갱신 (도둑 마커와 독립 — build에서 병합)
  Future<void> updatePingMarkers(
    List<Ping> pings, {
    required bool isDark,
  }) async {
    final markers = <Marker>{};
    for (final p in pings) {
      final icon = await PingMarkerFactory.create(type: p.type, isDark: isDark);
      markers.add(
        Marker(
          markerId: MarkerId('ping_${p.id}'),
          position: LatLng(p.latitude, p.longitude),
          icon: icon,
          anchor: PingMarkerFactory.anchor,
          consumeTapEvents: false,
          zIndexInt: 1,
        ),
      );
    }
    if (!mounted) return;
    setState(() => _pingMarkers = markers);
  }

  /// 좌표 격자 표시 — null이면 숨긴다 (#636)
  Future<void> updateGrid(ZoneGrid? grid) async {
    if (!mounted) return;
    final generation = ++_gridGeneration;
    setState(() {
      _grid = grid;
      _gridLabelMarkers = {};
      if (grid != null) _gridLabelsVisible = grid.labelsVisibleAt(_zoom);
    });
    if (grid == null) return;

    final isDark = widget.isDarkMode;
    // 라벨 수백 개를 하나씩 기다리면 첫 표시가 늦어지므로 한꺼번에 만든다 (두 번째부터는 캐시)
    final markers = await Future.wait(
      grid.cells.map(
        (cell) async => Marker(
          markerId: MarkerId('grid_${cell.label}'),
          position: LatLng(cell.center.latitude, cell.center.longitude),
          icon: await GridLabelMarkerFactory.create(cell.label, isDark: isDark),
          anchor: GridLabelMarkerFactory.anchor,
          consumeTapEvents: false,
          zIndexInt: -1,
        ),
      ),
    );
    // 만드는 사이 끄거나 다시 켰으면 버린다
    if (!mounted || generation != _gridGeneration) return;
    setState(() => _gridLabelMarkers = markers.toSet());
  }

  void _onCameraMove(CameraPosition position) {
    _lastCameraPosition = position;
    _zoom = position.zoom;
    final visible = _grid?.labelsVisibleAt(position.zoom);
    if (visible != null && visible != _gridLabelsVisible) {
      setState(() => _gridLabelsVisible = visible);
    }
  }

  /// 1사이클(1400ms): 페이드 아웃 → 완전 비표시 → 페이드 인 → 완전 표시
  /// [_blinkCycles]회 반복 후 영구 표시
  ///
  /// [rotationApplied] 첫 등장 시 true — 이미 _robberRotations에 새 값이 적용돼 있음.
  ///                   갱신 시 false — alpha=0 첫 도달 시 _pendingRotations로 교체.
  void _startFadeAnimation({required bool rotationApplied}) {
    const cycle = [
      0.6, 0.2, 0.0, // 페이드 아웃  (3 × 140ms = 420ms)
      0.0, 0.0, // 완전 비표시  (2 × 140ms = 280ms)
      0.4, 0.8, 1.0, // 페이드 인    (3 × 140ms = 420ms)
      1.0, 1.0, // 완전 표시    (2 × 140ms = 280ms)
    ]; // 1사이클 = 10 × 140ms = 1400ms

    final sequence = <double>[for (var i = 0; i < _blinkCycles; i++) ...cycle];

    int step = 0;
    _setRobberAlpha(1.0);

    _blinkTimer = Timer.periodic(_fadeStepInterval, (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (step >= sequence.length) {
        timer.cancel();
        _blinkTimer = null;
        _setRobberAlpha(1.0);
        return;
      }
      final alpha = sequence[step++];
      // 마커가 완전히 사라진 첫 순간에 새 회전값 교체 → 페이드 인 시 이미 회전된 상태
      if (!rotationApplied && alpha == 0.0) {
        _robberRotations = Map.from(_pendingRotations);
        rotationApplied = true;
      }
      _setRobberAlpha(alpha);
    });
  }

  /// [alpha]를 적용한 도둑 마커 세트를 빌드하여 setState로 반영
  void _setRobberAlpha(double alpha) {
    final red = _redRobberMarker;
    final green = _greenRobberMarker;
    if (red == null || green == null || !mounted) return;
    final allies = _robberAllyIds;
    // 좀비 모드: 내 편이면 내 팀, 아니면 상대 팀 — 좀비(경찰 쪽)인 나에게 내 편은 좀비다
    bool isZombie(int id) => allies!.contains(id) == _robberIsPolice;
    BitmapDescriptor iconFor(int id) => allies == null
        ? (_robberIsPolice ? red : green)
        : ((isZombie(id) ? _zombieMarker : _survivorMarker) ??
              (allies.contains(id) ? green : red));
    setState(() {
      _robberMarkers = _robberLocations.entries
          .map(
            (e) => Marker(
              markerId: MarkerId('robber_${e.key}'),
              position: e.value,
              icon: iconFor(e.key),
              alpha: alpha,
              // 발자국만 돌린다 — 얼굴 마커가 돌면 누운 것처럼 보인다
              rotation: allies == null ? _robberRotations[e.key] ?? 0 : 0,
              anchor: const Offset(0.5, 0.5),
              flat: true,
              consumeTapEvents: false,
              zIndexInt: 0,
            ),
          )
          .toSet();
    });
  }

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final initialTarget = _initialTarget;
    if (initialTarget == null) {
      return const Center(child: CircularProgressIndicator());
    }
    try {
      return AppMap(
        initialCameraPosition: CameraPosition(
          target: initialTarget,
          zoom: _initialZoom,
        ),
        style: widget.isDarkMode ? MapStyles.dark : MapStyles.light,
        onMapCreated: (controller) async {
          debugPrint('🗺️ GoogleMap onMapCreated 콜백 시작');
          try {
            if (!mounted) return;
            _controller = controller;
            await _applyPendingCameraTarget();
            debugPrint('✅ google map ready');
          } catch (e, stack) {
            debugPrint('❌ GoogleMap onMapCreated 에러: $e');
            debugPrint('Stack: $stack');
          }
        },

        onCameraMoveStarted: widget.onCameraMoveStarted,
        onCameraMove: _onCameraMove,
        onLongPress: widget.onLongPress,

        // OS 내장 위치 마커 사용 — 커스텀 마커 대비 반응성 우수
        myLocationEnabled: true,

        minMaxZoomPreference: MinMaxZoomPreference(_minZoom, 20),
        cameraTargetBounds: _cameraTargetBounds,
        logoTop: widget.logoTop,
        scrollGesturesEnabled: !_gesturesLocked,
        zoomGesturesEnabled: !_gesturesLocked,
        rotateGesturesEnabled: !_gesturesLocked,
        tiltGesturesEnabled: !_gesturesLocked,
        circles: {
          for (final circle in _areaCircles)
            if (widget.isArrested && circle.circleId.value == 'jail')
              circle.copyWith(
                strokeColorParam: Color.lerp(
                  AppColors.yellow,
                  AppColors.yellow900,
                  _jailPulse,
                ),
                strokeWidthParam: 3 + (_jailPulse * 3).round(),
                fillColorParam: AppColors.yellowAlpha20,
                zIndexParam: 3,
              )
            else
              circle,
        },
        polygons: {
          for (final polygon in _areaPolygons)
            if (widget.isArrested && polygon.polygonId.value == 'jail_border')
              polygon.copyWith(
                strokeColorParam: Color.lerp(
                  AppColors.yellow,
                  AppColors.yellow900,
                  _jailPulse,
                ),
                strokeWidthParam: 3 + (_jailPulse * 3).round(),
                fillColorParam: AppColors.yellowAlpha20,
                zIndexParam: 3,
              )
            else
              polygon,
        },
        groundOverlays: _buildVisionFog(),
        polylines: {
          if (_grid case final grid?)
            for (final (i, line) in grid.lines.indexed)
              Polyline(
                polylineId: PolylineId('grid_$i'),
                points: [for (final p in line) LatLng(p.latitude, p.longitude)],
                // 위성 사진 위에서는 회색 선이 묻힌다
                color: widget.isSatellite
                    ? AppColors.white
                    : widget.isDarkMode
                    ? AppColors.black600
                    : AppColors.black400,
                width: 1,
              ),
          // 다음 경계 점선도 위성 위에서는 흰색이어야 보인다
          for (final line in _boundaryPolylines)
            widget.isSatellite
                ? line.copyWith(colorParam: AppColors.white)
                : line,
        },
        markers: {
          ..._robberMarkers,
          ..._buildChaserMarkers(),
          ..._pingMarkers,
          if (_gridLabelsVisible) ..._gridLabelMarkers,
        },
      );
    } catch (e, stack) {
      debugPrint('❌ GoogleMap 생성 실패: $e');
      debugPrint('Stack: $stack');
      return MapErrorWidget(mapName: 'Google Map', error: e);
    }
  }
}
