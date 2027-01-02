import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/constants/game_mode.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../game/data/models/game_area_model.dart';
import '../../../game/domain/entities/area_shape.dart';
import '../../domain/entities/wanted_settings.dart';
import 'game_settings_response.dart';

part 'game_create_request_model.freezed.dart';
part 'game_create_request_model.g.dart';

/// 게임 방 생성 API 요청 DTO
///
/// `POST /api/games` 요청 본문
///
/// API 스펙에 맞춰 중첩 구조로 구성됩니다:
/// - `area`: 영역 설정 (areaType + circle/polygon)
/// - `settings`: 게임 규칙 설정
///
/// **요청 예시 (원형)**:
/// ```json
/// {
///   "gameMode": "COPS_AND_ROBBERS",
///   "area": {
///     "areaType": "CIRCLE",
///     "circle": {
///       "playgroundCenter": { "latitude": 37.5665, "longitude": 126.978 },
///       "playgroundRadiusInMeters": 1000,
///       "jailCenter": { "latitude": 37.5665, "longitude": 126.978 },
///       "jailRadiusInMeters": 100
///     }
///   },
///   "settings": {
///     "roundDurationMinutes": 30,
///     "locationRevealIntervalMinutes": 5,
///     "policeWaitMinutes": 3,
///     "maxParticipants": 10
///   }
/// }
/// ```
@freezed
abstract class GameCreateRequestModel with _$GameCreateRequestModel {
  const factory GameCreateRequestModel({
    /// 게임 모드 (최상위 키, 서버 값 COPS_AND_ROBBERS / TAG)
    @JsonKey(fromJson: GameMode.fromJson, toJson: gameModeToJson)
    required GameMode gameMode,

    /// 영역 설정 (areaType + circle/polygon)
    required GameAreaRequestModel area,

    /// 게임 규칙 설정
    required GameSettingsRequestModel settings,

    /// 이 앱이 현상수배를 지원한다는 표시 — 서버가 구버전 앱을 거르는 데 쓴다
    @Default(true) bool supportsWanted,
  }) = _GameCreateRequestModel;

  factory GameCreateRequestModel.fromJson(Map<String, dynamic> json) =>
      _$GameCreateRequestModelFromJson(json);
}

/// 요청 직렬화용 — [GameMode.toJson]을 json_serializable에 연결한다.
String gameModeToJson(GameMode mode) => mode.toJson();

/// 영역 설정 요청 DTO (v2.13.0 areaType 중첩 구조)
///
/// areaType에 해당하는 객체 하나만 채워 전송한다. null 필드는 직렬화에서 제외.
@freezed
abstract class GameAreaRequestModel with _$GameAreaRequestModel {
  const factory GameAreaRequestModel({
    required GameAreaType areaType,
    @JsonKey(includeIfNull: false) CircleAreaRequestModel? circle,
    @JsonKey(includeIfNull: false) PolygonAreaRequestModel? polygon,
  }) = _GameAreaRequestModel;

  factory GameAreaRequestModel.fromJson(Map<String, dynamic> json) =>
      _$GameAreaRequestModelFromJson(json);
}

/// 원형 구역 요청 DTO
@freezed
abstract class CircleAreaRequestModel with _$CircleAreaRequestModel {
  const factory CircleAreaRequestModel({
    /// 플레이그라운드 중심 좌표
    required CoordinatesRequestModel playgroundCenter,

    /// 플레이그라운드 반경 (미터, 최소 10m, 정수)
    required int playgroundRadiusInMeters,

    /// 감옥 중심 좌표
    // 술래잡기는 감옥 키를 아예 보내지 않는다 (BE #232: 보내면 거절)
    @JsonKey(includeIfNull: false) CoordinatesRequestModel? jailCenter,

    /// 감옥 반경 (미터, 최소 5m, 정수)
    @JsonKey(includeIfNull: false) int? jailRadiusInMeters,
  }) = _CircleAreaRequestModel;

  factory CircleAreaRequestModel.fromJson(Map<String, dynamic> json) =>
      _$CircleAreaRequestModelFromJson(json);
}

/// 다각형 구역 요청 DTO (꼭짓점은 경계 순서로 정렬된 상태로 전송)
@freezed
abstract class PolygonAreaRequestModel with _$PolygonAreaRequestModel {
  const factory PolygonAreaRequestModel({
    /// 플레이그라운드 꼭짓점 좌표 목록
    required List<CoordinatesRequestModel> playgroundPolygon,

    /// 감옥 꼭짓점 좌표 목록
    @JsonKey(includeIfNull: false) List<CoordinatesRequestModel>? jailPolygon,
  }) = _PolygonAreaRequestModel;

  factory PolygonAreaRequestModel.fromJson(Map<String, dynamic> json) =>
      _$PolygonAreaRequestModelFromJson(json);
}

/// 좌표 요청 DTO
///
/// 위도(latitude)와 경도(longitude)를 포함합니다.
@freezed
abstract class CoordinatesRequestModel with _$CoordinatesRequestModel {
  const factory CoordinatesRequestModel({
    /// 위도
    required double latitude,

    /// 경도
    required double longitude,
  }) = _CoordinatesRequestModel;

  factory CoordinatesRequestModel.fromJson(Map<String, dynamic> json) =>
      _$CoordinatesRequestModelFromJson(json);
}

