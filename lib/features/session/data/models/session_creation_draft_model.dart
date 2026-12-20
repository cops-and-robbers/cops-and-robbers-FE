import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../core/converters/latlng_converter.dart';
import '../../../game/data/models/game_area_model.dart';

part 'session_creation_draft_model.freezed.dart';
part 'session_creation_draft_model.g.dart';

/// 세션 생성 임시 저장 데이터 모델
///
/// 사용자가 세션 생성 과정에서 입력한 데이터를 로컬 저장소에 임시 저장하여,
/// 앱을 나갔다가 다시 돌아와도 이어서 진행할 수 있도록 합니다.
///
/// **생명주기**:
/// - 저장: 각 단계 완료 시 (구역 설정, 게임 설정)
/// - 조회: 각 페이지 진입 시
/// - 삭제: 세션 생성 API 성공 시 또는 명시적 취소 시
///
/// **사용 예시**:
/// ```dart
/// // 구역 설정 후 저장
/// final draft = SessionCreationDraftModel(
///   playgroundCenter: LatLng(37.5665, 126.978),
///   playgroundRadiusInMeters: 1000,
///   jailCenter: LatLng(37.5665, 126.978),
///   jailRadiusInMeters: 100,
/// );
/// await SessionDraftStorageService().saveDraft(draft);
/// ```
@freezed
abstract class SessionCreationDraftModel with _$SessionCreationDraftModel {
  const factory SessionCreationDraftModel({
    /// 게임 모드 서버 값(COPS_AND_ROBBERS / TAG). 모드 도입 전 초안에는 없어
    /// null이며, 복원할 때 경찰과 도둑으로 본다.
    String? gameMode,

    // ============================================
    // 구역 정보 (1단계: 구역 설정)
    // ============================================

    /// 플레이그라운드 중심 좌표
    @LatLngConverter() LatLng? playgroundCenter,

    /// 플레이그라운드 반경 (미터)
    double? playgroundRadiusInMeters,

    /// 감옥 중심 좌표
    @LatLngConverter() LatLng? jailCenter,

    /// 감옥 반경 (미터)
    double? jailRadiusInMeters,

    /// 구역 타입 (거리로 설정 = circle / 핀으로 설정 = polygon)
    @Default(GameAreaType.circle) GameAreaType areaType,

    /// 플레이그라운드 핀 목록 (찍은 순서 그대로 — 정렬은 표시·전송 시점에)
    @LatLngListConverter() List<LatLng>? playgroundPinPoints,

    /// 감옥 핀 목록 (찍은 순서 그대로)
    @LatLngListConverter() List<LatLng>? jailPinPoints,

    // ============================================
    // 게임 설정 (2단계: 인원 설정, 3단계: 기본정보 설정)
    // ============================================

    /// 라운드 시간 (분)
    int? roundDurationMinutes,

    /// 위치 공유 간격 (분)
    int? locationShareMinutes,

    /// 경찰 대기 시간 (분)
    int? policeWaitMinutes,

    /// 구역 축소 켬 여부 (#668). 구버전 초안에는 없으므로 꺼짐으로 시작한다.
    @Default(false) bool shrinkEnabled,

    /// 무전 켬 여부 (#723). 구버전 초안에는 없으므로 꺼짐으로 시작한다.
    @Default(false) bool radioEnabled,

    /// 최대 참가자 수
    int? maxParticipants,

    /// 시작 좀비 수 (좀비 모드). 구버전 초안에는 없어 null이다.
    int? startChaserCount,
  }) = _SessionCreationDraftModel;

  factory SessionCreationDraftModel.fromJson(Map<String, dynamic> json) =>
      _$SessionCreationDraftModelFromJson(json);
}
