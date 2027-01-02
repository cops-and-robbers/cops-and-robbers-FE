// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get nativeAdLabel => '광고';

  @override
  String get appTitle => '경찰과도둑';

  @override
  String get dialogUpdateOptionalTitle => '새 버전 안내';

  @override
  String get dialogUpdateOptionalMessage => '더 좋아진 새 버전이 있어요\n업데이트할까요?';

  @override
  String get dialogUpdateOptionalConfirm => '업데이트';

  @override
  String get dialogUpdateOptionalCancel => '나중에';

  @override
  String get dialogUpdateMandatoryTitle => '업데이트 안내';

  @override
  String get dialogUpdateMandatoryMessage => '새로운 버전이 나왔어요\n업데이트할까요?';

  @override
  String get dialogUpdateMandatoryConfirm => '업데이트';

  @override
  String get dialogUpdateMandatoryCancel => '나중에';

  @override
  String get errorNetworkTimeout => '서버 연결이 너무 오래 걸려요';

  @override
  String get errorNetworkOffline => '네트워크 연결을 확인하세요';

  @override
  String get errorServerInternal => '서버에 문제가 생겼어요';

  @override
  String get errorBadRequest => '잘못된 요청이에요';

  @override
  String get errorUnauthorized => '인증에 실패했어요';

  @override
  String get errorForbidden => '접근 권한이 없어요';

  @override
  String get errorNotFound => '요청한 정보를 찾을 수 없어요';

  @override
  String get errorConflict => '요청을 처리할 수 없어요. 잠시 후 다시 시도해주세요';

  @override
  String get buttonConfirm => '확인';

  @override
  String get buttonCancel => '닫기';

  @override
  String get dialogReconnectMessage => '연결이 끊어졌어요. 재연결이 필요해요';

  @override
  String get dialogReconnectButtonConnecting => '연결 중...';

  @override
  String get dialogReconnectButtonRetry => '재연결';

  @override
  String get pageForceUpdateTitle => '업데이트 필요';

  @override
  String get pageForceUpdateMessage => '새로운 버전이 출시되었어요\n업데이트 후 이용해 주세요!';

  @override
  String get pageForceUpdateButton => '업데이트';

  @override
  String get pageMaintenanceTitle => '서버 점검 중';

  @override
  String get pageMaintenanceMessage => '더 나은 서비스를 위해 점검 중이에요\n잠시 후 다시 접속해 주세요!';

  @override
  String get pageMaintenanceWritingTitle => '점검이 시작됐어요';

  @override
  String get pageMaintenanceWritingMessage => '점검이 끝나면 다시 시도해 주세요';

  @override
  String get pageServerErrorTitle => '서버에 문제가 생겼어요';

  @override
  String get pageServerErrorMessage => '서버 연결이 원활하지 않아요\n잠시 후 다시 시도해 주세요!';

  @override
  String get buttonGoogleSignIn => 'Google로 계속하기';

  @override
  String get buttonAppleSignIn => 'Apple로 계속하기';

  @override
  String get zoneRadiusLabel => '반경';

  @override
  String zoneRadiusValue(String value) {
    return '반경 $value';
  }

  @override
  String zoneAreaValue(String value) {
    return '면적 $value';
  }

  @override
  String get areaTypeSetByDistance => '거리로 설정';

  @override
  String get areaTypeSetByPin => '핀으로 설정';

  @override
  String get setupPlaygroundPinDescription => '게임이 진행될 전체 구역을 선택해요';

  @override
  String get setupPrisonPinDescription => '도둑을 잡아둘 감옥 구역을 선택해요';

  @override
  String get zoneAreaLabel => '면적';

  @override
  String get zoneClearAllPins => '전체 해제';

  @override
  String get zoneDrawHint => '지도를 꾹 누른 채 그려 주세요';

  @override
  String get zoneDrawCrossedMessage => '선이 겹치지 않게 다시 그려 주세요';

  @override
  String get zoneVertexCrossedMessage => '선이 겹치지 않는 위치로 옮겨 주세요';

  @override
  String get errorAuthLoginCancelled => '로그인이 취소됐어요';

  @override
  String get settingsLanguageLabel => '언어';

  @override
  String get settingsLanguagePageTitle => '언어 선택';

  @override
  String get settingsLanguageOptionSystem => '시스템';

  @override
  String get settingsLanguageOptionKorean => '한국어';

  @override
  String get settingsLanguageOptionEnglish => 'English';

  @override
  String get settingsLanguageOptionJapanese => '日本語';

  @override
  String get settingsLanguageOptionSpanish => 'Español';

  @override
  String get asset_loading_sub_joinRoom => '지금 앱을 끄면 합류가 취소돼요. 잠시만 기다려주세요';

  @override
  String get asset_loading_sub_createRoom => '작전 본부를 세우는 중이에요. 잠시만 기다려주세요';

  @override
  String get asset_loading_sub_changeTeam => '새 신분증을 발급하는 중이에요. 잠시만 기다려주세요';

  @override
  String get asset_loading_sub_startGame => '곧 작전이 시작돼요. 앱을 끄지 말아주세요';

  @override
  String get asset_loading_sub_updateArea => '작전 구역을 저장하는 중이에요. 잠시만 기다려주세요';

  @override
  String get asset_loading_sub_saveSettings => '설정을 저장하는 중이에요. 잠시만 기다려주세요';

  @override
  String get asset_loading_sub_loadProfile => '요원 정보를 불러오는 중이에요. 잠시만 기다려주세요';

  @override
  String get asset_loading_sub_logout => '안전하게 철수하는 중이에요. 잠시만 기다려주세요';

  @override
  String get asset_loading_sub_deleteAccount => '기록을 지우는 중이에요. 앱을 끄지 말아주세요';

  @override
  String get asset_loading_sub_bugReport => '제보를 접수하는 중이에요. 잠시만 기다려주세요';

  @override
  String get asset_loading_joinRoom => '잠입 준비 중...';

  @override
  String get asset_loading_joinRoomJoinOperation => '작전에 합류하는 중...';

  @override
  String get asset_loading_joinRoomEnterSecretPassage => '비밀 통로로 진입 중...';

  @override
  String get asset_loading_joinRoomCheckDisguise => '변장 확인 중...';

  @override
  String get asset_loading_joinRoomCheckDeployment => '작전 투입 인원 확인 중...';

  @override
  String get asset_loading_createRoom => '작전 본부 설치 중...';

  @override
  String get asset_loading_createRoomPrepareHideout => '비밀 아지트 준비 중...';

  @override
  String get asset_loading_createRoomSecureArea => '작전 구역 확보 중...';

  @override
  String get asset_loading_createRoomUnfoldMap => '비밀 지도 펼치는 중...';

  @override
  String get asset_loading_createRoomTuneRadio => '무전기 주파수 맞추는 중...';

  @override
  String get asset_loading_changeTeam => '변장 중...';

  @override
  String get asset_loading_changeTeamChangeCoverIdentity => '위장 신분 변경 중...';

  @override
  String get asset_loading_changeTeamLaunderIdentity => '신분 세탁 중...';

  @override
  String get asset_loading_changeTeamSwitchToDoubleSpy => '이중 스파이 전환 중...';

  @override
  String get asset_loading_changeTeamIssueNewId => '새 신분증 발급 중...';

  @override
  String get asset_loading_startGame => '작전 개시 준비 중...';

  @override
  String get asset_loading_startGamePrepareMoveOut => '출동 준비 중...';

  @override
  String get asset_loading_startGameCountdownStart => '카운트다운 시작...';

  @override
  String get asset_loading_startGameTurnOnRadio => '무전기 켜는 중...';

  @override
  String get asset_loading_startGameDeployAgents => '현장 요원 배치 중...';

  @override
  String get asset_loading_updateArea => '작전 구역 설정 중...';

  @override
  String get asset_loading_updateAreaDesignateZone => '관할 구역 지정 중...';

  @override
  String get asset_loading_updateAreaPlotOnMap => '지도 위에 점 찍는 중...';

  @override
  String get asset_loading_updateAreaAnalyzeSatellite => '위성 사진 분석 중...';

  @override
  String get asset_loading_updateAreaCalculateRange => '작전 범위 계산 중...';

  @override
  String get asset_loading_saveSettings => '작전 지침 수정 중...';

  @override
  String get asset_loading_saveSettingsUpdateRules => '규칙 업데이트 중...';

  @override
  String get asset_loading_saveSettingsApplyNewRules => '새로운 룰 적용 중...';

  @override
  String get asset_loading_saveSettingsChangePasscode => '암호 변경 중...';

  @override
  String get asset_loading_saveSettingsApplyOperationCode => '새 작전 코드 적용 중...';

  @override
  String get asset_loading_loadProfile => '신원 조회 중...';

  @override
  String get asset_loading_loadProfileCheckWantedPoster => '수배서 확인 중...';

  @override
  String get asset_loading_loadProfileInspectId => '신분증 검사 중...';

  @override
  String get asset_loading_loadProfileMatchFingerprints => '지문 대조 중...';

  @override
  String get asset_loading_loadProfileAnalyzeSuspect => '용의자 프로필 분석 중...';

  @override
  String get asset_loading_logout => '철수 중...';

  @override
  String get asset_loading_logoutGoIntoHiding => '잠적 중...';

  @override
  String get asset_loading_logoutEraseTraces => '흔적 지우는 중...';

  @override
  String get asset_loading_logoutDestroyEvidence => '증거 인멸 중...';

  @override
  String get asset_loading_logoutEscapeViaPassage => '비밀 통로로 탈출 중...';

  @override
  String get asset_loading_deleteAccount => '탈퇴 처리 중...';

  @override
  String get asset_loading_deleteAccountObliterateRecords => '기록 말소 중...';

  @override
  String get asset_loading_deleteAccountDeleteIdentity => '신원 삭제 중...';

  @override
  String get asset_loading_reconnect => '다시 현장으로 복귀 중...';

  @override
  String get asset_loading_reconnectRejoinOperation => '작전에 재합류하는 중...';

  @override
  String get asset_loading_reconnectPrepareReturn => '현장 복귀 준비 중...';

  @override
  String get asset_loading_reconnectRestoreRadio => '무전 채널 복구 중...';

  @override
  String get asset_loading_reconnectRescanFrequency => '비밀 주파수 재탐색 중...';

  @override
  String get asset_loading_bugReport => '신고서 작성 중...';

  @override
  String get asset_loading_bugReportSubmitReport => '본부에 보고서 제출 중...';

  @override
  String get asset_loading_bugReportAttachPhotos => '현장 사진 첨부 중...';

  @override
  String get asset_loading_bugReportAssignCaseNumber => '사건 번호 부여 중...';

  @override
  String get asset_loading_bugReportHandToInvestigation => '수사반에 인계 중...';

  @override
  String get asset_loading_easterEggCharacterRumor =>
      '홈 화면 캐릭터를 자꾸 누르면 뭔가 변한다는 소문이...';

  @override
  String get asset_loading_easterEggCharacterTap =>
      '캐릭터를 여러 번 두드리면 새로운 모습이 나타난다던데...?';

  @override
  String get asset_loading_easterEggCharacterSecret =>
      '홈 화면 캐릭터에 숨겨진 비밀이 있다고 한다...';

  @override
  String get asset_loading_easterEggSettingsTap =>
      '설정 어딘가를 계속 누르면 비밀이 열린다던데...';

  @override
  String get asset_loading_easterEggVersionTap => '앱 버전을 자꾸 누르면 뭔가 나올지도...?';

  @override
  String get asset_loading_easterEggVersionSecret =>
      '누군가 버전 번호에 비밀을 숨겨뒀다는 소문이...';

  @override
  String get asset_locationpermission_serviceDisabledTitle => '위치 서비스가 꺼져 있어요';

  @override
  String get asset_locationpermission_serviceDisabledHome =>
      '게임 중 도둑 위치를 경찰 팀에게 공유하고,\n구역 이탈을 감지하기 위해 위치 정보를 사용해요\n기기 설정에서 위치 서비스를 켜주세요';

  @override
  String get asset_locationpermission_serviceDisabledGame =>
      '게임에 복귀하려면 위치 서비스를 켜주세요\n설정에서 허용 후 앱을 재시작해주세요';

  @override
  String get asset_locationpermission_serviceDisabledWaitingRoom =>
      '게임 참가를 위해 위치 서비스를 켜주세요\n설정에서 허용 후 앱을 재시작해주세요';

  @override
  String get asset_locationpermission_permissionDeniedTitle => '위치 권한이 필요해요';

  @override
  String get asset_locationpermission_permissionDeniedHome =>
      '게임 중 도둑 위치를 경찰 팀에게 공유하고,\n구역 이탈을 감지하기 위해 위치 정보를 사용해요\n위치는 게임 참가자에게만 공유되며,\n게임 종료 시 즉시 중단돼요';

  @override
  String get asset_locationpermission_permissionDeniedGame =>
      '게임에 복귀하려면 위치 권한을 허용해주세요\n설정에서 허용 후 앱을 재시작해주세요';

  @override
  String get asset_locationpermission_permissionDeniedWaitingRoom =>
      '게임 참가를 위해 위치 권한을 허용해주세요\n설정에서 허용 후 앱을 재시작해주세요';

  @override
  String get errorGameRoomCreateUnexpected => '게임 방 생성 중 예기치 않은 오류가 생겼어요';

  @override
  String get errorGameModeUpdateUnexpected => '게임 모드를 바꾸는 중 예기치 않은 오류가 생겼어요';

  @override
  String get errorActiveGameFetchUnexpected => '참여 중인 게임 조회 중 예기치 않은 오류가 생겼어요';

  @override
  String gameSettingMaxPlayers(String count) {
    return '$count명';
  }

  @override
  String gameSettingRoundMinutes(int minutes) {
    return '$minutes분';
  }

  @override
  String gameSettingLocationShareMinutes(int minutes) {
    return '$minutes분';
  }

  @override
  String gameSettingPoliceStartDelay(int minutes) {
    return '도둑 시작 후 $minutes분 뒤';
  }

  @override
  String gameSettingPoliceStartDelayTag(int minutes) {
    return '도망자 시작 후 $minutes분 뒤';
  }

  @override
  String get pageGameSettingsEditTitle => '설정 수정';

  @override
  String get pageModeChangeTitle => '모드 변경';

  @override
  String get buttonSaving => '저장 중...';

  @override
  String get buttonSave => '저장';

  @override
  String get pageGameSettingsTitle => '게임 설정';

  @override
  String get errorZoneInfoLoadFailed => '구역 정보를 불러오지 못했어요';

  @override
  String get errorSettingsLoadFailed => '설정 정보를 불러오지 못했어요';

  @override
  String get zonePlayground => '플레이그라운드';

  @override
  String get zoneJail => '감옥';

  @override
  String get mypageProfileIconLabel => '프로필 아이콘';

  @override
  String get bottomNavHome => '홈';

  @override
  String get bottomNavCommunity => '커뮤니티';

  @override
  String get pageCommunityDetailTitle => '모집글';

  @override
  String get communityDetailJoinChat => '채팅 참여하기';

  @override
  String get communityDetailShare => '공유';

  @override
  String get communityChatRoomsEmpty => '참여 중인 채팅방이 없어요';

  @override
  String get communityChatRoomsLoginRequired => '로그인하면 내 모임을 볼 수 있어요';

  @override
  String communityChatSystemJoined(String nickname) {
    return '$nickname님이 참여했어요';
  }

  @override
  String communityChatSystemLeft(String nickname) {
    return '$nickname님이 나갔어요';
  }

  @override
  String get communityChatPreviewJoined => '새로운 멤버가 참여했어요';

  @override
  String get communityChatPreviewLeft => '멤버가 나갔어요';

  @override
  String communityChatSystemKicked(String nickname) {
    return '$nickname님이 내보내졌어요';
  }

  @override
  String get communityChatPreviewKicked => '멤버가 내보내졌어요';

  @override
  String communityChatSystemPinRegistered(String nickname) {
    return '$nickname님이 공지를 등록했어요';
  }

  @override
  String communityChatSystemPinUpdated(String nickname) {
    return '$nickname님이 공지를 수정했어요';
  }

  @override
  String communityChatSystemPinDeleted(String nickname) {
    return '$nickname님이 공지를 삭제했어요';
  }

  @override
  String get communityChatPreviewPinRegistered => '공지가 등록됐어요';

  @override
  String get communityChatPreviewPinUpdated => '공지가 수정됐어요';

  @override
  String get communityChatPreviewPinDeleted => '공지가 삭제됐어요';

  @override
  String get communityChatNoticeTitle => '공지';

  @override
  String get communityChatNoticeWriteTitle => '공지글 작성';

  @override
  String get communityChatNoticeLabelContent => '내용';

  @override
  String get communityChatNoticeHint =>
      '구체적 장소, 시간, 안내 사항, 뒷풀이 여부, 준비물 등을 작성해 보세요';

  @override
  String get communityChatNoticeEmpty => '등록된 공지가 없어요';

  @override
  String get communityChatNoticeEmptyHost => '공지를 등록해 모임 소식을 전해 보세요';

  @override
  String get communityChatNoticeDeleteConfirmTitle => '공지를 삭제할까요';

  @override
  String get communityChatPreviewInvite => '게임 초대';

  @override
  String get communityChatPreviewUnsupported => '새 메시지';

  @override
  String get communityChatInviteOpened => '게임이 열렸어요!';

  @override
  String communityChatInviteTitle(String nickname, String roomTitle) {
    return '$nickname님이 [$roomTitle] 방에 초대했어요';
  }

  @override
  String communityChatInviteCode(String inviteCode) {
    return '초대코드 $inviteCode';
  }

  @override
  String get communityChatInviteJoin => '게임 참여';

  @override
  String get communityChatInputHint => '메시지 보내기';

  @override
  String get communityChatEnterRoom => '채팅방 입장';

  @override
  String communityChatMeetingMembers(String current, int max) {
    return '현재 인원 $current/$max명';
  }

  @override
  String get communityChatViewLocation => '장소 보기';

  @override
  String get communityChatStartGame => '게임 시작';

  @override
  String get communityChatInviteSendFailed => '채팅방에 초대를 보내지 못했어요';

  @override
  String get communityChatInviteDialogTitle => '게임 초대장';

  @override
  String communityChatInviteDialogBody(String nickname) {
    return '$nickname님이\n게임에 초대했어요';
  }

  @override
  String get communityChatInviteDialogCodeLabel => '방 코드';

  @override
  String get communityChatInviteDialogDecline => '거절';

  @override
  String get communityChatInviteDialogEnter => '입장';

  @override
  String communityChatMemberCount(int count) {
    return '참가자 $count명';
  }

  @override
  String get communityChatAuthorBadge => '방장';

  @override
  String get communityChatViewPost => '모집글 보기';

  @override
  String get communityChatLeave => '채팅방 나가기';

  @override
  String get communityChatLeaveConfirmTitle => '채팅방에서 나갈까요?';

  @override
  String get communityChatLeaveConfirmMessage => '나가면 대화 내용을 다시 볼 수 없어요';

  @override
  String get communityChatKickConfirmMessage =>
      '내보낸 사람은 바로 방에서 나가게 돼요\n다시 참여하는 건 막지 않아요';

  @override
  String get communityChatConnectionLost => '연결이 끊겼어요';

  @override
  String get communityChatReconnect => '다시 연결';

  @override
  String get communityChatReconnecting => '연결 중...';

  @override
  String get communityChatSendFailed => '전송 실패 · 눌러서 다시 보내기';

  @override
  String get communityChatEvicted => '더 이상 이 채팅방의 멤버가 아니에요';

  @override
  String get timePeriodAm => '오전';

  @override
  String get timePeriodPm => '오후';

  @override
  String communityChatTime(String period, String hour, String minute) {
    return '$period $hour:$minute';
  }

  @override
  String communityChatDateShort(String month, String day) {
    return '$month/$day';
  }

  @override
  String get buttonLogin => '로그인';

  @override
  String get errorCodeInvalidMessageType => '보낼 수 없는 메시지예요';

  @override
  String get errorCodeEmptyMessage => '메시지를 입력해주세요';

  @override
  String get errorCodeMessageTooLong => '메시지는 500자까지 보낼 수 있어요';

  @override
  String get errorCodeInvalidGameInvite => '초대 정보가 올바르지 않아요';

  @override
  String get errorCodeInvalidMessageKey => '메시지를 보낼 수 없어요. 다시 시도해주세요';

  @override
  String communityDetailCommentCount(int count) {
    return '댓글 $count';
  }

  @override
  String get communityCommentHint => '댓글을 남겨보세요';

  @override
  String get communityCommentReplyHint => '대댓글을 남겨보세요';

  @override
  String get communityCommentDeleted => '삭제된 댓글이에요';

  @override
  String get communityCommentEmpty => '첫 댓글을 남겨보세요';

  @override
  String get communityCommentJustNow => '방금';

  @override
  String communityCommentMinutesAgo(int minutes) {
    return '$minutes분 전';
  }

  @override
  String communityCommentHoursAgo(int hours) {
    return '$hours시간 전';
  }

  @override
  String get communityDeleteConfirmTitle => '모집글을 삭제할까요';

  @override
  String get communityDeleteConfirmMessage => '삭제하면 되돌릴 수 없어요';

  @override
  String get communityLoginRequiredMessage => '로그인이 필요한 기능이에요';

  @override
  String get communityMenuEdit => '수정하기';

  @override
  String get communityMenuDelete => '삭제하기';

  @override
  String get communityMenuMarkCompleted => '마감하기';

  @override
  String get communityMenuMarkRecruiting => '다시 모집하기';

  @override
  String get communityMenuLoginRequired => '로그인하고 이용하기';

  @override
  String get communityMenuNotificationOn => '알림 켜기';

  @override
  String get communityMenuNotificationOff => '알림 끄기';

  @override
  String get communityMenuReplyNotificationOn => '대댓글 알림 켜기';

  @override
  String get communityMenuReplyNotificationOff => '대댓글 알림 끄기';

  @override
  String get communityStatusRecruiting => '모집중';

  @override
  String get communityStatusCompleted => '마감';

  @override
  String get communityStatusEnded => '종료';

  @override
  String communityHeadcount(int current, int max) {
    return '$current/$max명';
  }

  @override
  String communityHeadcountMaxOnly(int max) {
    return '정원 $max명';
  }

  @override
  String communityMeetingAt(
    String month,
    String day,
    String weekday,
    String time,
  ) {
    return '$month/$day ($weekday) $time';
  }

  @override
  String get pageCommunityTitle => '커뮤니티';

  @override
  String get pageCommunityEmpty => '등록된 모집글이 없어요';

  @override
  String get pageCommunityScrapTitle => '스크랩';

  @override
  String get communityScrapEmpty => '스크랩한 글이 없어요';

  @override
  String get pageCommunityNotificationTitle => '알림';

  @override
  String get communityNotificationEmpty => '받은 알림이 없어요';

  @override
  String communityNotificationNewComment(String content) {
    return '새 댓글: $content';
  }

  @override
  String communityNotificationNewReply(String content) {
    return '새 대댓글: $content';
  }

  @override
  String get communityScopeAll => '전체';

  @override
  String get communityScopeNearby => '우리 동네';

  @override
  String get communityScopeMine => '내 모임';

  @override
  String get communitySortLatest => '최신순';

  @override
  String get communitySortPopular => '인기순';

  @override
  String get communitySortDistance => '거리순';

  @override
  String get communitySortDeadline => '마감 임박순';

  @override
  String get communitySortNeedsLocation => '위치 권한이 있어야 거리순으로 볼 수 있어요';

  @override
  String get communitySortLocationDenied => '설정에서 위치 권한을 켜주세요';

  @override
  String get communitySearchHint => '제목, 장소를 검색해보세요';

  @override
  String get communitySearchRecent => '최근 검색어';

  @override
  String get communitySearchClearAll => '모두 삭제';

  @override
  String get communitySearchEmpty => '검색 결과가 없어요';

  @override
  String get communitySearchTooShort => '두 글자 이상 입력해주세요';

  @override
  String get communityCreatePost => '모집글 작성';

  @override
  String get communityEditPost => '모집글 수정';

  @override
  String get communityBackToList => '목록으로 돌아가기';

  @override
  String get communityCreateLabelTitle => '제목';

  @override
  String get communityCreateHintTitle => '퇴근하고 한 판! 초보 환영';

  @override
  String get communityCreateLabelContent => '설명';

  @override
  String get communityCreateHintContent => '규칙, 준비물, 뒤풀이 여부 등을 적어주세요';

  @override
  String get communityCreateLabelDate => '날짜';

  @override
  String get communityCreateHintDate => '모임 날짜를 골라주세요';

  @override
  String communityCreateDateValue(
    String year,
    String month,
    String day,
    String weekday,
    String time,
  ) {
    return '$year.$month.$day ($weekday) $time';
  }

  @override
  String get communityDateSheetTitle => '모임 날짜 및 시간';

  @override
  String get communityDateSheetRowTime => '시간';

  @override
  String communityDateSheetRowDateValue(
    String year,
    String month,
    String day,
    String weekday,
  ) {
    return '$year.$month.$day $weekday';
  }

  @override
  String get communityCreateLabelLocation => '장소';

  @override
  String get communityCreateHintLocation => '상세주소를 입력해주세요 ex) 어린이대공원 정문';

  @override
  String get communityCreateHintAddress => '지도에서 위치를 고르면 채워져요';

  @override
  String get communityCreateHintPickLocation => '지도에서 위치를 골라주세요';

  @override
  String get communityLocationCopied => '장소를 복사했어요';

  @override
  String get communityLocationPickerTitle => '장소 선택';

  @override
  String get communityLocationPickerConfirm => '이 위치로 선택';

  @override
  String get communityLocationPickerLoading => '주소를 확인하는 중이에요';

  @override
  String get communityLocationPickerHint => '지도를 눌러 만날 곳을 정해요';

  @override
  String get communityLocationPickerNotFound => '주소를 찾을 수 없는 곳이에요. 다른 곳을 골라주세요';

  @override
  String get communityCreateLoading => '모집글 올리는 중...';

  @override
  String get communityCreateLoadingSub => '모집글을 등록하는 중이에요. 잠시만 기다려주세요';

  @override
  String get communityEditLoading => '모집글 고치는 중...';

  @override
  String get communityEditLoadingSub => '모집글을 수정하는 중이에요. 잠시만 기다려주세요';

  @override
  String get communityCreateLabelHeadcount => '모집 인원';

  @override
  String communityHeadcountValue(int count) {
    return '$count명';
  }

  @override
  String communityHeadcountQuickAdd(int count) {
    return '+ $count명';
  }

  @override
  String get communityHeadcountDecrease => '인원 줄이기';

  @override
  String get communityHeadcountIncrease => '인원 늘리기';

  @override
  String get weekdayMon => '월';

  @override
  String get weekdayTue => '화';

  @override
  String get weekdayWed => '수';

  @override
  String get weekdayThu => '목';

  @override
  String get weekdayFri => '금';

  @override
  String get weekdaySat => '토';

  @override
  String get weekdaySun => '일';

  @override
  String get bottomNavMyPage => '마이페이지';

  @override
  String get comingSoonMessage => '준비 중이에요';

  @override
  String get homeBannerSemanticsLabel => '이벤트 배너';

  @override
  String get dialogSafetyWarningTitle => '주변을 확인하며 이용해 주세요';

  @override
  String get dialogSafetyWarningMessage =>
      '게임 중 화면만 보면 위험할 수 있어요\n도로와 주변을 살피며 안전하게 이용해 주세요';

  @override
  String get buttonAcknowledgedSurroundings => '확인했어요!';

  @override
  String get homePageDontShowToday => '오늘은 다시 보지 않기';

  @override
  String get homeEventDontShowAgain => '다시 보지 않기';

  @override
  String get homeEventSemanticsLabel => '행사 안내';

  @override
  String get errorAlreadyInGame => '이미 참가 중인 게임이 있어요';

  @override
  String get errorUnknownGameState => '알 수 없는 게임 상태예요';

  @override
  String get buttonGoToSettings => '설정으로 이동';

  @override
  String get errorJoinRetry => '참여에 실패했어요. 다시 시도해주세요';

  @override
  String get dialogJoinRoomTitle => '방 참여하기';

  @override
  String get fieldInviteCodeHint => '참여코드를 입력하세요';

  @override
  String get dialogScanInviteQrTitle => '초대코드 QR을 스캔하세요';

  @override
  String get buttonJoin => '참여하기';

  @override
  String get homePageWelcomeMessage => '누가 내 치즈\n훔쳐갔어!!!!🧀';

  @override
  String get buttonCreateRoom => '방 생성하기';

  @override
  String get buttonJoinRoom => '게임 참여하기';

  @override
  String get errorCreateRoomFailed => '게임 방 생성에 실패했어요. 다시 시도해주세요';

  @override
  String get sessionCreationStepBasicTitle => '기본 정보를 설정해요';

  @override
  String get sessionCreationStepReviewTitle => '최종 설정을 확인해요';

  @override
  String get sessionCreationStepParticipantsHint => '최소 2명부터 게임 진행이 가능해요';

  @override
  String get sessionCreationStepBasicHint => '게임을 진행할 때, 꼭 필요한 정보들이에요';

  @override
  String get sessionCreationStepReviewHint => '추천 설정을 적용했어요. 원하는 대로 변경할 수 있어요';

  @override
  String get sessionCreateConfirmTitle => '이대로 방을 만들까요?';

  @override
  String get sessionCreateConfirmMessage =>
      '게임 모드와 세부 설정을 확인했나요?\n지금 설정 그대로 방을 만들어요';

  @override
  String get sessionCreateConfirmCreate => '만들기';

  @override
  String get modeSelectTitle => '어떤 모드로 할까요?';

  @override
  String get modeSelectHint => '모드마다 규칙이 달라요';

  @override
  String get modeCardCopsAndRobbersDescription => '잡히면 감옥에 갇혀요';

  @override
  String get modeCardHideAndSeekDescription => '감옥 없이 잡히면 바로 끝나요';

  @override
  String get confirmRowMode => '모드';

  @override
  String get buttonNext => '다음';

  @override
  String get errorZoneNotConfigured => '구역 정보를 먼저 설정해주세요';

  @override
  String get setupPlaygroundDescription => '게임이 진행될 전체 구역의 크기를 설정해요';

  @override
  String get buttonDone => '완료';

  @override
  String get setupPrisonDescription => '도둑을 잡아둘 감옥의 위치와 크기를 설정해요';

  @override
  String get errorPlaygroundFirst => '플레이그라운드를 먼저 설정해주세요';

  @override
  String get errorJailOutsidePlayground => '감옥이 플레이그라운드 범위를 벗어났어요';

  @override
  String get dummyNicknameBear => '포근포근곰...';

  @override
  String get errorCannotJoinRoom => '방에 참여할 수 없어요';

  @override
  String get errorNotInGame => '해당 게임에 참가하지 않은 사용자예요';

  @override
  String dialogKickConfirmTitle(String nickname) {
    return '$nickname님을 내보낼까요?';
  }

  @override
  String get dialogKickConfirmMessage =>
      '강퇴된 유저는 방에서 즉시 내보내져요\n다시 방에 참가하려면 초대코드를 입력해야 해요';

  @override
  String get buttonKick => '내보내기';

  @override
  String get errorKickFailed => '강퇴 처리 중 오류가 생겼어요';

  @override
  String get dialogKickedFromRoomTitle => '방에서 내보내졌어요';

  @override
  String get dialogKickedFromRoomMessage => '다시 참가하려면 초대코드를 입력해야 해요';

  @override
  String messageMemberKicked(String kickedNickname) {
    return '$kickedNickname님이 내보내졌어요';
  }

  @override
  String get dialogLeaveRoomTitle => '방을 나갈까요?';

  @override
  String get dialogLeaveRoomMessage => '나가면 다시 초대코드를 입력해야 해요';

  @override
  String get buttonLeave => '나가기';

  @override
  String get dialogInviteCodeCreatedTitle => '초대코드를 생성했어요';

  @override
  String get dialogInviteCodeShareMessage => '친구에게 코드를 공유하고 게임에 참여해 보세요!';

  @override
  String get messageCodeCopied => '코드를 복사했어요';

  @override
  String get buttonShare => '공유하기';

  @override
  String get buttonStartGame => '게임 시작';

  @override
  String get addSlotChangeRole => '역할 바꾸기';

  @override
  String get dialogStartGameTitle => '게임을 시작할까요?';

  @override
  String dialogStartGamePoliceCount(int count) {
    return '경찰 $count명';
  }

  @override
  String dialogStartGamePoliceCountTag(int count) {
    return '술래 $count명';
  }

  @override
  String dialogStartGameRobberCount(int count) {
    return '도둑 $count명';
  }

  @override
  String dialogStartGameRobberCountTag(int count) {
    return '도망자 $count명';
  }

  @override
  String get pageZonePreviewTitle => '게임 구역';

  @override
  String get zonePreviewSubtitle => '현재 설정된 게임 구역이에요';

  @override
  String get titleGameRules => '게임 규칙';

  @override
  String get gameRulesCopGoalPrefix => '경찰은 모든 도둑을 잡아서';

  @override
  String get gameRulesCopGoalPrefixTag => '술래는 모든 도망자를 찾아서';

  @override
  String get gameRulesCopGoalSuffix => '체포하면,';

  @override
  String get gameRulesCopGoalSuffixTag => '잡으면,';

  @override
  String get gameRulesRobberGoalPrefix => '\n도둑은';

  @override
  String get gameRulesRobberGoalPrefixTag => '\n도망자는';

  @override
  String get gameRulesRobberGoalCondition => '제한 시간이 끝날 때까지 버티면';

  @override
  String get gameRulesWinSuffix => '승리해요';

  @override
  String get gameRulesLocationShareLine1 => '도둑팀의 위치는';

  @override
  String get gameRulesLocationShareLine1Tag => '도망자팀의 위치는';

  @override
  String gameRulesLocationShareLine2(int minutes) {
    return '$minutes분마다';
  }

  @override
  String gameRulesLocationShareLine2Tag(int minutes) {
    return '$minutes분마다';
  }

  @override
  String get gameRulesLocationShareLine3 => '경찰팀에게 공유돼요';

  @override
  String get gameRulesLocationShareLine3Tag => '술래팀에게 공유돼요';

  @override
  String get gameRulesZoneRuleLine1 => '지정된 게임 구역에서 벗어나면 안 돼요';

  @override
  String get gameRulesZoneRuleLine2 => '\n→ 구역 밖으로 나가면 화면이 잠겨요';

  @override
  String get gameRulesPingPrefix => '지도를 ';

  @override
  String get gameRulesPingHighlight => '길게 누르면';

  @override
  String get gameRulesPingSuffix => ' 핑을 찍어 우리 팀에 알릴 수 있어요';

  @override
  String get startRoleLabel => '내 역할';

  @override
  String get startTitlePolice => '도둑을 찾아\n모두 체포해요!';

  @override
  String get startTitlePoliceTag => '도망자를 찾아\n모두 잡아요!';

  @override
  String get startTitleRobber => '경찰을 피해\n끝까지 도망쳐요!';

  @override
  String get startTitleRobberAccentTag => '숨어요!';

  @override
  String get startTitleRobberTag => '술래를 피해\n끝까지 숨어요!';

  @override
  String get startTitlePoliceAccent => '체포해요!';

  @override
  String get startTitlePoliceAccentTag => '잡아요!';

  @override
  String get startTitleRobberAccent => '도망쳐요!';

  @override
  String startRoleSentence(String role) {
    return '이번 판은 $role이에요';
  }

  @override
  String get startWaitCountdownLabel => '경찰 출동까지';

  @override
  String get startWaitCountdownLabelTag => '술래 출동까지';

  @override
  String get startGameTimeLeftLabel => '남은 게임 시간';

  @override
  String get startWaitPoliceTitle => '도둑이 도망치는 중이에요!';

  @override
  String get startWaitPoliceTitleTag => '도망자가 숨는 중이에요!';

  @override
  String get startWaitRobberTitle => '경찰에게서 멀어지세요!';

  @override
  String get startWaitRobberTitleTag => '술래에게서 멀어지세요!';

  @override
  String get startMissionPoliceLabel => '경찰 팀 미션';

  @override
  String get startMissionPoliceLabelTag => '술래 팀 미션';

  @override
  String get startMissionRobberLabel => '도둑 팀 미션';

  @override
  String get startMissionRobberLabelTag => '도망자 팀 미션';

  @override
  String get startMissionPolice => '도둑을 찾아 QR로 모두 체포하세요';

  @override
  String get startMissionPoliceTag => '도망자를 찾아 QR로 모두 잡아요';

  @override
  String get startMissionRobber => '게임이 끝날 때까지 잡히지 말고 도망치세요';

  @override
  String get startExplainerTapHint => '화면을 누르면 지도로 가요';

  @override
  String get startGuideLabel => '게임 안내';

  @override
  String startRulesCounter(int current, int total) {
    return '게임 안내 $current/$total';
  }

  @override
  String get startRuleQrArrest => '도둑의 QR을 스캔하면 체포돼요';

  @override
  String get startRuleQrArrestTag => '도망자의 QR을 스캔하면 잡아요';

  @override
  String get startRulePing => '지도를 길게 누르면 핑을 찍어 우리 팀에 알릴 수 있어요';

  @override
  String startRuleRobberReveal(int minutes) {
    return '도둑 위치는 $minutes분마다 경찰에게 공개돼요';
  }

  @override
  String startRuleRobberRevealTag(int minutes) {
    return '도망자 위치는 $minutes분마다 술래에게 공개돼요';
  }

  @override
  String get startRuleZoneLock => '구역 밖으로 나가면 화면이 잠겨요';

  @override
  String get startRuleQrCaught => '경찰이 내 QR을 스캔하면 잡혀요';

  @override
  String get startRuleQrCaughtTag => '술래가 내 QR을 스캔하면 잡혀요';

  @override
  String startRuleMyReveal(int minutes) {
    return '내 위치는 $minutes분마다 경찰에게 공개돼요';
  }

  @override
  String startRuleMyRevealTag(int minutes) {
    return '내 위치는 $minutes분마다 술래에게 공개돼요';
  }

  @override
  String get startRuleJailbreak => '잡히면 감옥에 들어갔다가 밖으로 나가 3초가 지나면 탈옥돼요';

  @override
  String get startRuleWin => '경찰은 모든 도둑을 체포하면, 도둑은 제한 시간이 끝날 때까지 버티면 승리해요';

  @override
  String get startRuleWinTag => '술래는 모든 도망자를 잡으면, 도망자는 제한 시간이 끝날 때까지 버티면 승리해요';

  @override
  String startRuleTeamReveal(int minutes) {
    return '도둑팀의 위치는 $minutes분마다 경찰팀에게 공유돼요';
  }

  @override
  String startRuleTeamRevealTag(int minutes) {
    return '도망자팀의 위치는 $minutes분마다 술래팀에게 공유돼요';
  }

  @override
  String get startRuleZone => '지정된 게임 구역에서 벗어나면 안 돼요. 구역 밖으로 나가면 화면이 잠겨요';

  @override
  String get startRuleJailbreakReplay => '잡힌 도둑은 감옥에 들어갔다가 밖으로 나가 3초가 지나면 탈옥해요';

  @override
  String get dispatchCountdownGo => '출동!';

  @override
  String get startRulesHint => '규칙은 오른쪽 위 ⓘ에서 다시 볼 수 있어요';

  @override
  String get unitPerson => '명';

  @override
  String get unitMinutes => '분';

  @override
  String get gameSettingNoLocationShareWarning => '도둑의 위치가 공유되지 않아요!';

  @override
  String get gameSettingNoLocationShareWarningTag => '도망자의 위치가 공유되지 않아요!';

  @override
  String get gameSettingPoliceStartPrefix => '도둑 시작 후';

  @override
  String get gameSettingPoliceStartPrefixTag => '도망자 시작 후';

  @override
  String get gameSettingPoliceStartSuffix => '뒤';

  @override
  String warnMaxReached(String max) {
    return '최대 $max까지 설정할 수 있어요';
  }

  @override
  String warnRoundDurationRange(int min, int max) {
    return '게임 시간은 $min분부터 $max분까지 설정할 수 있어요';
  }

  @override
  String get warnShorterThanRoundDuration => '게임 시간보다 짧게 설정해 주세요';

  @override
  String get warnPoliceWaitMin => '경찰 시작 시간은 1분부터 설정할 수 있어요';

  @override
  String get warnPoliceWaitMinTag => '술래 시작 시간은 1분부터 설정할 수 있어요';

  @override
  String get dialogQuitCreationTitle => '방 만들기를 그만할까요?';

  @override
  String get dialogQuitCreationMessage => '그리던 구역은 사라져요';

  @override
  String get buttonKeepCreating => '계속 만들기';

  @override
  String get buttonQuitCreation => '그만하기';

  @override
  String get sectionTitleSettings => '설정';

  @override
  String get labelParticipantCount => '참여 인원';

  @override
  String get fieldRoundTimeLimit => '게임 시간';

  @override
  String get fieldLocationShareInterval => '도둑 위치 공유 간격';

  @override
  String get fieldLocationShareIntervalTag => '도망자 위치 공유 간격';

  @override
  String get fieldPoliceDispatchTime => '경찰 시작 시간';

  @override
  String get fieldPoliceDispatchTimeTag => '술래 시작 시간';

  @override
  String teamSectionCurrentCount(int count) {
    return '현재 인원 $count명';
  }

  @override
  String get sectionTitleZone => '구역';

  @override
  String get errorLogoutGeneric => '로그아웃 중 오류가 생겼어요';

  @override
  String get errorAuthUserNotFound => '로그인 정보를 가져올 수 없어요. 다시 시도해주세요';

  @override
  String get errorAuthTokenIssueFailed => '인증에 실패했어요. 다시 시도해주세요';

  @override
  String get errorAuthTokenValidationFailed => '로그인 정보가 만료됐어요. 다시 로그인해주세요';

  @override
  String get errorAuthInvalidCredential => '잘못된 인증 정보예요';

  @override
  String get errorAuthAccountDisabled => '비활성화된 계정이에요';

  @override
  String get errorAuthTooManyRequests => '요청이 너무 많아요. 잠시 후 다시 시도해주세요';

  @override
  String get errorAuthSignInMethodUnavailable => '이 로그인 방법은 현재 사용할 수 없어요';

  @override
  String get errorAuthFirebaseConfig => '일시적인 오류가 생겼어요. 잠시 후 다시 시도해주세요';

  @override
  String get errorAuthFirebaseInternal => '일시적인 오류가 생겼어요. 잠시 후 다시 시도해주세요';

  @override
  String errorAuthProviderLoginFailed(String provider) {
    return '$provider 로그인에 실패했어요. 다시 시도해주세요';
  }

  @override
  String get errorAuthLoginFailed => '로그인에 실패했어요. 다시 시도해주세요';

  @override
  String get linkMarketingConsent => '마케팅 정보 수신';

  @override
  String get agreementPageAgreeButton => '동의하고 시작하기';

  @override
  String get agreementPageTitle => '서비스 이용을 위해\n약관에 동의해주세요';

  @override
  String get agreementPageRequiredNotice => '필수 약관에 모두 동의해야 서비스를 이용하실 수 있어요';

  @override
  String get errorNetworkNotConnected => '아직 네트워크에 연결되지 않았어요';

  @override
  String get errorRequiredAgreementsMissing => '필수 약관에 모두 동의해주세요';

  @override
  String get messageAccountDeleted => '회원탈퇴를 완료했어요';

  @override
  String get dialogAge14ConfirmTitle => '만 14세 이상이신가요?';

  @override
  String get dialogAge14ConfirmMessage =>
      '경찰과 도둑은 만 14세 이상만 가입할 수 있어요\n입력한 정보는 나이 확인에만 써요';

  @override
  String get errorLoginGeneric => '로그인 중 오류가 생겼어요';

  @override
  String get errorAppleLoginFailed => 'Apple 로그인 중 오류가 생겼어요';

  @override
  String get errorAgeRestrictionUnder14 => '만 14세 미만은 서비스를 이용할 수 없어요';

  @override
  String get loginPageTagline => '실시간 GPS 기반 오프라인 추격 레이스';

  @override
  String get loginPageAgreementPrefix => '로그인 시';

  @override
  String get linkPrivacyPolicy => '개인정보 처리방침';

  @override
  String get linkTermsOfService => '이용약관';

  @override
  String get linkLocationTerms => '위치정보 이용약관';

  @override
  String get loginPageAgreementSuffix => '에 동의해요';

  @override
  String get messageNicknameSaved => '닉네임이 저장되었어요';

  @override
  String get nicknameSetupTitle => '닉네임을 설정해요';

  @override
  String get nicknameSetupSubtitle =>
      '서비스 내에서 계속 사용될 닉네임이에요\n1~10글자로 생성할 수 있어요';

  @override
  String get fieldNicknameHint => '닉네임을 입력하세요';

  @override
  String get buttonCheckNicknameDuplicate => '중복 확인';

  @override
  String get errorNicknameTooShort => '1글자 미만의 닉네임은 사용할 수 없어요';

  @override
  String get errorNicknameDuplicated => '중복된 닉네임이에요. 다른 닉네임을 입력하세요';

  @override
  String get errorNicknameBannedWord => '사용할 수 없는 표현이 들어 있어요. 다른 닉네임을 입력하세요';

  @override
  String get nicknameAvailable => '사용 가능한 닉네임이에요';

  @override
  String get splashReturningToScene => '다시 현장으로 복귀 중...';

  @override
  String get dialogNetworkConnectionFailedTitle => '네트워크 연결 실패';

  @override
  String get dialogSplashOfflineMessage => '인터넷 연결을 확인한 후\n다시 시도해주세요';

  @override
  String get splashPleaseWait => '잠시만 기다려주세요';

  @override
  String get splashCreditTag => 'by 동심지키미';

  @override
  String get splashOfflineTitle => '인터넷 연결이 필요해요';

  @override
  String get splashOfflineMessage => '연결 상태를 확인한 후\n다시 시도해주세요';

  @override
  String get errorUnknown => '알 수 없는 오류가 생겼어요';

  @override
  String get errorLogoutFailed => '로그아웃에 실패했어요';

  @override
  String get agreementAllCheckboxLabel => '전체 동의';

  @override
  String get agreementItemRequiredTag => '[필수]';

  @override
  String get agreementItemOptionalTag => '[선택]';

  @override
  String get gameOverBannerTitle => '게임 종료!';

  @override
  String get gameOverReasonAllArrested => '도둑이 모두 체포됐어요!';

  @override
  String get gameOverReasonAllArrestedTag => '도망자가 모두 잡혔어요!';

  @override
  String get gameOverReasonTimeUp => '제한 시간이 끝났어요!';

  @override
  String get gameOverReasonPoliceForfeited => '경찰이 모두 퇴장했어요!';

  @override
  String get gameOverReasonPoliceForfeitedTag => '술래가 모두 퇴장했어요!';

  @override
  String get gameOverReasonRobberForfeited => '도둑이 모두 퇴장했어요!';

  @override
  String get gameOverReasonRobberForfeitedTag => '도망자가 모두 퇴장했어요!';

  @override
  String get gameOverFallbackMessage => '게임이 끝났어요';

  @override
  String get gameTeamCop => '경찰팀';

  @override
  String get gameTeamRobber => '도둑팀';

  @override
  String get gameTeamSeeker => '술래팀';

  @override
  String get gameTeamHider => '도망자팀';

  @override
  String get gameResultWin => '승리';

  @override
  String get gameResultLose => '패배';

  @override
  String messageGameOverWinner(Object winnerTeamLabel) {
    return '$winnerTeamLabel의 승리예요!';
  }

  @override
  String get gameRoleCopLabel => '경찰';

  @override
  String get gameRoleRobberLabel => '도둑';

  @override
  String get gameRoleSeekerLabel => '술래';

  @override
  String get gameRoleHiderLabel => '도망자';

  @override
  String get gameModeCopsAndRobbers => '경찰과 도둑';

  @override
  String get gameModeHideAndSeek => '술래잡기';

  @override
  String get gameModeZombie => '좀비';

  @override
  String get gameTeamZombie => '좀비팀';

  @override
  String get gameTeamSurvivor => '생존자팀';

  @override
  String get gameRoleZombieLabel => '좀비';

  @override
  String get gameRoleSurvivorLabel => '생존자';

  @override
  String get gameModeWanted => '현상수배';

  @override
  String get gameRoleSheriffLabel => '보안관';

  @override
  String get gameRoleWantedLabel => '수배범';

  @override
  String get errorCannotArrestDuringWait => '경찰 대기 시간 중에는 도둑을 체포할 수 없어요';

  @override
  String get errorCannotArrestDuringWaitTag => '술래 대기 시간 중에는 도망자를 잡을 수 없어요';

  @override
  String get qrScannerWantedRobberTitle => '도둑의 수배 QR을 스캔하세요';

  @override
  String get qrScannerWantedRobberTitleTag => '도망자의 QR을 스캔하세요';

  @override
  String get errorExpiredQr => '만료된 QR이에요. QR 새로고침을 요청하세요';

  @override
  String get errorAlreadyArrested => '이미 체포된 도둑이에요';

  @override
  String get errorAlreadyArrestedTag => '이미 잡힌 도망자예요';

  @override
  String get gameArrestOverlayTitle => '체포되었어요!';

  @override
  String get gameArrestOverlayMessage =>
      '감옥에 들어갔다가 벗어나면 자동으로 탈옥해요\n자동 탈옥이 안 되면 아래 버튼을 눌러 주세요';

  @override
  String get gameArrestOverlayTitleTag => '잡혔어요';

  @override
  String get gameArrestOverlayMessageTag => '게임이 끝날 때까지 지켜볼 수 있어요';

  @override
  String get gameArrestOverlayEscapeCompleteButton => '탈옥하기';

  @override
  String get buttonEscape => '탈옥';

  @override
  String get buttonNo => '아니요';

  @override
  String get labelArrestCount => '체포 횟수';

  @override
  String get labelArrestCountTag => '잡은 횟수';

  @override
  String get fieldRemainingRobbers => '남은 도둑';

  @override
  String get fieldRemainingRobbersTag => '남은 도망자';

  @override
  String get fieldGamePlaytime => '게임 진행 시간';

  @override
  String get buttonGoHome => '홈으로';

  @override
  String get buttonPlayAgain => '한 번 더';

  @override
  String get messageSaveFailed => '저장에 실패했어요';

  @override
  String get dialogImageActionTitle => '이미지를 어떻게 할까요?';

  @override
  String get buttonSaveImage => '저장하기';

  @override
  String get messageImageSaved => '이미지를 저장했어요';

  @override
  String get messageShareComplete => '공유했어요';

  @override
  String get labelNoRoute => '이동 기록 없음';

  @override
  String get tabResultTeam => '전체';

  @override
  String get tabResultMine => '개인';

  @override
  String get labelNickname => '닉네임';

  @override
  String get labelUnknownUser => '알수없음';

  @override
  String get labelMyArrestCount => '내 체포 횟수';

  @override
  String get labelMyArrestCountTag => '내가 잡은 횟수';

  @override
  String get labelTeamArrestShare => '팀 체포 기여도';

  @override
  String get labelTeamArrestShareTag => '팀 잡기 기여도';

  @override
  String get labelMyArrestedCount => '잡힌 횟수';

  @override
  String get labelFinalStatus => '종료 시점 상태';

  @override
  String get labelMvp => 'MVP';

  @override
  String get mvpRevealTease => 'MVP는 누굴까?!';

  @override
  String get labelPoliceTeamMvp => '경찰 팀 MVP';

  @override
  String get labelPoliceTeamMvpTag => '술래 팀 MVP';

  @override
  String get labelRobberTeamMvp => '도둑 팀 MVP';

  @override
  String get labelRobberTeamMvpTag => '도망자 팀 MVP';

  @override
  String get mvpRevealTapToContinue => '화면을 누르면 다음 결과로 넘어가요';

  @override
  String get mvpRevealTitle => '게임 결과';

  @override
  String get mvpRevealPoliceSubtitle => '경찰 팀 최고의 활약';

  @override
  String get mvpRevealPoliceSubtitleTag => '술래 팀 최고의 활약';

  @override
  String get mvpRevealRobberSubtitle => '도둑 팀 최고의 활약';

  @override
  String get mvpRevealRobberSubtitleTag => '도망자 팀 최고의 활약';

  @override
  String get statusAlive => '생존';

  @override
  String get statusJailed => '수감';

  @override
  String get statusJailedTag => '잡힘';

  @override
  String gameLocationRevealCountdown(String formatted) {
    return '다음 도둑 위치 공개까지 $formatted';
  }

  @override
  String gameLocationRevealCountdownTag(String formatted) {
    return '다음 도망자 위치 공개까지 $formatted';
  }

  @override
  String get lockScreenRemainingTime => '남은 시간';

  @override
  String lockScreenRemainingRobbers(int alive, int total) {
    return '남은 도둑 $alive/$total';
  }

  @override
  String lockScreenRemainingRobbersTag(int alive, int total) {
    return '남은 도망자 $alive/$total';
  }

  @override
  String lockScreenRevealAt(String time) {
    return '$time 위치 공개';
  }

  @override
  String get lockScreenLocationReveal => '위치 공개';

  @override
  String get lockScreenRobbersLabel => '남은 도둑';

  @override
  String get lockScreenHidersLabel => '남은 도망자';

  @override
  String get lockScreenSurvivorsLabel => '남은 생존자';

  @override
  String get lockScreenShrink => '구역 축소';

  @override
  String lockScreenShrinkAt(String time) {
    return '$time 구역 축소';
  }

  @override
  String get lockScreenGameOver => '게임 종료';

  @override
  String get dialogArrestConfirmTitle => '해당 플레이어를 체포하셨나요?';

  @override
  String get dialogArrestConfirmTitleTag => '해당 플레이어를 잡으셨나요?';

  @override
  String get buttonYes => '네';

  @override
  String get dialogEscapeAttemptMessage => '탈옥할까요?';

  @override
  String get gameParticipantOverlayCurrent => '현재';

  @override
  String gameParticipantOverlayCount(int count) {
    return '$count명';
  }

  @override
  String get gameRobberStatusEscaping => '도주 중!';

  @override
  String gamePoliceStartCountdown(String formatted) {
    return '경찰 시작까지 $formatted';
  }

  @override
  String gamePoliceStartCountdownTag(String formatted) {
    return '술래 시작까지 $formatted';
  }

  @override
  String get gameQrDisplayTitle => '수배 QR';

  @override
  String get gameQrDisplayMessage => '경찰에게 QR을 보여주세요';

  @override
  String get gameQrDisplayMessageTag => '술래에게 QR을 보여주세요';

  @override
  String get buttonClose => '닫기';

  @override
  String get dialogCameraPermissionTitle => '카메라 권한 필요';

  @override
  String get dialogCameraPermissionMessage =>
      'QR코드를 스캔하려면 카메라 권한이 필요해요\n설정에서 카메라 권한을 허용해주세요';

  @override
  String get errorCameraUnavailable => '카메라를 사용할 수 없어요';

  @override
  String get gameZoneExitBanner => '플레이그라운드를 벗어났어요';

  @override
  String get messageMessageCopied => '메시지가 복사되었어요';

  @override
  String get messageUserBlocked => '해당 유저를 차단했어요';

  @override
  String get fieldReportContentLabel => '신고 내용';

  @override
  String get fieldReportReasonHint =>
      '신고 사유를 자세히 작성해 주세요\n(상황 또는 대화 내용을 포함해 주세요)';

  @override
  String get buttonReport => '신고하기';

  @override
  String get messageReportSubmitted => '신고가 접수되었어요';

  @override
  String get errorReportFailed => '신고에 실패했어요';

  @override
  String get buttonCopy => '복사하기';

  @override
  String get buttonBlock => '차단하기';

  @override
  String get reportCategoryLabel => '신고 유형';

  @override
  String chatInputBarUnreadAll(String all) {
    return '전체 $all개';
  }

  @override
  String chatInputBarUnreadTeam(String team) {
    return '팀 $team개';
  }

  @override
  String chatInputBarUnreadHint(String body) {
    return '안 읽은 메시지 [$body]';
  }

  @override
  String get chatInputBarConnecting => '연결 중...';

  @override
  String get chatInputBarHint => '채팅을 입력하세요';

  @override
  String get chatMessageListEmpty => '채팅을 시작해보세요';

  @override
  String get gameChatTitle => '채팅';

  @override
  String get gameChatTeamInputHint => '팀원에게 메시지 보내기';

  @override
  String get gameChatAllInputHint => '모두에게 메시지 보내기';

  @override
  String get gameChatBackToMap => '지도 보기';

  @override
  String get gameChatTeamHint => '팀원에게만 메시지가 보여요';

  @override
  String get gameChatAllHint => '경찰과 도둑 모두에게 메시지가 보여요';

  @override
  String get gameChatAllHintTag => '술래와 도망자 모두에게 메시지가 보여요';

  @override
  String get buttonGoToLatestMessage => '최신 메시지로 이동';

  @override
  String get chatWeekdayMon => '월';

  @override
  String get chatWeekdayTue => '화';

  @override
  String get chatWeekdayWed => '수';

  @override
  String get chatWeekdayThu => '목';

  @override
  String get chatWeekdayFri => '금';

  @override
  String get chatWeekdaySat => '토';

  @override
  String get chatWeekdaySun => '일';

  @override
  String chatDateSeparator(
    String year,
    String month,
    String day,
    String weekday,
  ) {
    return '$year년 $month월 $day일 $weekday요일';
  }

  @override
  String get chatScopeAllTitle => '전체 채팅';

  @override
  String get chatScopeTeamTitle => '팀 채팅';

  @override
  String get gameChatPushUnavailable => '지금은 이 게임의 채팅을 열 수 없어요';

  @override
  String get communityPushUnavailableInGame => '지금은 커뮤니티 알림을 열 수 없어요';

  @override
  String get chatPreviewTagNotice => '공지';

  @override
  String get chatPreviewTagTeam => '팀';

  @override
  String get chatPreviewTagAll => '전체';

  @override
  String get messageChangesSaved => '변경사항이 저장되었어요';

  @override
  String get errorTemporaryRetry => '일시적인 오류가 생겼어요. 다시 시도해주세요';

  @override
  String get pageAgreementSettingsTitle => '이용약관 및 정책';

  @override
  String get errorAgreementLoadFailed => '약관 동의 현황을 불러오지 못했어요';

  @override
  String get buttonRetry => '다시 시도';

  @override
  String get buttonSaveChanges => '변경사항 저장';

  @override
  String get errorLegalDocumentLoadFailed => '문서를 불러오지 못했어요';

  @override
  String get pageSettingsTitle => '설정';

  @override
  String get settingsSectionAccount => '계정';

  @override
  String get settingsAccountChangeNickname => '닉네임 변경';

  @override
  String get settingsAccountMyScraps => '내 스크랩';

  @override
  String get settingsSectionAppPreferences => '앱 설정';

  @override
  String get settingsAppGameNotification => '게임 알림';

  @override
  String get settingsAppGameNotificationDescription =>
      '게임 진행 중 발생하는 이벤트 알림을 설정해요';

  @override
  String get settingsAppCommunityNotification => '커뮤니티 알림';

  @override
  String get settingsAppCommunityNotificationDescription =>
      '댓글·대댓글·채팅 푸시를 받아요. 꺼도 알림함에는 쌓여요';

  @override
  String get settingsAppGeneralNotification => '알림';

  @override
  String get settingsAppGeneralNotificationHighlight => '게임 중 알림';

  @override
  String get settingsAppGeneralNotificationDetail =>
      '을 포함한 앱에서 보내는 모든 알림을 설정해요';

  @override
  String get settingsAppLocationPermission => '위치 권한 관리';

  @override
  String get settingsAppLocationPermissionDescription =>
      '기기 설정에서 위치 권한을 변경할 수 있어요';

  @override
  String get settingsSectionGuide => '이용 안내';

  @override
  String get settingsGuideBugReport => '버그 제보';

  @override
  String get settingsGuideAgreements => '이용약관 및 정책';

  @override
  String get settingsGuideOpenSourceLicenses => '오픈소스 라이선스';

  @override
  String get settingsSectionEtc => '기타';

  @override
  String get settingsEtcDeleteAccount => '회원 탈퇴';

  @override
  String get settingsAppVersionLabel => '앱 버전';

  @override
  String get settingsSnsPrompt => '더 많은 소식이 궁금하다면 👀';

  @override
  String get errorGameNotificationToggleFailed => '게임 알림 설정을 변경하지 못했어요';

  @override
  String get errorProfileIconUpdateFailed => '프로필 아이콘을 변경하지 못했어요';

  @override
  String get titleBugReport => '버그 제보';

  @override
  String get fieldBugReportLabel => '버그 내용';

  @override
  String get fieldBugReportHint =>
      '어떤 문제가 발생했나요?\n발생 상황을 자세히 적어주세요(시간, 기기 정보 포함)';

  @override
  String get buttonSubmitReport => '제보하기';

  @override
  String get messageBugReportSubmitted => '버그 제보가 접수되었어요';

  @override
  String get dialogLogoutTitle => '로그아웃';

  @override
  String get dialogLogoutMessage => '정말 로그아웃할까요?';

  @override
  String get snackbarLogoutFailed => '로그아웃에 실패했어요';

  @override
  String get snackbarLogoutSuccess => '로그아웃했어요';

  @override
  String get dialogDeleteAccountTitle => '회원 탈퇴';

  @override
  String get dialogDeleteAccountMessage =>
      '탈퇴하면 모든 데이터가 사라지고\n되돌릴 수 없어요\n\n계속하려면 \"delete\"를 입력하세요';

  @override
  String get fieldDeleteAccountHint => 'delete';

  @override
  String get buttonDeleteAccount => '탈퇴';

  @override
  String get errorReportGeneric => '신고 처리 중 오류가 생겼어요';

  @override
  String get reportCategoryBait => '낚시/놀람/도배';

  @override
  String get reportCategoryAbuse => '욕설/비하';

  @override
  String get reportCategoryImpersonation => '사칭/사기';

  @override
  String get reportCategorySpam => '광고/스팸';

  @override
  String get reportCategoryExploit => '부정 행위/버그 악용';

  @override
  String get reportCategoryTeamSabotage => '팀 사기 저하';

  @override
  String get reportCategoryOther => '기타(직접 작성)';

  @override
  String get errorNicknameCheckUnexpected => '닉네임 확인 중 예기치 않은 오류가 생겼어요';

  @override
  String get errorNicknameUpdateUnexpected => '닉네임 변경 중 예기치 않은 오류가 생겼어요';

  @override
  String get errorUserInfoFetch => '사용자 정보 조회 중 오류가 생겼어요';

  @override
  String get errorDeleteAccountUnexpected => '회원 탈퇴 중 예기치 않은 오류가 생겼어요';

  @override
  String get errorAppleTokenRevokeFailed =>
      'Apple 계정 연결을 해제하지 못했어요. 다시 시도해 주세요';

  @override
  String get errorAgreementFetchUnexpected => '약관 동의 상태 조회 중 예기치 않은 오류가 생겼어요';

  @override
  String get errorAgreementSaveUnexpected => '약관 동의 저장 중 예기치 않은 오류가 생겼어요';

  @override
  String get errorGamePushFetchUnexpected => '게임 푸시 알림 동의 조회 중 예기치 않은 오류가 생겼어요';

  @override
  String get errorGamePushUpdateUnexpected =>
      '게임 푸시 알림 동의 업데이트 중 예기치 않은 오류가 생겼어요';

  @override
  String get errorCommunityPushFetchUnexpected =>
      '커뮤니티 푸시 알림 동의 조회 중 예기치 않은 오류가 생겼어요';

  @override
  String get errorCommunityPushUpdateUnexpected => '커뮤니티 알림 설정을 변경하지 못했어요';

  @override
  String get errorAuthTokenMissing => '로그인 정보를 확인할 수 없어요. 다시 로그인해주세요';

  @override
  String get errorServerUnreachable => '서버에 연결할 수 없어요. 잠시 후 다시 시도해주세요';

  @override
  String get errorAuthExpired => '인증이 만료됐어요. 재로그인이 필요해요';

  @override
  String get errorNoticesLoadGeneric => '공지사항을 불러오는 중 오류가 생겼어요';

  @override
  String get errorCommunityPostsLoadGeneric => '모집글을 불러오는 중 오류가 생겼어요';

  @override
  String get errorCommunityPostsLoadFailed => '모집글을 불러오지 못했어요';

  @override
  String get errorCommunityPostUpdateGeneric => '모집글을 수정하는 중 오류가 생겼어요';

  @override
  String get errorCommunityPostDeleteGeneric => '모집글을 삭제하는 중 오류가 생겼어요';

  @override
  String get errorCommunityPostStatusGeneric => '모집 상태를 바꾸는 중 오류가 생겼어요';

  @override
  String get errorCommunityPostCreateGeneric => '모집글을 등록하는 중 오류가 생겼어요';

  @override
  String get errorCommunityCommentsLoadGeneric => '댓글을 불러오는 중 오류가 생겼어요';

  @override
  String get errorCommunityCommentCreateGeneric => '댓글을 남기는 중 오류가 생겼어요';

  @override
  String get errorCommunityCommentDeleteGeneric => '댓글을 삭제하는 중 오류가 생겼어요';

  @override
  String get errorCommunityReactionGeneric => '요청을 처리하지 못했어요. 잠시 후 다시 시도해주세요';

  @override
  String get errorCommunityScrapsLoadGeneric =>
      '스크랩 목록을 불러오지 못했어요. 잠시 후 다시 시도해주세요';

  @override
  String get errorCommunityNotificationsLoadGeneric =>
      '알림 목록을 불러오지 못했어요. 잠시 후 다시 시도해주세요';

  @override
  String get errorCommunityNotificationUnreadCountLoadGeneric =>
      '안 읽은 알림 개수를 불러오지 못했어요';

  @override
  String get errorCommunityNotificationReadGeneric => '알림 읽음 처리에 실패했어요';

  @override
  String get errorCommunityPostNotificationUpdateGeneric =>
      '이 글의 알림 설정을 변경하지 못했어요';

  @override
  String get errorCommunityCommentNotificationUpdateGeneric =>
      '대댓글 알림 설정을 변경하지 못했어요';

  @override
  String get errorCommunityAddressLoadGeneric => '주소를 불러오는 중 오류가 생겼어요';

  @override
  String get errorNoticeLoadFailed => '공지사항을 불러오지 못했어요';

  @override
  String get pageNoticesTitle => '공지사항';

  @override
  String get pageNoticesEmpty => '등록된 공지사항이 없어요';

  @override
  String get noticeCategoryAll => '전체';

  @override
  String get noticeCategoryNotice => '공지';

  @override
  String get noticeCategoryMaintenance => '점검';

  @override
  String get noticeCategoryEvent => '이벤트';

  @override
  String get noticeCategoryUpdate => '업데이트';

  @override
  String get noticeTranslationFallback => '아직 번역 준비 중이라 원문 그대로 보여드려요';

  @override
  String get errorAreaLoadFailed => '구역 정보를 불러오지 못했어요';

  @override
  String get pageNotFoundTitle => '페이지를 찾을 수 없어요';

  @override
  String get pageNotFoundMessage => '요청하신 페이지가 없어요';

  @override
  String pageNotFoundPath(String path) {
    return '경로: $path';
  }

  @override
  String get buttonLogout => '로그아웃';

  @override
  String get errorBugReportFailed => '버그 제보 처리 중 오류가 생겼어요';

  @override
  String gameEventStartTime(int minutes) {
    return '제한 시간은 $minutes분이에요';
  }

  @override
  String get gameEventStartReady => '잠시 후 게임이 시작돼요.  모든 플레이어는 준비하세요!';

  @override
  String get gameEventStartReportTip =>
      '게임 중 채팅을 길게 누르면 불편한 유저를 신고하고 차단할 수 있어요';

  @override
  String get gameEventStartGo => '게임 시작!  행운을 빌어요!';

  @override
  String get gameEventPoliceMove => '경찰 출동!  도둑은 도망치세요!';

  @override
  String get gameEventPoliceMoveTag => '술래 이동 시작!  도망자는 숨으세요!';

  @override
  String get gameEventLocationReveal => '현재 도둑의 위치가 공개돼요!';

  @override
  String get gameEventLocationRevealTag => '도망자 위치 공개!';

  @override
  String gameEventArrestNotice(String policeNickname, String robberNickname) {
    return '@icon_police [$policeNickname]님이 @icon_robber [$robberNickname]님을 체포했어요!';
  }

  @override
  String gameEventArrestNoticeTag(
    String policeNickname,
    String robberNickname,
  ) {
    return '@icon_police [$policeNickname]님이 @icon_robber [$robberNickname]님을 잡았어요!';
  }

  @override
  String get gameEventEscapeNotice => '도둑이 탈옥했어요! 지금 바로 체포하세요!';

  @override
  String gameEventPlayerLeftNotice(String nickname, String teamLabel) {
    return '[$nickname]($teamLabel) 님이 게임에서 나갔어요';
  }

  @override
  String mapErrorLoadFailed(String mapName) {
    return '$mapName 로드 실패';
  }

  @override
  String get errorGameJoinUnexpected => '게임 입장 중 예기치 않은 오류가 생겼어요';

  @override
  String get deeplinkAlreadyInRoom => '이미 참여 중인 방이 있어요';

  @override
  String get errorPendingInviteLoad => '대기 중인 초대 코드를 불러오지 못했어요';

  @override
  String get errorPendingInviteSave => '초대 코드 저장에 실패했어요';

  @override
  String get errorPendingInviteClear => '초대 코드 삭제에 실패했어요';

  @override
  String shareInviteMessage(String inviteCode) {
    return '친구가 경찰과도둑 방에 초대했어요! 초대 코드 $inviteCode';
  }

  @override
  String shareInviteMessageTag(String inviteCode) {
    return '친구가 술래잡기 방에 초대했어요! 초대 코드 $inviteCode';
  }

  @override
  String get errorCodeMissingRequestPart => '요청에 필요한 파트가 누락됐어요';

  @override
  String get errorCodeInvalidRequestBody => '요청 본문의 형식이 잘못됐어요';

  @override
  String get errorCodeInvalidQueryParameter => '쿼리 파라미터의 형식이 잘못됐어요';

  @override
  String get errorCodeQueryParameterTypeMismatch => '요청 파라미터의 타입이 잘못됐어요';

  @override
  String get errorCodeInvalidInputValue => '입력값이 조건에 맞지 않아요';

  @override
  String get errorCodeAddressNotFound => '주소를 찾을 수 없는 곳이에요. 다른 곳을 골라주세요';

  @override
  String get errorCodeInvalidDestination => '잘못된 연결 경로예요';

  @override
  String get errorCodeUnsupportedMediaType => '지원하지 않는 형식이에요';

  @override
  String get errorCodeMethodNotAllowed => '허용되지 않은 요청이에요';

  @override
  String get errorCodeEndpointNotFound => '요청 경로를 찾을 수 없어요';

  @override
  String get errorCodeInvalidSocketSession => '세션 정보를 찾을 수 없어요. 다시 연결해주세요';

  @override
  String get errorCodeUnauthorizedSubscription => '해당 팀 전용 채널을 구독할 권한이 없어요';

  @override
  String get errorCodeInternalServerError => '일시적인 오류가 생겼어요. 잠시 후 다시 시도해주세요';

  @override
  String get errorCodeLockTimeout => '요청이 몰려 처리하지 못했어요. 잠시 후 다시 시도해주세요';

  @override
  String get errorCodeFirebaseInitError => '일시적인 오류가 생겼어요. 잠시 후 다시 시도해주세요';

  @override
  String get errorCodeFirebaseConfigNotFound => '일시적인 오류가 생겼어요. 잠시 후 다시 시도해주세요';

  @override
  String get errorCodeEncryptionFailed => '일시적인 오류가 생겼어요. 잠시 후 다시 시도해주세요';

  @override
  String get errorCodeDecryptionFailed => '일시적인 오류가 생겼어요. 잠시 후 다시 시도해주세요';

  @override
  String get errorCodeInvalidEncryptionKey => '일시적인 오류가 생겼어요. 잠시 후 다시 시도해주세요';

  @override
  String get errorCodeSocialLoginFailed => '소셜 로그인에 실패했어요';

  @override
  String get errorCodeAccessTokenExpired => '인증 정보가 만료됐어요';

  @override
  String get errorCodeRefreshTokenExpired => '로그인이 만료됐어요. 다시 로그인해주세요';

  @override
  String get errorCodeInvalidToken => '인증 정보가 올바르지 않아요. 다시 로그인해주세요';

  @override
  String get errorCodeUnauthenticatedRequest => '로그인이 필요해요';

  @override
  String get errorCodeExpiredFirebaseToken => '인증이 만료됐어요. 다시 시도해주세요';

  @override
  String get errorCodeInvalidFirebaseToken => '인증에 실패했어요. 다시 시도해주세요';

  @override
  String get errorCodeUnsupportedSocialType => '지원하지 않는 소셜 로그인 방식이에요';

  @override
  String get errorCodeForbiddenAdminOnly => '관리자 권한이 필요해요';

  @override
  String get errorCodeNicknameGenerationFailed => '회원가입에 실패했어요. 잠시 후 다시 시도해주세요';

  @override
  String get errorCodeFirebaseServerError => '일시적인 오류가 생겼어요. 잠시 후 다시 시도해주세요';

  @override
  String get errorCodeUserNotFound => '해당 유저를 찾을 수 없어요';

  @override
  String get errorCodeDuplicatedNickname => '이미 사용 중인 닉네임이에요. 다른 닉네임을 선택해주세요';

  @override
  String get errorCodeCannotWithdraw => '진행 중인 게임 세션이 있어 탈퇴할 수 없어요';

  @override
  String get errorCodeRequiredTermsNotAgreed => '필수 약관은 모두 동의해야 해요';

  @override
  String get errorCodeGameNotFound => '요청하신 게임 정보가 존재하지 않아요';

  @override
  String get errorCodeGameNotInProgress => '게임이 진행 중인 상태가 아니에요';

  @override
  String get errorCodeRadioNotAllowedInEventGame => '이벤트 게임에서는 무전을 쓸 수 없어요';

  @override
  String get errorCodeRadioDisabledInGame => '이 방은 무전을 쓰지 않아요';

  @override
  String get errorCodeOnlyPoliceCanUseRadio => '무전은 경찰만 쓸 수 있어요';

  @override
  String get errorCodeOnlyPoliceCanUseRadioTag => '무전은 술래만 쓸 수 있어요';

  @override
  String get errorCodeRadioPoliceWaitingTime => '경찰이 출동한 뒤에 쓸 수 있어요';

  @override
  String get errorCodeRadioPoliceWaitingTimeTag => '술래가 움직이기 시작한 뒤에 쓸 수 있어요';

  @override
  String get errorCodeRadioServerBusy => '지금 무전 사용자가 많아요\n혼잡이 풀리면 자동으로 연결돼요';

  @override
  String get errorCodeGameNotActive => '대기 중이거나 진행 중인 게임에서만 조회할 수 있어요';

  @override
  String get errorCodeGameNotWaiting => '대기 중인 게임에서만 설정을 변경할 수 있어요';

  @override
  String get errorCodeInvalidLocationInterval => '위치 공개 주기는 라운드 시간보다 짧아야 해요';

  @override
  String get errorCodeInvalidPoliceWaitTime => '경찰 대기 시간은 라운드 시간보다 짧아야 해요';

  @override
  String get errorCodeInvalidPoliceWaitTimeTag => '술래 대기 시간은 라운드 시간보다 짧아야 해요';

  @override
  String get errorCodeInviteCodeGenerationFailed =>
      '초대 코드 생성에 실패했어요. 잠시 후 다시 시도해주세요';

  @override
  String get errorCodeInvalidJailRadius =>
      '감옥의 반지름이 플레이그라운드의 반지름보다 크거나 같을 수 없어요';

  @override
  String get errorCodeJailOutsidePlayground => '감옥은 플레이그라운드 내부에 완전히 포함되어야 해요';

  @override
  String get errorCodeGameAreaNotFound => '해당 게임 구역을 찾을 수 없어요';

  @override
  String get errorCodeAlreadyParticipating => '이미 해당 게임에 참가하고 있어요';

  @override
  String get errorCodeGameAlreadyStarted => '이미 시작된 게임에는 참여할 수 없어요';

  @override
  String get errorCodeGameFull => '게임에 참가할 수 있는 최대 인원을 초과했어요';

  @override
  String get errorCodeInvalidInviteCode => '입력하신 초대 코드가 유효하지 않아요';

  @override
  String get errorCodeParticipantNotFound => '해당 게임에 참가하지 않은 사용자예요';

  @override
  String get errorCodeNotAParticipant => '해당 게임의 참가자가 아니에요';

  @override
  String get errorCodeCannotLeaveDuringGame => '게임이 시작된 이후에는 방을 나갈 수 없어요';

  @override
  String get errorCodeLobbyActionNotAllowed => '게임이 시작된 이후에는 로비 상태를 변경할 수 없어요';

  @override
  String get errorCodeNotHost => '방장만 할 수 있어요';

  @override
  String get errorCodeInvalidTeamComposition =>
      '게임을 시작하려면 경찰과 도둑 팀에 각각 최소 1명 이상의 참가자가 필요해요';

  @override
  String get errorCodeInvalidTeamCompositionTag =>
      '게임을 시작하려면 술래와 도망자 팀에 각각 최소 1명 이상의 참가자가 필요해요';

  @override
  String get errorCodeNotRobberTeam => '도둑 팀만 위치를 전송할 수 있어요';

  @override
  String get errorCodeNotRobberTeamTag => '도망자 팀만 위치를 전송할 수 있어요';

  @override
  String get errorCodeParticipantGameMismatch => '경찰과 도둑이 서로 다른 게임에 참여하고 있어요';

  @override
  String get errorCodeParticipantGameMismatchTag =>
      '술래와 도망자가 서로 다른 게임에 참여하고 있어요';

  @override
  String get errorCodeOnlyPoliceCanArrest => '경찰 팀만 도둑을 체포할 수 있어요';

  @override
  String get errorCodeOnlyPoliceCanArrestTag => '술래 팀만 도망자를 잡을 수 있어요';

  @override
  String get errorCodeOnlyRobberCanBeArrested => '도둑 팀만 체포될 수 있어요';

  @override
  String get errorCodeOnlyRobberCanBeArrestedTag => '도망자 팀만 잡힐 수 있어요';

  @override
  String get errorCodeOnlyRobberCanEscape => '도둑 팀만 탈옥할 수 있어요';

  @override
  String get errorCodeAlreadyArrested => '이미 수감된 도둑이에요';

  @override
  String get errorCodeAlreadyArrestedTag => '이미 잡힌 도망자예요';

  @override
  String get errorCodeNotJailed => '수감된 상태에서만 탈옥할 수 있어요';

  @override
  String get errorCodeShrinkRequiresCircleArea => '구역 축소는 원형 구역에서만 쓸 수 있어요';

  @override
  String get errorCodeInvalidShrinkFinalRadius =>
      '구역 축소 반경이 맞지 않아요. 구역을 다시 확인해 주세요';

  @override
  String get errorCodeForceArrestNotAllowedInEventGame => '이벤트 게임에서는 쓸 수 없어요';

  @override
  String get errorCodeEscapeNotAllowedInMode => '이 게임 모드에서는 탈옥할 수 없어요';

  @override
  String get errorCodeEventGameNotSupportedInMode =>
      '이 게임 모드는 이벤트 게임으로 만들 수 없어요';

  @override
  String get errorCodeJailAreaRequired => '이 게임 모드는 감옥 구역을 정해야 해요';

  @override
  String get errorCodeJailAreaNotAllowed => '이 게임 모드에는 감옥 구역이 없어요';

  @override
  String get errorCodeWithdrawalUserNotFound => '가입되지 않은 계정이에요';

  @override
  String get shrinkAutoOffSnackbar => '구역이 작아져서 구역 축소를 껐어요';

  @override
  String get shrinkTitle => '구역 축소';

  @override
  String get shrinkDescOff => '구역이 점점 줄어들어요';

  @override
  String shrinkDescOn(String start, String end) {
    return '$start → $end까지 줄어요';
  }

  @override
  String get shrinkLockTooSmall => '구역이 작아서 쓸 수 없어요';

  @override
  String get shrinkLockNotCircle => '원형 구역에서만 쓸 수 있어요';

  @override
  String get shrinkPinHint => '핀으로 그리면 구역 축소를 쓸 수 없어요';

  @override
  String get radioCardDesc => '버튼을 길게 누르는 동안 말해요';

  @override
  String get radioBetaChip => 'Beta';

  @override
  String gameShrinkNotice(int stage) {
    return '구역이 줄었어요 ($stage/4)';
  }

  @override
  String gameRevealShrinkCountdown(String reveal, String shrink) {
    return '위치 공개 $reveal | 구역 축소 $shrink';
  }

  @override
  String get gameShrinkFinalNotice => '마지막 구역이에요. 더 줄어들지 않아요';

  @override
  String get pingOutsideShrunkZone => '줄어든 구역 밖에는 핑을 찍을 수 없어요';

  @override
  String zoneWarnStatus(int count, int max, String formatted) {
    return '경고 $count/$max · 다음 경고까지 $formatted';
  }

  @override
  String gameEventForcedArrestNotice(String robberNickname) {
    return '[$robberNickname]님이 구역 밖에 오래 있어서 잡혔어요!';
  }

  @override
  String get errorCodePoliceWaitingTime => '경찰은 대기 시간 동안 도둑을 체포할 수 없어요';

  @override
  String get errorCodePoliceWaitingTimeTag => '술래는 대기 시간 동안 도망자를 잡을 수 없어요';

  @override
  String get errorCodeCannotKickYourself => '방장은 자기 자신을 강퇴할 수 없어요';

  @override
  String get errorCodeNoticeNotFound => '해당 공지사항을 찾을 수 없어요';

  @override
  String get errorCodeNoticeTranslationInvalid => '공지 번역 정보가 올바르지 않아요';

  @override
  String get errorCodeGameResultNotFound => '해당 게임 결과를 찾을 수 없어요';

  @override
  String get errorCodeEtcReasonRequired => '신고 유형이 기타일 때 사유를 입력해야 해요';

  @override
  String get errorCodeSelfReport => '본인을 신고할 수 없어요';

  @override
  String get errorCodeDuplicateReport => '해당 게임에서 이미 신고한 사용자예요';

  @override
  String get errorCodeReportNotFound => '해당 신고 내역이 존재하지 않아요';

  @override
  String get errorCodeChatMessageNotFound => '해당 메시지를 찾을 수 없어요';

  @override
  String get errorCodeReportTargetNotFound => '해당 게임에 존재하지 않는 참가자예요';

  @override
  String get errorCodeInvalidMeetingDate => '모임 시간은 지금 이후로 골라주세요';

  @override
  String get errorCodeCommentNotFound => '이미 삭제된 댓글이에요';

  @override
  String get errorCodeForbiddenNotCommentAuthor => '내가 쓴 댓글만 지울 수 있어요';

  @override
  String get errorCodeReplyTargetGone => '대댓글을 달려던 댓글이 사라졌어요. 새로고침 후 다시 시도해주세요';

  @override
  String get errorCodeInvalidCommentDepth => '대댓글에는 대댓글을 달 수 없어요';

  @override
  String get errorCodePostNotFound => '이미 삭제된 모집글이에요';

  @override
  String get errorCodeForbiddenNotAuthor => '방장만 수정하거나 삭제할 수 있어요';

  @override
  String get errorCodeCountryNotSpecified =>
      '국가를 확인할 수 없는 곳이에요. 다른 곳에서 다시 시도해주세요';

  @override
  String get errorCodeAddressLookupFailed => '주소 조회에 실패했어요. 잠시 후 다시 시도해주세요';

  @override
  String get errorCodeRecruitmentClosed => '이미 마감된 모집글이에요';

  @override
  String get errorCodeUnsupportedListScope => '지원하지 않는 목록 범위예요';

  @override
  String get errorCodeUnsupportedListSort => '지원하지 않는 정렬 방식이에요';

  @override
  String get errorCodeAlreadyJoined => '이미 참여한 채팅방이에요';

  @override
  String get errorCodeAuthorCannotLeave => '방장은 채팅방을 나갈 수 없어요';

  @override
  String get errorCodeChatRoomFull => '채팅방 정원이 가득 찼어요';

  @override
  String get errorCodeJoinedChatRoomLimitExceeded =>
      '참여할 수 있는 채팅방 수를 초과했어요. 다른 채팅방을 나간 뒤 다시 시도해주세요';

  @override
  String get errorCodeNotAChatMember => '해당 채팅방의 참여자가 아니에요';

  @override
  String get errorCodeForbiddenNotChatHost => '방장만 참여자를 강퇴할 수 있어요';

  @override
  String get errorCodeChatMemberNotFound => '이미 채팅방을 나간 참여자예요';

  @override
  String get errorCodeForbiddenNotChatPinHost => '방장만 공지를 등록하거나 수정할 수 있어요';

  @override
  String get errorCodeChatPinNotFound => '등록된 공지가 없어요';

  @override
  String get errorCommunityChatNoticeLoadGeneric =>
      '공지를 불러오지 못했어요. 잠시 후 다시 시도해주세요';

  @override
  String get errorCommunityChatNoticeSaveGeneric =>
      '공지를 저장하지 못했어요. 잠시 후 다시 시도해주세요';

  @override
  String get errorCommunityChatNoticeDeleteGeneric =>
      '공지를 삭제하지 못했어요. 잠시 후 다시 시도해주세요';

  @override
  String get errorCodeConflictingCountryFilter => '국가 조건이 서로 충돌해요';

  @override
  String get errorCodeReactionAlreadyApplied => '이미 반영된 상태예요';

  @override
  String get pingFound => '발견';

  @override
  String get pingSuspect => '의심';

  @override
  String get pingCooldownNotice => '잠시 후 다시 시도해주세요';

  @override
  String pingChatFoundRobber(String cell) {
    return '$cell에서 도둑을 봤어요';
  }

  @override
  String pingChatFoundRobberTag(String cell) {
    return '$cell에서 도망자를 봤어요';
  }

  @override
  String pingChatSuspectRobber(String cell) {
    return '$cell에 도둑이 있는 것 같아요';
  }

  @override
  String pingChatSuspectRobberTag(String cell) {
    return '$cell에 도망자가 있는 것 같아요';
  }

  @override
  String pingChatFoundCops(String cell) {
    return '$cell에서 경찰을 봤어요';
  }

  @override
  String pingChatFoundCopsTag(String cell) {
    return '$cell에서 술래를 봤어요';
  }

  @override
  String pingChatSuspectCops(String cell) {
    return '$cell에 경찰이 있는 것 같아요';
  }

  @override
  String pingChatSuspectCopsTag(String cell) {
    return '$cell에 술래가 있는 것 같아요';
  }

  @override
  String get gameLeaveConfirmTitle => '게임에서 나갈까요?';

  @override
  String get gameLeaveConfirmMessage => '진행 중인 게임에서 나가게 돼요';

  @override
  String get gameLeaveFailedMessage => '퇴장하지 못했어요. 잠시 후 다시 시도해주세요';

  @override
  String get gameEventArrestSuccessTitle => '운영진 검거';

  @override
  String gameEventArrestSuccessMessage(String nickname) {
    return '$nickname 검거 성공';
  }

  @override
  String get gameEventArrestSuccessConfirm => '확인';

  @override
  String get errorEventArrestRequestFailed => '체포 요청 전송에 실패했어요. 다시 시도해 주세요';

  @override
  String get errorEventArrestRequestFailedTag => '잡기 요청 전송에 실패했어요. 다시 시도해 주세요';

  @override
  String get gameEventResultTitle => '수사 종료';

  @override
  String get gameEventProgressTitle => '검거 현황';

  @override
  String gameEventResultArrestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '운영진 $count명 검거',
    );
    return '$_temp0';
  }

  @override
  String get onboardingCommunityTitle => '같이 할 사람도 여기서 구해요';

  @override
  String get onboardingCommunityBody =>
      '동네에서 함께 뛸 사람을 커뮤니티에서 찾아보세요. 장소와 시간을 보고 바로 참여할 수 있어요';

  @override
  String get buttonSkip => '건너뛰기';

  @override
  String get settingsGuideAppIntro => '앱 소개 다시 보기';

  @override
  String get onboardingStartButton => '시작하기';

  @override
  String get refreshLoadingLabel => '불러오는 중이에요';

  @override
  String get gameMenuOpen => '메뉴 열기';

  @override
  String get gameMenuClose => '메뉴 닫기';

  @override
  String get gameMenuGrid => '좌표';

  @override
  String get gameMenuSatellite => '위성';

  @override
  String get gameMenuParticipants => '참가자';

  @override
  String get gameMenuArrest => '체포';

  @override
  String get gameMenuArrestTag => '잡기';

  @override
  String get gameMenuMyQr => '내 QR';

  @override
  String get gameMenuEvidence => '증거보드';

  @override
  String get tutorialZoneTitle => '우리 동네가 플레이그라운드예요';

  @override
  String get tutorialZoneBody => '구역 안에서 진짜로 뛰어요';

  @override
  String get tutorialMapTitle => '게임 중 지도는 이렇게 보여요';

  @override
  String get tutorialMapBodyClassic => '도둑의 실제 위치가 주기마다 표시돼요';

  @override
  String get tutorialMapBodyTag => '도망자의 실제 위치가 주기마다 표시돼요';

  @override
  String get tutorialChaseTitleClassic => '경찰은 잡고, 도둑은 도망쳐요';

  @override
  String get tutorialChaseBodyClassic => '경찰은 도둑을 쫓아가 실제로 터치해요';

  @override
  String get tutorialChaseTitleTag => '술래는 잡고, 도망자는 숨어요';

  @override
  String get tutorialChaseBodyTag => '술래가 쫓아가 QR을 스캔하면 잡혀요';

  @override
  String get tutorialShowQrTitle => '터치되면 QR을 보여줘요';

  @override
  String get tutorialShowQrTitleTag => '술래가 오면 QR을 보여줘요';

  @override
  String get tutorialShowQrBody => '도둑은 메뉴에서 내 QR을 눌러요';

  @override
  String get tutorialShowQrBodyTag => '도망자는 메뉴에서 내 QR을 눌러요';

  @override
  String get tutorialScanTitle => 'QR을 찍으면 체포돼요';

  @override
  String get tutorialScanTitleTag => 'QR을 찍으면 잡혀요';

  @override
  String get tutorialScanBody => '경찰이 도둑의 QR을 스캔하면 체포돼요';

  @override
  String get tutorialScanBodyTag => '술래가 도망자의 QR을 스캔하면 잡혀요';

  @override
  String get tutorialJailTitle => '잡히면 감옥으로 가요';

  @override
  String get tutorialJailBody => '잡힌 도둑은 감옥으로 이동해야 해요';

  @override
  String get tutorialRescueTitle => '동료가 터치하면 풀려나요';

  @override
  String get tutorialRescueBody => '잡힌 도둑은 다른 도둑이 터치해야 탈옥할 수 있어요';

  @override
  String get tutorialEscapeTitle => '감옥을 나가면 탈옥해요';

  @override
  String get tutorialEscapeBody =>
      '3초 동안 감옥 밖에 있으면 자동 탈옥!\n안 되면 탈옥 버튼으로 직접 탈옥해요';

  @override
  String get tutorialOutTitle => '잡히면 바로 끝이에요';

  @override
  String get tutorialOutBody => '감옥은 없어요. 마지막 한 명까지 잡으면 술래가 이겨요';

  @override
  String get tutorialShrinkTitle => '구역이 점점 좁아지기도 해요';

  @override
  String get tutorialShrinkBodyClassic =>
      '방을 만들 때 방장이 선택할 수 있어요\n구역 밖에 있으면 경고 후 자동으로 체포돼요';

  @override
  String get tutorialShrinkBodyTag =>
      '방을 만들 때 방장이 선택할 수 있어요\n구역 밖에 있으면 경고 후 자동으로 잡혀요';

  @override
  String get tutorialRadioTitle => '경찰만 무전기를 쓸 수 있어요';

  @override
  String get tutorialRadioTitleTag => '술래만 무전기를 쓸 수 있어요';

  @override
  String get tutorialRadioBody => '버튼을 길게 누르는 동안 말해요\n한 번에 한 명만 말할 수 있어요';

  @override
  String get tutorialRadioSampleName => '의민';

  @override
  String get tutorialGridTitle => '좌표로 위치를 알려요';

  @override
  String get tutorialGridBody => '메뉴에서 좌표를 켜고 지도를 길게 누르면\n칸 이름이 팀 채팅으로도 가요';

  @override
  String get tutorialFinishTitle => '이제 시작하러 가볼까요?';

  @override
  String get tutorialCalloutTouch => '터치!';

  @override
  String get tutorialCalloutArrest => '체포!';

  @override
  String get tutorialCalloutArrestTag => '잡았다!';

  @override
  String get tutorialDrawTitle => '게임을 시작할 때\n좀비를 무작위로 뽑아요';

  @override
  String get tutorialDrawBody => '방장은 몇 명인지만 정해요';

  @override
  String get tutorialSightTitle => '감염이 늘수록 시야가 바뀌어요';

  @override
  String get tutorialSightBody => '처음엔 좀비가 넓게 봐요\n감염이 늘면 생존자가 넓게 봐요';

  @override
  String get tutorialWinTitle => '한 명이라도 살아남으면\n생존자가 이겨요';

  @override
  String get tutorialWinBody => '모두 감염되면 좀비가 이겨요';

  @override
  String get tutorialVisionTitle => '상대는 내 시야에 들어와야 보여요';

  @override
  String get tutorialVisionBody => '상대 위치는 정해진 시간마다 보여요\n같은 편은 항상 보여요';

  @override
  String get tutorialChaseTitleZombie => '좀비는 잡고, 생존자는 도망쳐요';

  @override
  String get tutorialChaseBodyZombie => '좀비가 쫓아가 QR을 스캔하면 감염돼요';

  @override
  String get tutorialShowQrTitleZombie => '좀비가 오면 QR을 보여줘요';

  @override
  String get tutorialShowQrBodyZombie => '생존자는 메뉴에서 내 QR을 눌러요';

  @override
  String get tutorialScanTitleZombie => 'QR을 찍으면 감염돼요';

  @override
  String get tutorialScanBodyZombie => '좀비가 생존자의 QR을 스캔하면 감염돼요';

  @override
  String get tutorialInfectTitle => '감염되면 바로 좀비가 돼요';

  @override
  String get tutorialInfectBody => '감옥에 가지 않고\n바로 남은 생존자를 쫓아요';

  @override
  String get tutorialShrinkBodyZombie =>
      '방을 만들 때 방장이 고를 수 있어요\n구역 밖에 오래 있으면 경고를 받은 뒤 감염돼요';

  @override
  String get tutorialRadioTitleZombie => '좀비만 무전기를 쓸 수 있어요';

  @override
  String get tutorialCalloutArrestZombie => '감염!';

  @override
  String get onboardingRunTitle => '밖에서 진짜로 뛰는 게임이에요';

  @override
  String get onboardingRunBody => '우리 동네가 플레이그라운드가 돼요';

  @override
  String get onboardingPickTitle => '뛸 구역은 직접 정해요';

  @override
  String get onboardingPickBody => '방을 만들 때 지도에서 구역을 골라요';

  @override
  String get onboardingFriendsTitle => '초대 코드로 친구를 불러요';

  @override
  String get onboardingFriendsBody => '코드나 QR을 공유하면 같은 방에 들어와요';

  @override
  String get onboardingGuideTitle => '앱이 게임을 진행해요';

  @override
  String get onboardingGuideBody => '남은 시간도, 구역 이탈도 앱이 알려줘요';

  @override
  String get onboardingRecordTitle => '달린 기록도 남아요';

  @override
  String get onboardingRecordBody => '게임이 끝나면 이동 경로와 거리를 볼 수 있어요';

  @override
  String radioSpeaking(String nickname) {
    return '$nickname 무전 중';
  }

  @override
  String get radioSpeakerFallback => '경찰';

  @override
  String get radioSpeakerFallbackTag => '술래';

  @override
  String get dialogMicPermissionTitle => '마이크 권한 필요';

  @override
  String get dialogMicPermissionMessage =>
      '무전으로 말하려면 마이크 권한이 필요해요\n설정에서 마이크 권한을 허용해주세요';

  @override
  String get radioConnected => '무전이 연결됐어요';

  @override
  String get errorCodeInvalidStartChaserCount =>
      '시작 좀비는 1명부터 참가자 수보다 적게 정할 수 있어요';

  @override
  String get errorCodeTooManyStartChasers => '참가자가 좀비 수보다 많아야 시작할 수 있어요';

  @override
  String get errorCodeTeamChangeNotAllowedInMode =>
      '이 모드는 게임을 시작할 때 팀을 무작위로 정해요';

  @override
  String get errorCodeChatNotAllowedInMode => '이 모드는 채팅 없이 진행해요';

  @override
  String get errorCodeInvalidPoliceWaitTimeZombie =>
      '좀비 대기 시간은 라운드 시간보다 짧게 정할 수 있어요';

  @override
  String get errorCodeInvalidTeamCompositionZombie =>
      '게임을 시작하려면 참가자가 2명 이상 필요해요';

  @override
  String get errorCodeInvalidTeamCompositionWanted =>
      '게임을 시작하려면 참가자가 4명 이상 필요해요';

  @override
  String get errorCodeParticipantGameMismatchZombie =>
      '좀비와 생존자가 서로 다른 게임에 참여하고 있어요';

  @override
  String get errorCodeOnlyPoliceCanArrestZombie => '좀비만 생존자를 감염시킬 수 있어요';

  @override
  String get errorCodeOnlyRobberCanBeArrestedZombie => '생존자의 QR만 스캔할 수 있어요';

  @override
  String get errorCodePoliceWaitingTimeZombie => '좀비가 출동한 뒤부터 생존자를 감염시킬 수 있어요';

  @override
  String get errorCodeOnlyPoliceCanUseRadioZombie => '무전은 좀비만 쓸 수 있어요';

  @override
  String get errorCodeRadioPoliceWaitingTimeZombie => '좀비가 움직이기 시작한 뒤에 쓸 수 있어요';

  @override
  String get modeCardZombieDescription => '잡히면 좀비가 되어 함께 쫓아요';

  @override
  String get modeCardWantedDescription => '모두가 수배범 한 명을 쫓아요';

  @override
  String get modeCardWinLabel => '이기는 조건';

  @override
  String get modeCardCopsAndRobbersWin => '끝까지 한 명이라도 남으면 도둑 승리';

  @override
  String get modeCardHideAndSeekWin => '끝까지 한 명이라도 남으면 도망자 승리';

  @override
  String get modeCardZombieWin => '끝까지 한 명이라도 남으면 생존자 승리';

  @override
  String get modeCardWantedWin => '현상금을 가장 많이 모으면 1등';

  @override
  String get fieldStartZombieCount => '시작 좀비 수';

  @override
  String warnStartZombieRange(int max) {
    return '시작 좀비 수는 1명부터 $max명까지 설정할 수 있어요';
  }

  @override
  String get fieldLocationShareIntervalZombie => '위치 공유 간격';

  @override
  String get fieldPoliceDispatchTimeZombie => '좀비 시작 시간';

  @override
  String gameSettingPoliceStartDelayZombie(int minutes) {
    return '생존자 시작 후 $minutes분 뒤';
  }

  @override
  String get gameSettingPoliceStartPrefixZombie => '생존자 시작 후';

  @override
  String get gameSettingNoLocationShareWarningZombie => '위치를 공유하지 않아요!';

  @override
  String get warnPoliceWaitMinZombie => '좀비 시작 시간은 1분부터 설정할 수 있어요';

  @override
  String get lobbyZombieTitle => '좀비';

  @override
  String lobbyZombieRandomCount(int count) {
    return '시작할 때 무작위 $count명';
  }

  @override
  String get lobbyZombieWhoLabel => '누가 될까요?';

  @override
  String get lobbyParticipantsTitle => '참가자';

  @override
  String dialogStartGamePoliceCountZombie(int count) {
    return '좀비 $count명';
  }

  @override
  String dialogStartGamePoliceCountWanted(int count) {
    return '보안관 $count명';
  }

  @override
  String dialogStartGameRobberCountZombie(int count) {
    return '생존자 $count명';
  }

  @override
  String dialogStartGameRobberCountWanted(int count) {
    return '수배범 $count명';
  }

  @override
  String shareInviteMessageZombie(String inviteCode) {
    return '친구가 좀비 모드 방에 초대했어요! 초대 코드 $inviteCode';
  }

  @override
  String shareInviteMessageWanted(String inviteCode) {
    return '친구가 현상수배 모드 방에 초대했어요! 초대 코드 $inviteCode';
  }

  @override
  String get gameRulesCopGoalPrefixZombie => '좀비는 모든 생존자를 찾아서';

  @override
  String get gameRulesCopGoalSuffixZombie => '감염시키면,';

  @override
  String get gameRulesRobberGoalPrefixZombie => '\n생존자는';

  @override
  String get gameRulesLocationShareLine1Zombie => '양 팀의 위치는';

  @override
  String gameRulesLocationShareLine2Zombie(int minutes) {
    return '$minutes분마다';
  }

  @override
  String get gameRulesLocationShareLine3Zombie => '공유되고, 상대는 내 시야에 들어와야 보여요';

  @override
  String startRoleSentenceZombie(String role) {
    return '이번 판은 $role예요';
  }

  @override
  String get startTitlePoliceZombie => '생존자를 찾아\n모두 감염시켜요!';

  @override
  String get startTitlePoliceAccentZombie => '감염시켜요!';

  @override
  String get startTitleRobberZombie => '좀비를 피해\n끝까지 생존해요!';

  @override
  String get startTitleRobberAccentZombie => '생존해요!';

  @override
  String get startWaitCountdownLabelZombie => '좀비 출동까지';

  @override
  String get startWaitPoliceTitleZombie => '생존자가 달아나는 중이에요!';

  @override
  String get startWaitRobberTitleZombie => '좀비에게서 멀리 도망가요!';

  @override
  String get startMissionPoliceLabelZombie => '좀비 팀 미션';

  @override
  String get startMissionRobberLabelZombie => '생존자 팀 미션';

  @override
  String get startMissionPoliceZombie => '생존자를 찾아 QR로 모두 감염시켜요';

  @override
  String get startMissionRobberZombie => '게임이 끝날 때까지 좀비를 피해 살아남아요';

  @override
  String get startRuleQrArrestZombie => '생존자의 QR을 스캔하면 감염시켜요';

  @override
  String startRuleRobberRevealZombie(int minutes) {
    return '위치는 $minutes분마다 공개되고, 생존자는 내 시야에 들어와야 보여요';
  }

  @override
  String get startRuleQrCaughtZombie => '좀비가 내 QR을 스캔하면 감염돼요';

  @override
  String startRuleMyRevealZombie(int minutes) {
    return '위치는 $minutes분마다 공개되고, 좀비는 내 시야에 들어와야 보여요';
  }

  @override
  String get startRuleWinZombie =>
      '좀비는 모든 생존자를 감염시키면, 생존자는 한 명이라도 끝까지 살아남으면 승리해요';

  @override
  String startRuleTeamRevealZombie(int minutes) {
    return '위치는 $minutes분마다 공개되고, 상대는 내 시야에 들어와야 보여요';
  }

  @override
  String gamePoliceStartCountdownZombie(String formatted) {
    return '좀비 시작까지 $formatted';
  }

  @override
  String gameEventArrestNoticeZombie(
    String policeNickname,
    String robberNickname,
  ) {
    return '@icon_police [$policeNickname]님이 @icon_robber [$robberNickname]님을 감염시켰어요!';
  }

  @override
  String gameEventForcedArrestNoticeZombie(String robberNickname) {
    return '[$robberNickname]님이 구역 밖에 오래 있어서 감염됐어요!';
  }

  @override
  String get gameEventPoliceMoveZombie => '좀비가 움직여요! 생존자는 어서 도망가요!';

  @override
  String lockScreenRemainingRobbersZombie(int count) {
    return '남은 생존자 $count명';
  }

  @override
  String get fieldRemainingRobbersZombie => '남은 생존자';

  @override
  String get errorCannotArrestDuringWaitZombie => '좀비가 출동한 뒤부터 생존자를 감염시킬 수 있어요';

  @override
  String get qrScannerWantedRobberTitleZombie => '생존자의 QR을 스캔해요';

  @override
  String get dialogArrestConfirmTitleZombie => '이 플레이어를 감염시켰나요?';

  @override
  String get gameMenuArrestZombie => '감염';

  @override
  String get gameQrDisplayMessageZombie => '좀비에게 QR을 보여줘요';

  @override
  String get gameEventLocationRevealZombie => '모두의 위치가 보여요!';

  @override
  String gameLocationRevealCountdownZombie(String formatted) {
    return '다음 위치 공개까지 $formatted';
  }

  @override
  String get radioSpeakerFallbackZombie => '좀비';

  @override
  String get gameOverReasonAllArrestedZombie => '생존자가 모두 감염됐어요!';

  @override
  String get gameOverReasonPoliceForfeitedZombie => '좀비가 모두 나갔어요!';

  @override
  String get gameOverReasonRobberForfeitedZombie => '마지막 생존자가 나갔어요!';

  @override
  String get labelArrestCountZombie => '감염 횟수';

  @override
  String get labelMyArrestCountZombie => '내가 감염시킨 횟수';

  @override
  String get labelTeamArrestShareZombie => '팀 감염 기여도';

  @override
  String get labelPoliceTeamMvpZombie => '좀비 팀 MVP';

  @override
  String get labelRobberTeamMvpZombie => '생존자 팀 MVP';

  @override
  String get mvpRevealPoliceSubtitleZombie => '좀비 팀 최고의 활약';

  @override
  String get mvpRevealRobberSubtitleZombie => '생존자 팀 최고의 활약';

  @override
  String get startAlarmTapeTopZombie => '감염자가 생겼어요';

  @override
  String get startAlarmTapeBottomZombie => '모두 대피해요';

  @override
  String get radioPttLabel => '무전';

  @override
  String get wantedSettingRounds => '판 수';

  @override
  String wantedSettingRoundsValue(int count) {
    return '$count판';
  }

  @override
  String get wantedSettingRoundTime => '수배 시간';

  @override
  String get wantedSettingHeadStart => '도망 시간';

  @override
  String get wantedSettingRevealInterval => '위치 공개';

  @override
  String wantedDurationSeconds(int seconds) {
    return '$seconds초';
  }

  @override
  String wantedDurationMinutesSeconds(int minutes, int seconds) {
    return '$minutes분 $seconds초';
  }

  @override
  String wantedSettingDecrease(String label) {
    return '$label 줄이기';
  }

  @override
  String wantedSettingIncrease(String label) {
    return '$label 늘리기';
  }

  @override
  String wantedSceneRound(int current, int total) {
    return '$total판 중 $current번째 판';
  }

  @override
  String get wantedSceneYou => '이번 판은 수배범이에요';

  @override
  String wantedSceneOther(String name) {
    return '이번 판 수배범은\n$name님이에요';
  }

  @override
  String wantedSceneCaught(String name) {
    return '$name님이 잡았어요';
  }

  @override
  String get wantedSceneSurvived => '수배범이 끝까지 버텼어요';

  @override
  String get wantedSceneCarried => '현상금이 이번 판으로 넘어왔어요';

  @override
  String wantedSceneBounty(int amount) {
    return '현상금 $amount';
  }

  @override
  String get wantedGraceBanner => '10초 안에 QR을 찍으면 검거돼요';

  @override
  String get wantedResultRanking => '순위';

  @override
  String get wantedResultBounty => '현상금';

  @override
  String get wantedResultRounds => '판별 결과';

  @override
  String wantedResultRank(int rank) {
    return '$rank위';
  }

  @override
  String wantedResultRoundWanted(int round) {
    return '$round번째 판 수배범';
  }

  @override
  String get wantedResultNoWinner => '현상금을 받은 사람이 없어요';

  @override
  String gameLocationRevealCountdownWanted(String formatted) {
    return '다음 수배범 위치 공개까지 $formatted';
  }

  @override
  String gamePoliceStartCountdownWanted(String formatted) {
    return '보안관 시작까지 $formatted';
  }

  @override
  String get gameEventPoliceMoveWanted => '보안관 출동!  수배범은 도망치세요!';

  @override
  String get gameEventLocationRevealWanted => '현재 수배범의 위치가 공개돼요!';

  @override
  String get errorCannotArrestDuringWaitWanted => '도망 시간에는 검거할 수 없어요';

  @override
  String get qrScannerWantedRobberTitleWanted => '수배범의 QR을 스캔하세요';

  @override
  String get errorAlreadyArrestedWanted => '이미 검거된 수배범이에요';

  @override
  String get gameQrDisplayMessageWanted => '보안관에게 QR을 보여주세요';

  @override
  String get startTitlePoliceWanted => '수배범을 찾아\n먼저 검거해요!';

  @override
  String get startTitlePoliceAccentWanted => '먼저 검거해요!';

  @override
  String get startTitleRobberWanted => '보안관을 피해\n끝까지 도망쳐요!';

  @override
  String get startTitleRobberAccentWanted => '도망쳐요!';

  @override
  String get errorCodeRadioPoliceWaitingTimeWanted => '보안관이 출동한 뒤에 쓸 수 있어요';

  @override
  String get errorCodeOnlyPoliceCanUseRadioWanted => '무전은 보안관만 쓸 수 있어요';

  @override
  String get radioSpeakerFallbackWanted => '보안관';

  @override
  String pingChatFoundRobberWanted(String cell) {
    return '$cell에서 수배범을 봤어요';
  }

  @override
  String pingChatSuspectRobberWanted(String cell) {
    return '$cell에 수배범이 있는 것 같아요';
  }

  @override
  String lockScreenRemainingRobbersWanted(int alive, int total) {
    return '남은 수배범 $alive/$total';
  }

  @override
  String get lockScreenRobbersLabelWanted => '남은 수배범';

  @override
  String get errorCodeOnlyPoliceCanArrestWanted => '보안관만 검거할 수 있어요';

  @override
  String get errorCodeOnlyRobberCanBeArrestedWanted => '수배범만 검거될 수 있어요';

  @override
  String get errorCodeParticipantGameMismatchWanted =>
      '보안관과 수배범이 서로 다른 게임에 참여하고 있어요';

  @override
  String get wantedRulesRolesTitle => '두 가지 역할';

  @override
  String get wantedRulesOne => '1명';

  @override
  String get wantedRulesEveryoneElse => '나머지 모두';

  @override
  String get wantedRulesFugitiveSummary => '먼저 도망가요\n끝까지 버티면\n현상금을 받아요';

  @override
  String get wantedRulesSheriffSummary => '기다렸다 출발해요\nQR을 먼저 찍으면\n현상금을 받아요';

  @override
  String get wantedRulesFlowTitle => '한 판은 이렇게 진행돼요';

  @override
  String get wantedRulesStep1Title => '수배범이 먼저 도망가요';

  @override
  String get wantedRulesStep1Body => '보안관은 제자리에서 기다려 주세요';

  @override
  String get wantedRulesStep2Title => '보안관이 출발해요';

  @override
  String get wantedRulesStep2Body => '정해진 간격마다\n*수배범 위치가 공개*돼요';

  @override
  String get wantedRulesStep3Title => '터치하고 QR을 찍어요';

  @override
  String get wantedRulesStep3Body =>
      '*가장 먼저 찍은 한 명*이 현상금을 받아요\n끝까지 버티면 수배범이 받아요\n시간이 끝나도 10초 동안은 찍을 수 있어요';

  @override
  String get wantedRulesStep4Title => '바로 다음 판이 시작돼요';

  @override
  String get wantedRulesStep4Body => '쉬는 시간 없이 이어져요';

  @override
  String get wantedRulesScoreSubtitle => '현상금은 모든 판이 똑같고, 이월될 때만 더해져요';

  @override
  String get wantedRulesBountyLabel => '현상금';

  @override
  String get wantedRulesBountyValue => '판마다 같아요';

  @override
  String get wantedRulesTieLabel => '모은 금액이 같으면';

  @override
  String get wantedRulesTieValue => '공동 1등';

  @override
  String get wantedRulesZoneLabel => '구역';

  @override
  String get wantedRulesZoneValue => '뒤 판으로 갈수록 좁아져요';

  @override
  String get wantedRulesZoneNote => '한 판을 하는 동안에는 구역이 줄지 않아요';

  @override
  String get wantedRulesPickTitle => '수배범은 이렇게 정해요';

  @override
  String get wantedRulesPickSubtitle => '다음 수배범은 판이 끝난 순간의 위치로 정해요';

  @override
  String get wantedRulesFirstLabel => '첫 수배범';

  @override
  String get wantedRulesFirstValue => '무작위';

  @override
  String get wantedRulesNextLabel => '다음 수배범';

  @override
  String get wantedRulesNextValue => '가장 외딴 곳에 있던 사람';

  @override
  String get wantedRulesSkipLabel => '뽑지 않는 사람';

  @override
  String get wantedRulesSkipValue => '이미 해 본 사람, 끊긴 사람';

  @override
  String get wantedRulesPickNote => '뽑을 사람이 없으면 해 본 사람 중에서 다시 뽑아요';

  @override
  String get wantedRulesContactTitle => '위치와 연락';

  @override
  String get wantedRulesContactSubtitle => '위치가 공개될 때는 수배범도 보안관 위치를 봐요';

  @override
  String get wantedRulesOpponent => '상대편 위치';

  @override
  String get wantedRulesOnReveal => '공개될 때만';

  @override
  String get wantedRulesSheriffLocations => '보안관끼리 위치';

  @override
  String get wantedRulesAlways => '항상';

  @override
  String get wantedRulesChat => '채팅';

  @override
  String get wantedRulesNotAllowed => '안 돼요';

  @override
  String get wantedRulesOff => '꺼짐';

  @override
  String get wantedRulesOn => '켜짐';

  @override
  String get wantedRulesLeaveTitle => '나가거나 연결이 끊기면';

  @override
  String get wantedRulesLeaveGame => '게임에서 나가면';

  @override
  String get wantedRulesDisconnect => '연결이 끊기면';

  @override
  String get wantedRulesOutOfZone => '구역을 벗어나면';

  @override
  String get wantedRulesMissReveal => '위치 공개를 놓치면';

  @override
  String get wantedRulesLastRound => '마지막 판이라면';

  @override
  String get wantedRulesFugitiveLeaveBody => '순위에서 빠지고, 현상금은\n다음 수배범에게 더해져요';

  @override
  String get wantedRulesFugitiveDisconnectBody =>
      '한 판에 합쳐 30초까지는 괜찮아요\n넘거나 끊긴 채 판이 끝나면 *현상금이 이월*되고\n보안관으로 이어서 해요';

  @override
  String get wantedRulesMissRevealBody => '다시 연결되자마자 공개돼요';

  @override
  String get wantedRulesLastRoundBody => '이월할 현상금은 가장 가까이 있던\n보안관이 받아요';

  @override
  String get wantedRulesSheriffLeaveBody => '*다시 들어올 수 없고* 순위에서 빠져요';

  @override
  String get wantedRulesSheriffDisconnectBody =>
      '벌은 없어요\n끊긴 동안에는 수배범으로 뽑히지 않아요';

  @override
  String get wantedRulesEveryone => '모두';

  @override
  String get wantedRulesHostLeaveTitle => '방장이 나가면';

  @override
  String get wantedRulesHostLeaveBody => '다른 사람이 방장이 돼요';

  @override
  String get wantedRulesTwoLeftTitle => '연결된 사람이 둘뿐이면';

  @override
  String get wantedRulesTwoLeftBody => '그 판까지만 하고 게임이 끝나요';

  @override
  String get wantedRulesHostTitle => '방장이 정할 수 있어요';

  @override
  String get wantedRulesHostSubtitleDefault => '굵은 글씨는 처음 값이에요';

  @override
  String get wantedRulesHostSubtitleRoom => '굵은 글씨는 이 방의 값이에요';

  @override
  String get wantedRulesRangePeople => '4~50명';

  @override
  String get wantedRulesRangeRounds => '4판~참여 인원 수';

  @override
  String get wantedRulesRangeRoundTime => '2~10분, 30초씩';

  @override
  String get wantedRulesRangeHeadStart => '30초~수배 시간의 절반';

  @override
  String get wantedRulesRangeReveal => '30초~수배 시간의 3분의 1';

  @override
  String get wantedRulesRadiusLabel => '구역 반지름';

  @override
  String get wantedRulesRangeRadius => '100m~1km';

  @override
  String get wantedRulesRangeShrink => '원형 구역만';

  @override
  String get wantedRulesNoteFirstHeadStart => '첫 판의 도망 시간은 적어도 1분이에요';

  @override
  String get wantedRulesNoteRounds => '7명보다 적으면 판 수의 처음 값은 인원수예요';

  @override
  String get wantedRulesNoteTotal => '전체 플레이 시간은 60분을 넘길 수 없어요';

  @override
  String get wantedRulesConfirm => '확인했어요';

  @override
  String wantedRulesFugitiveZoneBody(String interval, String time) {
    return '$interval마다 경고하고, 한 판에 합쳐 $time이 되면 *검거*돼요\n현상금은 똑같이 이월돼요';
  }

  @override
  String get wantedSettingsTitle => '세부 설정';

  @override
  String get wantedSettingRecommended => '추천';

  @override
  String wantedSettingRecommendedValue(String value) {
    return '추천 $value';
  }

  @override
  String get wantedSettingParticipantsHint => '4명부터 50명까지';

  @override
  String get wantedSettingRoundsHint => '사람 수까지';

  @override
  String get wantedSettingRoundTimeHint => '버티면 수배범 승리';

  @override
  String get wantedSettingHeadStartHint => '첫 판은 1분부터';

  @override
  String get wantedSettingRevealHint => '서로 보이는 간격';

  @override
  String get wantedSettingPickHint => '숫자를 누르면 고를 수 있어요';

  @override
  String get wantedSettingTotal => '다 끝나면';

  @override
  String wantedAboutMinutes(int minutes) {
    return '약 $minutes분';
  }

  @override
  String wantedTakesAboutMinutes(int minutes) {
    return '약 $minutes분 소요';
  }

  @override
  String wantedEstimateTitle(int rounds) {
    return '$rounds판이 끝나면 순위가 나와요';
  }

  @override
  String get wantedEstimateHint => '빨리 잡으면 더 일찍 끝나요';

  @override
  String get wantedBountyDesc => '모든 판의 현상금이 같아요';

  @override
  String get wantedBountyValue => '판마다 같음';

  @override
  String wantedRevealEvery(String time) {
    return '$time마다';
  }

  @override
  String get wantedShrinkDesc => '뒤 판으로 갈수록 구역이 좁아져요';

  @override
  String get wantedLobbyTitle => '첫 수배범은 누구일까요?';

  @override
  String get wantedLobbySubtitle => '한 명은 수배범, 나머지는 보안관!';

  @override
  String get lobbyHowToWinTitle => '어떻게 이기나요?';

  @override
  String get wantedLobbyHowToWin => '현상금을 가장 많이 모으면 이겨요';

  @override
  String get lobbyRulesLink => '게임 규칙 보기';

  @override
  String get wantedStayPut => '제자리에서 기다려 주세요';

  @override
  String get errorCodeInvalidWantedTimeUnit => '시간은 30초 단위로 정해 주세요';

  @override
  String get errorCodeInvalidWantedHeadStartTime =>
      '도망 시간은 수배 시간의 절반까지 정할 수 있어요';

  @override
  String get errorCodeInvalidWantedRevealInterval =>
      '위치 공개 주기는 수배 시간의 3분의 1까지 정할 수 있어요';

  @override
  String get errorCodeWantedPlayTimeExceeded =>
      '전체 플레이 시간은 60분까지예요. 판 수나 시간을 줄여 주세요';

  @override
  String get errorCodeWantedMaxParticipantsTooSmall =>
      '현상수배는 최대 인원이 4명 이상이어야 해요';

  @override
  String get errorCodeNotEnoughWantedParticipants => '현상수배는 4명부터 시작할 수 있어요';

  @override
  String wantedResultCarriedTo(String name) {
    return '가장 가까이 있던 $name님이 받았어요';
  }
}