/// 게임 규칙 설정 요청 DTO
///
/// 라운드 시간, 위치 공개 주기, 경찰 대기 시간, 최대 참여 인원을 포함합니다.
@freezed
abstract class GameSettingsRequestModel with _$GameSettingsRequestModel {
  const factory GameSettingsRequestModel({
    /// 라운드 시간 (10~180분)
    required int roundDurationMinutes,

    /// 위치 공개 주기 (최소 1분)
    required int locationRevealIntervalMinutes,

    /// 경찰 대기 시간 (최소 0분). 서버 키는 `chaserWaitMinutes` (BE #254)
    @JsonKey(name: 'chaserWaitMinutes') required int policeWaitMinutes,

    /// 최대 참여 인원 (2~50명)
    required int maxParticipants,

    /// 구역 축소 최종 반경(m). null이면 꺼짐 (#668)
    ///
    /// `PUT /settings`는 값을 통째로 덮어쓰므로 null이어도 키를 빼지 않는다.
    int? shrinkFinalRadiusInMeters,

    /// 무전 켬 여부 (#723). `PUT /settings`가 통째로 덮어써 항상 싣는다 —
    /// 빠지면 서버가 꺼짐으로 되돌린다.
    @Default(false) bool radioEnabled,

    /// 시작 좀비 수. 좀비 모드 방만 싣는다 — null이면 키를 보내지 않는다
    @JsonKey(includeIfNull: false) int? startChaserCount,

    /// 현상수배 설정. 현상수배 방만 싣는다 — null이면 키를 보내지 않는다
    @JsonKey(includeIfNull: false) WantedSettings? wanted,
  }) = _GameSettingsRequestModel;

  factory GameSettingsRequestModel.fromJson(Map<String, dynamic> json) =>
      _$GameSettingsRequestModelFromJson(json);
}

/// 도메인 게임 구역을 API 요청 DTO로 변환한다.
extension GameAreaEntityRequestMapper on GameAreaEntity {
  GameAreaRequestModel toRequestModel() {
    final playgroundShape = playground;
    final jailShape = jail;

    if (playgroundShape is CircleShape &&
        (jailShape == null || jailShape is CircleShape)) {
      return GameAreaRequestModel(
        areaType: GameAreaType.circle,
        circle: CircleAreaRequestModel(
          playgroundCenter: _toCoordinates(playgroundShape.center),
          // round() — 감옥 슬라이더는 스텝이 9.83m라 반경이 소수로 나온다.
          // toInt()(내림)를 쓰면 UI 표시값(formatRadiusValue의 round)과 전송값이 어긋난다.
          playgroundRadiusInMeters: playgroundShape.radiusInMeters.round(),
          jailCenter: jailShape is CircleShape
              ? _toCoordinates(jailShape.center)
              : null,
          jailRadiusInMeters: jailShape is CircleShape
              ? jailShape.radiusInMeters.round()
              : null,
        ),
      );
    }

    if (playgroundShape is PolygonShape &&
        (jailShape == null || jailShape is PolygonShape)) {
      return GameAreaRequestModel(
        areaType: GameAreaType.polygon,
        polygon: PolygonAreaRequestModel(
          playgroundPolygon: [
            for (final point in playgroundShape.points) _toCoordinates(point),
          ],
          jailPolygon: jailShape is PolygonShape
              ? [for (final point in jailShape.points) _toCoordinates(point)]
              : null,
        ),
      );
    }

    throw const ValidationException(
      message: '플레이그라운드와 감옥의 구역 타입이 일치하지 않습니다.',
      messageKey: 'errorCodeInvalidInputValue',
    );
  }
}

CoordinatesRequestModel _toCoordinates(GeoPoint point) =>
    CoordinatesRequestModel(
      latitude: point.latitude,
      longitude: point.longitude,
    );

/// 지금 설정을 그대로 두고 축소값만 바꿔 `PUT /settings`로 보낼 때 (#668).
///
/// `PUT /settings`는 통째로 덮어쓰므로 다른 값은 조회한 그대로 실어야 한다.
extension GameSettingsResponseRequest on GameSettingsResponse {
  GameSettingsRequestModel toRequest({
    required int? shrinkFinalRadiusInMeters,

    /// null이면 지금 방의 무전 값을 그대로 싣는다 (#723)
    bool? radioEnabled,
  }) => GameSettingsRequestModel(
    roundDurationMinutes: roundDurationMinutes,
    locationRevealIntervalMinutes: locationRevealIntervalMinutes,
    policeWaitMinutes: policeWaitMinutes,
    maxParticipants: maxParticipants,
    shrinkFinalRadiusInMeters: shrinkFinalRadiusInMeters,
    radioEnabled: radioEnabled ?? this.radioEnabled,
    startChaserCount: gameMode.usesStartChaserCount ? startChaserCount : null,
    wanted: wanted,
  );

  /// 대기방 설정 수정 — 네 항목만 바꾸고 켜 둔 구역 축소·무전은 그대로 싣는다.
  GameSettingsRequestModel toEditRequest({
    required int maxParticipants,
    required int roundDurationMinutes,
    required int locationRevealIntervalMinutes,
    required int policeWaitMinutes,
    int? startChaserCount,
    WantedSettings? wanted,
  }) => GameSettingsRequestModel(
    roundDurationMinutes: roundDurationMinutes,
    locationRevealIntervalMinutes: locationRevealIntervalMinutes,
    policeWaitMinutes: policeWaitMinutes,
    maxParticipants: maxParticipants,
    shrinkFinalRadiusInMeters: shrinkFinalRadiusInMeters,
    radioEnabled: radioEnabled,
    startChaserCount: gameMode.usesStartChaserCount
        ? startChaserCount ?? this.startChaserCount
        : null,
    wanted: wanted ?? this.wanted,
  );
}
