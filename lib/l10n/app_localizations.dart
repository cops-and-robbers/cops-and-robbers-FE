import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('ja'),
    Locale('ko'),
  ];

  /// 네이티브 광고임을 명시하는 배지
  ///
  /// In ko, this message translates to:
  /// **'광고'**
  String get nativeAdLabel;

  /// 앱 이름 (MaterialApp.title) — i18n 스모크 테스트용 첫 키
  ///
  /// In ko, this message translates to:
  /// **'경찰과도둑'**
  String get appTitle;

  /// No description provided for @dialogUpdateOptionalTitle.
  ///
  /// In ko, this message translates to:
  /// **'새 버전 안내'**
  String get dialogUpdateOptionalTitle;

  /// No description provided for @dialogUpdateOptionalMessage.
  ///
  /// In ko, this message translates to:
  /// **'더 좋아진 새 버전이 있어요\n업데이트할까요?'**
  String get dialogUpdateOptionalMessage;

  /// No description provided for @dialogUpdateOptionalConfirm.
  ///
  /// In ko, this message translates to:
  /// **'업데이트'**
  String get dialogUpdateOptionalConfirm;

  /// No description provided for @dialogUpdateOptionalCancel.
  ///
  /// In ko, this message translates to:
  /// **'나중에'**
  String get dialogUpdateOptionalCancel;

  /// No description provided for @dialogUpdateMandatoryTitle.
  ///
  /// In ko, this message translates to:
  /// **'업데이트 안내'**
  String get dialogUpdateMandatoryTitle;

  /// No description provided for @dialogUpdateMandatoryMessage.
  ///
  /// In ko, this message translates to:
  /// **'새로운 버전이 나왔어요\n업데이트할까요?'**
  String get dialogUpdateMandatoryMessage;

  /// No description provided for @dialogUpdateMandatoryConfirm.
  ///
  /// In ko, this message translates to:
  /// **'업데이트'**
  String get dialogUpdateMandatoryConfirm;

  /// No description provided for @dialogUpdateMandatoryCancel.
  ///
  /// In ko, this message translates to:
  /// **'나중에'**
  String get dialogUpdateMandatoryCancel;

  /// No description provided for @errorNetworkTimeout.
  ///
  /// In ko, this message translates to:
  /// **'서버 연결이 너무 오래 걸려요'**
  String get errorNetworkTimeout;

  /// No description provided for @errorNetworkOffline.
  ///
  /// In ko, this message translates to:
  /// **'네트워크 연결을 확인하세요'**
  String get errorNetworkOffline;

  /// No description provided for @errorServerInternal.
  ///
  /// In ko, this message translates to:
  /// **'서버에 문제가 생겼어요'**
  String get errorServerInternal;

  /// No description provided for @errorBadRequest.
  ///
  /// In ko, this message translates to:
  /// **'잘못된 요청이에요'**
  String get errorBadRequest;

  /// No description provided for @errorUnauthorized.
  ///
  /// In ko, this message translates to:
  /// **'인증에 실패했어요'**
  String get errorUnauthorized;

  /// No description provided for @errorForbidden.
  ///
  /// In ko, this message translates to:
  /// **'접근 권한이 없어요'**
  String get errorForbidden;

  /// No description provided for @errorNotFound.
  ///
  /// In ko, this message translates to:
  /// **'요청한 정보를 찾을 수 없어요'**
  String get errorNotFound;

  /// No description provided for @errorConflict.
  ///
  /// In ko, this message translates to:
  /// **'요청을 처리할 수 없어요. 잠시 후 다시 시도해주세요'**
  String get errorConflict;

  /// No description provided for @buttonConfirm.
  ///
  /// In ko, this message translates to:
  /// **'확인'**
  String get buttonConfirm;

  /// No description provided for @buttonCancel.
  ///
  /// In ko, this message translates to:
  /// **'닫기'**
  String get buttonCancel;

  /// No description provided for @dialogReconnectMessage.
  ///
  /// In ko, this message translates to:
  /// **'연결이 끊어졌어요. 재연결이 필요해요'**
  String get dialogReconnectMessage;

  /// No description provided for @dialogReconnectButtonConnecting.
  ///
  /// In ko, this message translates to:
  /// **'연결 중...'**
  String get dialogReconnectButtonConnecting;

  /// No description provided for @dialogReconnectButtonRetry.
  ///
  /// In ko, this message translates to:
  /// **'재연결'**
  String get dialogReconnectButtonRetry;

  /// No description provided for @pageForceUpdateTitle.
  ///
  /// In ko, this message translates to:
  /// **'업데이트 필요'**
  String get pageForceUpdateTitle;

  /// No description provided for @pageForceUpdateMessage.
  ///
  /// In ko, this message translates to:
  /// **'새로운 버전이 출시되었어요\n업데이트 후 이용해 주세요!'**
  String get pageForceUpdateMessage;

  /// No description provided for @pageForceUpdateButton.
  ///
  /// In ko, this message translates to:
  /// **'업데이트'**
  String get pageForceUpdateButton;

  /// No description provided for @pageMaintenanceTitle.
  ///
  /// In ko, this message translates to:
  /// **'서버 점검 중'**
  String get pageMaintenanceTitle;

  /// No description provided for @pageMaintenanceMessage.
  ///
  /// In ko, this message translates to:
  /// **'더 나은 서비스를 위해 점검 중이에요\n잠시 후 다시 접속해 주세요!'**
  String get pageMaintenanceMessage;

  /// No description provided for @pageMaintenanceWritingTitle.
  ///
  /// In ko, this message translates to:
  /// **'점검이 시작됐어요'**
  String get pageMaintenanceWritingTitle;

  /// No description provided for @pageMaintenanceWritingMessage.
  ///
  /// In ko, this message translates to:
  /// **'점검이 끝나면 다시 시도해 주세요'**
  String get pageMaintenanceWritingMessage;

  /// No description provided for @pageServerErrorTitle.
  ///
  /// In ko, this message translates to:
  /// **'서버에 문제가 생겼어요'**
  String get pageServerErrorTitle;

  /// No description provided for @pageServerErrorMessage.
  ///
  /// In ko, this message translates to:
  /// **'서버 연결이 원활하지 않아요\n잠시 후 다시 시도해 주세요!'**
  String get pageServerErrorMessage;

  /// No description provided for @buttonGoogleSignIn.
  ///
  /// In ko, this message translates to:
  /// **'Google로 계속하기'**
  String get buttonGoogleSignIn;

  /// No description provided for @buttonAppleSignIn.
  ///
  /// In ko, this message translates to:
  /// **'Apple로 계속하기'**
  String get buttonAppleSignIn;

  /// No description provided for @zoneRadiusLabel.
  ///
  /// In ko, this message translates to:
  /// **'반경'**
  String get zoneRadiusLabel;

  /// 구역 크기 — 원형 반경. 값+단위는 formatRadiusValue가 생성한다
  ///
  /// In ko, this message translates to:
  /// **'반경 {value}'**
  String zoneRadiusValue(String value);

  /// 구역 크기 — 폴리곤 면적. 값+단위는 formatAreaValue가 생성한다
  ///
  /// In ko, this message translates to:
  /// **'면적 {value}'**
  String zoneAreaValue(String value);

  /// No description provided for @areaTypeSetByDistance.
  ///
  /// In ko, this message translates to:
  /// **'거리로 설정'**
  String get areaTypeSetByDistance;

  /// No description provided for @areaTypeSetByPin.
  ///
  /// In ko, this message translates to:
  /// **'핀으로 설정'**
  String get areaTypeSetByPin;

  /// No description provided for @setupPlaygroundPinDescription.
  ///
  /// In ko, this message translates to:
  /// **'게임이 진행될 전체 구역을 선택해요'**
  String get setupPlaygroundPinDescription;

  /// No description provided for @setupPrisonPinDescription.
  ///
  /// In ko, this message translates to:
  /// **'도둑을 잡아둘 감옥 구역을 선택해요'**
  String get setupPrisonPinDescription;

  /// No description provided for @zoneAreaLabel.
  ///
  /// In ko, this message translates to:
  /// **'면적'**
  String get zoneAreaLabel;

  /// No description provided for @zoneClearAllPins.
  ///
  /// In ko, this message translates to:
  /// **'전체 해제'**
  String get zoneClearAllPins;

  /// No description provided for @zoneDrawHint.
  ///
  /// In ko, this message translates to:
  /// **'지도를 꾹 누른 채 그려 주세요'**
  String get zoneDrawHint;

  /// No description provided for @zoneDrawCrossedMessage.
  ///
  /// In ko, this message translates to:
  /// **'선이 겹치지 않게 다시 그려 주세요'**
  String get zoneDrawCrossedMessage;

  /// No description provided for @zoneVertexCrossedMessage.
  ///
  /// In ko, this message translates to:
  /// **'선이 겹치지 않는 위치로 옮겨 주세요'**
  String get zoneVertexCrossedMessage;

  /// No description provided for @errorAuthLoginCancelled.
  ///
  /// In ko, this message translates to:
  /// **'로그인이 취소됐어요'**
  String get errorAuthLoginCancelled;

  /// 설정 화면의 언어 설정 메뉴 라벨
  ///
  /// In ko, this message translates to:
  /// **'언어'**
  String get settingsLanguageLabel;

  /// 언어 설정 페이지 AppBar 제목
  ///
  /// In ko, this message translates to:
  /// **'언어 선택'**
  String get settingsLanguagePageTitle;

  /// 언어 옵션: 단말 시스템 로캘 추종
  ///
  /// In ko, this message translates to:
  /// **'시스템'**
  String get settingsLanguageOptionSystem;

  /// 언어 옵션: 한국어 — 모든 로캘에서 자국어 표기 유지
  ///
  /// In ko, this message translates to:
  /// **'한국어'**
  String get settingsLanguageOptionKorean;

  /// 언어 옵션: 영어 — 모든 로캘에서 자국어 표기 유지
  ///
  /// In ko, this message translates to:
  /// **'English'**
  String get settingsLanguageOptionEnglish;

  /// 언어 옵션: 일본어 — 모든 로캘에서 자국어 표기 유지
  ///
  /// In ko, this message translates to:
  /// **'日本語'**
  String get settingsLanguageOptionJapanese;

  /// 언어 옵션: 스페인어 — 모든 로캘에서 자국어 표기 유지
  ///
  /// In ko, this message translates to:
  /// **'Español'**
  String get settingsLanguageOptionSpanish;

  /// No description provided for @asset_loading_sub_joinRoom.
  ///
  /// In ko, this message translates to:
  /// **'지금 앱을 끄면 합류가 취소돼요. 잠시만 기다려주세요'**
  String get asset_loading_sub_joinRoom;

  /// No description provided for @asset_loading_sub_createRoom.
  ///
  /// In ko, this message translates to:
  /// **'작전 본부를 세우는 중이에요. 잠시만 기다려주세요'**
  String get asset_loading_sub_createRoom;

  /// No description provided for @asset_loading_sub_changeTeam.
  ///
  /// In ko, this message translates to:
  /// **'새 신분증을 발급하는 중이에요. 잠시만 기다려주세요'**
  String get asset_loading_sub_changeTeam;

  /// No description provided for @asset_loading_sub_startGame.
  ///
  /// In ko, this message translates to:
  /// **'곧 작전이 시작돼요. 앱을 끄지 말아주세요'**
  String get asset_loading_sub_startGame;

  /// No description provided for @asset_loading_sub_updateArea.
  ///
  /// In ko, this message translates to:
  /// **'작전 구역을 저장하는 중이에요. 잠시만 기다려주세요'**
  String get asset_loading_sub_updateArea;

  /// No description provided for @asset_loading_sub_saveSettings.
  ///
  /// In ko, this message translates to:
  /// **'설정을 저장하는 중이에요. 잠시만 기다려주세요'**
  String get asset_loading_sub_saveSettings;

  /// No description provided for @asset_loading_sub_loadProfile.
  ///
  /// In ko, this message translates to:
  /// **'요원 정보를 불러오는 중이에요. 잠시만 기다려주세요'**
  String get asset_loading_sub_loadProfile;

  /// No description provided for @asset_loading_sub_logout.
  ///
  /// In ko, this message translates to:
  /// **'안전하게 철수하는 중이에요. 잠시만 기다려주세요'**
  String get asset_loading_sub_logout;

  /// No description provided for @asset_loading_sub_deleteAccount.
  ///
  /// In ko, this message translates to:
  /// **'기록을 지우는 중이에요. 앱을 끄지 말아주세요'**
  String get asset_loading_sub_deleteAccount;

  /// No description provided for @asset_loading_sub_bugReport.
  ///
  /// In ko, this message translates to:
  /// **'제보를 접수하는 중이에요. 잠시만 기다려주세요'**
  String get asset_loading_sub_bugReport;

  /// No description provided for @asset_loading_joinRoom.
  ///
  /// In ko, this message translates to:
  /// **'잠입 준비 중...'**
  String get asset_loading_joinRoom;

  /// No description provided for @asset_loading_joinRoomJoinOperation.
  ///
  /// In ko, this message translates to:
  /// **'작전에 합류하는 중...'**
  String get asset_loading_joinRoomJoinOperation;

  /// No description provided for @asset_loading_joinRoomEnterSecretPassage.
  ///
  /// In ko, this message translates to:
  /// **'비밀 통로로 진입 중...'**
  String get asset_loading_joinRoomEnterSecretPassage;

  /// No description provided for @asset_loading_joinRoomCheckDisguise.
  ///
  /// In ko, this message translates to:
  /// **'변장 확인 중...'**
  String get asset_loading_joinRoomCheckDisguise;

  /// No description provided for @asset_loading_joinRoomCheckDeployment.
  ///
  /// In ko, this message translates to:
  /// **'작전 투입 인원 확인 중...'**
  String get asset_loading_joinRoomCheckDeployment;

  /// No description provided for @asset_loading_createRoom.
  ///
  /// In ko, this message translates to:
  /// **'작전 본부 설치 중...'**
  String get asset_loading_createRoom;

  /// No description provided for @asset_loading_createRoomPrepareHideout.
  ///
  /// In ko, this message translates to:
  /// **'비밀 아지트 준비 중...'**
  String get asset_loading_createRoomPrepareHideout;

  /// No description provided for @asset_loading_createRoomSecureArea.
  ///
  /// In ko, this message translates to:
  /// **'작전 구역 확보 중...'**
  String get asset_loading_createRoomSecureArea;

  /// No description provided for @asset_loading_createRoomUnfoldMap.
  ///
  /// In ko, this message translates to:
  /// **'비밀 지도 펼치는 중...'**
  String get asset_loading_createRoomUnfoldMap;

  /// No description provided for @asset_loading_createRoomTuneRadio.
  ///
  /// In ko, this message translates to:
  /// **'무전기 주파수 맞추는 중...'**
  String get asset_loading_createRoomTuneRadio;

  /// No description provided for @asset_loading_changeTeam.
  ///
  /// In ko, this message translates to:
  /// **'변장 중...'**
  String get asset_loading_changeTeam;

  /// No description provided for @asset_loading_changeTeamChangeCoverIdentity.
  ///
  /// In ko, this message translates to:
  /// **'위장 신분 변경 중...'**
  String get asset_loading_changeTeamChangeCoverIdentity;

  /// No description provided for @asset_loading_changeTeamLaunderIdentity.
  ///
  /// In ko, this message translates to:
  /// **'신분 세탁 중...'**
  String get asset_loading_changeTeamLaunderIdentity;

  /// No description provided for @asset_loading_changeTeamSwitchToDoubleSpy.
  ///
  /// In ko, this message translates to:
  /// **'이중 스파이 전환 중...'**
  String get asset_loading_changeTeamSwitchToDoubleSpy;

  /// No description provided for @asset_loading_changeTeamIssueNewId.
  ///
  /// In ko, this message translates to:
  /// **'새 신분증 발급 중...'**
  String get asset_loading_changeTeamIssueNewId;

  /// No description provided for @asset_loading_startGame.
  ///
  /// In ko, this message translates to:
  /// **'작전 개시 준비 중...'**
  String get asset_loading_startGame;

  /// No description provided for @asset_loading_startGamePrepareMoveOut.
  ///
  /// In ko, this message translates to:
  /// **'출동 준비 중...'**
  String get asset_loading_startGamePrepareMoveOut;

  /// No description provided for @asset_loading_startGameCountdownStart.
  ///
  /// In ko, this message translates to:
  /// **'카운트다운 시작...'**
  String get asset_loading_startGameCountdownStart;

  /// No description provided for @asset_loading_startGameTurnOnRadio.
  ///
  /// In ko, this message translates to:
  /// **'무전기 켜는 중...'**
  String get asset_loading_startGameTurnOnRadio;

  /// No description provided for @asset_loading_startGameDeployAgents.
  ///
  /// In ko, this message translates to:
  /// **'현장 요원 배치 중...'**
  String get asset_loading_startGameDeployAgents;

  /// No description provided for @asset_loading_updateArea.
  ///
  /// In ko, this message translates to:
  /// **'작전 구역 설정 중...'**
  String get asset_loading_updateArea;

  /// No description provided for @asset_loading_updateAreaDesignateZone.
  ///
  /// In ko, this message translates to:
  /// **'관할 구역 지정 중...'**
  String get asset_loading_updateAreaDesignateZone;

  /// No description provided for @asset_loading_updateAreaPlotOnMap.
  ///
  /// In ko, this message translates to:
  /// **'지도 위에 점 찍는 중...'**
  String get asset_loading_updateAreaPlotOnMap;

  /// No description provided for @asset_loading_updateAreaAnalyzeSatellite.
  ///
  /// In ko, this message translates to:
  /// **'위성 사진 분석 중...'**
  String get asset_loading_updateAreaAnalyzeSatellite;

  /// No description provided for @asset_loading_updateAreaCalculateRange.
  ///
  /// In ko, this message translates to:
  /// **'작전 범위 계산 중...'**
  String get asset_loading_updateAreaCalculateRange;

  /// No description provided for @asset_loading_saveSettings.
  ///
  /// In ko, this message translates to:
  /// **'작전 지침 수정 중...'**
  String get asset_loading_saveSettings;

  /// No description provided for @asset_loading_saveSettingsUpdateRules.
  ///
  /// In ko, this message translates to:
  /// **'규칙 업데이트 중...'**
  String get asset_loading_saveSettingsUpdateRules;

  /// No description provided for @asset_loading_saveSettingsApplyNewRules.
  ///
  /// In ko, this message translates to:
  /// **'새로운 룰 적용 중...'**
  String get asset_loading_saveSettingsApplyNewRules;

  /// No description provided for @asset_loading_saveSettingsChangePasscode.
  ///
  /// In ko, this message translates to:
  /// **'암호 변경 중...'**
  String get asset_loading_saveSettingsChangePasscode;

  /// No description provided for @asset_loading_saveSettingsApplyOperationCode.
  ///
  /// In ko, this message translates to:
  /// **'새 작전 코드 적용 중...'**
  String get asset_loading_saveSettingsApplyOperationCode;

  /// No description provided for @asset_loading_loadProfile.
  ///
  /// In ko, this message translates to:
  /// **'신원 조회 중...'**
  String get asset_loading_loadProfile;

  /// No description provided for @asset_loading_loadProfileCheckWantedPoster.
  ///
  /// In ko, this message translates to:
  /// **'수배서 확인 중...'**
  String get asset_loading_loadProfileCheckWantedPoster;

  /// No description provided for @asset_loading_loadProfileInspectId.
  ///
  /// In ko, this message translates to:
  /// **'신분증 검사 중...'**
  String get asset_loading_loadProfileInspectId;

  /// No description provided for @asset_loading_loadProfileMatchFingerprints.
  ///
  /// In ko, this message translates to:
  /// **'지문 대조 중...'**
  String get asset_loading_loadProfileMatchFingerprints;

  /// No description provided for @asset_loading_loadProfileAnalyzeSuspect.
  ///
  /// In ko, this message translates to:
  /// **'용의자 프로필 분석 중...'**
  String get asset_loading_loadProfileAnalyzeSuspect;

  /// No description provided for @asset_loading_logout.
  ///
  /// In ko, this message translates to:
  /// **'철수 중...'**
  String get asset_loading_logout;

  /// No description provided for @asset_loading_logoutGoIntoHiding.
  ///
  /// In ko, this message translates to:
  /// **'잠적 중...'**
  String get asset_loading_logoutGoIntoHiding;

  /// No description provided for @asset_loading_logoutEraseTraces.
  ///
  /// In ko, this message translates to:
  /// **'흔적 지우는 중...'**
  String get asset_loading_logoutEraseTraces;

  /// No description provided for @asset_loading_logoutDestroyEvidence.
  ///
  /// In ko, this message translates to:
  /// **'증거 인멸 중...'**
  String get asset_loading_logoutDestroyEvidence;

  /// No description provided for @asset_loading_logoutEscapeViaPassage.
  ///
  /// In ko, this message translates to:
  /// **'비밀 통로로 탈출 중...'**
  String get asset_loading_logoutEscapeViaPassage;

  /// No description provided for @asset_loading_deleteAccount.
  ///
  /// In ko, this message translates to:
  /// **'탈퇴 처리 중...'**
  String get asset_loading_deleteAccount;

  /// No description provided for @asset_loading_deleteAccountObliterateRecords.
  ///
  /// In ko, this message translates to:
  /// **'기록 말소 중...'**
  String get asset_loading_deleteAccountObliterateRecords;

  /// No description provided for @asset_loading_deleteAccountDeleteIdentity.
  ///
  /// In ko, this message translates to:
  /// **'신원 삭제 중...'**
  String get asset_loading_deleteAccountDeleteIdentity;

  /// No description provided for @asset_loading_reconnect.
  ///
  /// In ko, this message translates to:
  /// **'다시 현장으로 복귀 중...'**
  String get asset_loading_reconnect;

  /// No description provided for @asset_loading_reconnectRejoinOperation.
  ///
  /// In ko, this message translates to:
  /// **'작전에 재합류하는 중...'**
  String get asset_loading_reconnectRejoinOperation;

  /// No description provided for @asset_loading_reconnectPrepareReturn.
  ///
  /// In ko, this message translates to:
  /// **'현장 복귀 준비 중...'**
  String get asset_loading_reconnectPrepareReturn;

  /// No description provided for @asset_loading_reconnectRestoreRadio.
  ///
  /// In ko, this message translates to:
  /// **'무전 채널 복구 중...'**
  String get asset_loading_reconnectRestoreRadio;

  /// No description provided for @asset_loading_reconnectRescanFrequency.
  ///
  /// In ko, this message translates to:
  /// **'비밀 주파수 재탐색 중...'**
  String get asset_loading_reconnectRescanFrequency;

  /// No description provided for @asset_loading_bugReport.
  ///
  /// In ko, this message translates to:
  /// **'신고서 작성 중...'**
  String get asset_loading_bugReport;

  /// No description provided for @asset_loading_bugReportSubmitReport.
  ///
  /// In ko, this message translates to:
  /// **'본부에 보고서 제출 중...'**
  String get asset_loading_bugReportSubmitReport;

  /// No description provided for @asset_loading_bugReportAttachPhotos.
  ///
  /// In ko, this message translates to:
  /// **'현장 사진 첨부 중...'**
  String get asset_loading_bugReportAttachPhotos;

  /// No description provided for @asset_loading_bugReportAssignCaseNumber.
  ///
  /// In ko, this message translates to:
  /// **'사건 번호 부여 중...'**
  String get asset_loading_bugReportAssignCaseNumber;

  /// No description provided for @asset_loading_bugReportHandToInvestigation.
  ///
  /// In ko, this message translates to:
  /// **'수사반에 인계 중...'**
  String get asset_loading_bugReportHandToInvestigation;

  /// 로딩 화면 이스터에그 힌트 — 홈 화면 캐릭터 변경 (9개 카테고리 공용)
  ///
  /// In ko, this message translates to:
  /// **'홈 화면 캐릭터를 자꾸 누르면 뭔가 변한다는 소문이...'**
  String get asset_loading_easterEggCharacterRumor;

  /// 로딩 화면 이스터에그 힌트 — 홈 화면 캐릭터 변경 (9개 카테고리 공용)
  ///
  /// In ko, this message translates to:
  /// **'캐릭터를 여러 번 두드리면 새로운 모습이 나타난다던데...?'**
  String get asset_loading_easterEggCharacterTap;

  /// 로딩 화면 이스터에그 힌트 — 홈 화면 캐릭터 변경 (9개 카테고리 공용)
  ///
  /// In ko, this message translates to:
  /// **'홈 화면 캐릭터에 숨겨진 비밀이 있다고 한다...'**
  String get asset_loading_easterEggCharacterSecret;

  /// 로딩 화면 이스터에그 힌트 — 설정 화면 숨김 진입 (9개 카테고리 공용)
  ///
  /// In ko, this message translates to:
  /// **'설정 어딘가를 계속 누르면 비밀이 열린다던데...'**
  String get asset_loading_easterEggSettingsTap;

  /// 로딩 화면 이스터에그 힌트 — 앱 버전 탭 (9개 카테고리 공용)
  ///
  /// In ko, this message translates to:
  /// **'앱 버전을 자꾸 누르면 뭔가 나올지도...?'**
  String get asset_loading_easterEggVersionTap;

  /// 로딩 화면 이스터에그 힌트 — 버전 번호 비밀 (9개 카테고리 공용)
  ///
  /// In ko, this message translates to:
  /// **'누군가 버전 번호에 비밀을 숨겨뒀다는 소문이...'**
  String get asset_loading_easterEggVersionSecret;

  /// No description provided for @asset_locationpermission_serviceDisabledTitle.
  ///
  /// In ko, this message translates to:
  /// **'위치 서비스가 꺼져 있어요'**
  String get asset_locationpermission_serviceDisabledTitle;

  /// No description provided for @asset_locationpermission_serviceDisabledHome.
  ///
  /// In ko, this message translates to:
  /// **'게임 중 도둑 위치를 경찰 팀에게 공유하고,\n구역 이탈을 감지하기 위해 위치 정보를 사용해요\n기기 설정에서 위치 서비스를 켜주세요'**
  String get asset_locationpermission_serviceDisabledHome;

  /// No description provided for @asset_locationpermission_serviceDisabledGame.
  ///
  /// In ko, this message translates to:
  /// **'게임에 복귀하려면 위치 서비스를 켜주세요\n설정에서 허용 후 앱을 재시작해주세요'**
  String get asset_locationpermission_serviceDisabledGame;

  /// No description provided for @asset_locationpermission_serviceDisabledWaitingRoom.
  ///
  /// In ko, this message translates to:
  /// **'게임 참가를 위해 위치 서비스를 켜주세요\n설정에서 허용 후 앱을 재시작해주세요'**
  String get asset_locationpermission_serviceDisabledWaitingRoom;

  /// No description provided for @asset_locationpermission_permissionDeniedTitle.
  ///
  /// In ko, this message translates to:
  /// **'위치 권한이 필요해요'**
  String get asset_locationpermission_permissionDeniedTitle;

  /// No description provided for @asset_locationpermission_permissionDeniedHome.
  ///
  /// In ko, this message translates to:
  /// **'게임 중 도둑 위치를 경찰 팀에게 공유하고,\n구역 이탈을 감지하기 위해 위치 정보를 사용해요\n위치는 게임 참가자에게만 공유되며,\n게임 종료 시 즉시 중단돼요'**
  String get asset_locationpermission_permissionDeniedHome;

  /// No description provided for @asset_locationpermission_permissionDeniedGame.
  ///
  /// In ko, this message translates to:
  /// **'게임에 복귀하려면 위치 권한을 허용해주세요\n설정에서 허용 후 앱을 재시작해주세요'**
  String get asset_locationpermission_permissionDeniedGame;

  /// No description provided for @asset_locationpermission_permissionDeniedWaitingRoom.
  ///
  /// In ko, this message translates to:
  /// **'게임 참가를 위해 위치 권한을 허용해주세요\n설정에서 허용 후 앱을 재시작해주세요'**
  String get asset_locationpermission_permissionDeniedWaitingRoom;

  /// 게임 방 생성 중 예외가 발생했을 때 표시되는 메시지
  ///
  /// In ko, this message translates to:
  /// **'게임 방 생성 중 예기치 않은 오류가 생겼어요'**
  String get errorGameRoomCreateUnexpected;

  /// No description provided for @errorGameModeUpdateUnexpected.
  ///
  /// In ko, this message translates to:
  /// **'게임 모드를 바꾸는 중 예기치 않은 오류가 생겼어요'**
  String get errorGameModeUpdateUnexpected;

  /// 참여 중인 게임 조회 실패 시 표시되는 예외 메시지
  ///
  /// In ko, this message translates to:
  /// **'참여 중인 게임 조회 중 예기치 않은 오류가 생겼어요'**
  String get errorActiveGameFetchUnexpected;

  /// 게임 설정 — 최대 참가 인원수 표기 (단위: 명)
  ///
  /// In ko, this message translates to:
  /// **'{count}명'**
  String gameSettingMaxPlayers(String count);

  /// 게임 설정 — 라운드 시간 표기 (단위: 분)
  ///
  /// In ko, this message translates to:
  /// **'{minutes}분'**
  String gameSettingRoundMinutes(int minutes);

  /// 게임 설정 — 위치 공유 주기 표기 (단위: 분)
  ///
  /// In ko, this message translates to:
  /// **'{minutes}분'**
  String gameSettingLocationShareMinutes(int minutes);

  /// 게임 설정 — 경찰 출동 시작 지연 시간 표기
  ///
  /// In ko, this message translates to:
  /// **'도둑 시작 후 {minutes}분 뒤'**
  String gameSettingPoliceStartDelay(int minutes);

  /// 술래잡기용 — 게임 설정 — 경찰 출동 시작 지연 시간 표기
  ///
  /// In ko, this message translates to:
  /// **'도망자 시작 후 {minutes}분 뒤'**
  String gameSettingPoliceStartDelayTag(int minutes);

  /// 게임 설정 수정 페이지 타이틀
  ///
  /// In ko, this message translates to:
  /// **'설정 수정'**
  String get pageGameSettingsEditTitle;

  /// 대기실 게임 설정에서 모드를 바꾸는 페이지 타이틀
  ///
  /// In ko, this message translates to:
  /// **'모드 변경'**
  String get pageModeChangeTitle;

  /// 저장 진행 중 버튼 라벨
  ///
  /// In ko, this message translates to:
  /// **'저장 중...'**
  String get buttonSaving;

  /// 공통 — 저장 버튼
  ///
  /// In ko, this message translates to:
  /// **'저장'**
  String get buttonSave;

  /// 게임 설정 페이지 타이틀
  ///
  /// In ko, this message translates to:
  /// **'게임 설정'**
  String get pageGameSettingsTitle;

  /// 구역 정보 로드 실패 안내
  ///
  /// In ko, this message translates to:
  /// **'구역 정보를 불러오지 못했어요'**
  String get errorZoneInfoLoadFailed;

  /// 게임 설정 로드 실패 안내
  ///
  /// In ko, this message translates to:
  /// **'설정 정보를 불러오지 못했어요'**
  String get errorSettingsLoadFailed;

  /// 공통 — 플레이그라운드 라벨
  ///
  /// In ko, this message translates to:
  /// **'플레이그라운드'**
  String get zonePlayground;

  /// 공통 — 감옥 라벨
  ///
  /// In ko, this message translates to:
  /// **'감옥'**
  String get zoneJail;

  /// 마이페이지 — 프로필 아이콘 선택 섹션 헤더
  ///
  /// In ko, this message translates to:
  /// **'프로필 아이콘'**
  String get mypageProfileIconLabel;

  /// 바텀 네비게이션 — 홈 탭 라벨
  ///
  /// In ko, this message translates to:
  /// **'홈'**
  String get bottomNavHome;

  /// 바텀 네비게이션 — 커뮤니티 탭 라벨
  ///
  /// In ko, this message translates to:
  /// **'커뮤니티'**
  String get bottomNavCommunity;

  /// 모집글 상세 화면 앱바 제목
  ///
  /// In ko, this message translates to:
  /// **'모집글'**
  String get pageCommunityDetailTitle;

  /// 모집글 상세 — 모임 채팅방에 들어가는 버튼
  ///
  /// In ko, this message translates to:
  /// **'채팅 참여하기'**
  String get communityDetailJoinChat;

  /// 모집글 상세 — 공유 액션 라벨
  ///
  /// In ko, this message translates to:
  /// **'공유'**
  String get communityDetailShare;

  /// 내 모임 탭 — 참여한 채팅방이 없을 때
  ///
  /// In ko, this message translates to:
  /// **'참여 중인 채팅방이 없어요'**
  String get communityChatRoomsEmpty;

  /// 내 모임 탭 — 비로그인 안내
  ///
  /// In ko, this message translates to:
  /// **'로그인하면 내 모임을 볼 수 있어요'**
  String get communityChatRoomsLoginRequired;

  /// 채팅방 시스템 메시지 — 참여
  ///
  /// In ko, this message translates to:
  /// **'{nickname}님이 참여했어요'**
  String communityChatSystemJoined(String nickname);

  /// 채팅방 시스템 메시지 — 나감
  ///
  /// In ko, this message translates to:
  /// **'{nickname}님이 나갔어요'**
  String communityChatSystemLeft(String nickname);

  /// 목록 미리보기 — 닉네임 없는 참여 알림
  ///
  /// In ko, this message translates to:
  /// **'새로운 멤버가 참여했어요'**
  String get communityChatPreviewJoined;

  /// 목록 미리보기 — 닉네임 없는 나감 알림
  ///
  /// In ko, this message translates to:
  /// **'멤버가 나갔어요'**
  String get communityChatPreviewLeft;

  /// 채팅방 시스템 메시지 — 방장이 내보냄
  ///
  /// In ko, this message translates to:
  /// **'{nickname}님이 내보내졌어요'**
  String communityChatSystemKicked(String nickname);

  /// 목록 미리보기 — 닉네임 없는 강퇴 알림
  ///
  /// In ko, this message translates to:
  /// **'멤버가 내보내졌어요'**
  String get communityChatPreviewKicked;

  /// 채팅방 시스템 메시지 — 방장이 공지 등록
  ///
  /// In ko, this message translates to:
  /// **'{nickname}님이 공지를 등록했어요'**
  String communityChatSystemPinRegistered(String nickname);

  /// 채팅방 시스템 메시지 — 방장이 공지 수정
  ///
  /// In ko, this message translates to:
  /// **'{nickname}님이 공지를 수정했어요'**
  String communityChatSystemPinUpdated(String nickname);

  /// 채팅방 시스템 메시지 — 방장이 공지 삭제
  ///
  /// In ko, this message translates to:
  /// **'{nickname}님이 공지를 삭제했어요'**
  String communityChatSystemPinDeleted(String nickname);

  /// 목록 미리보기 — 닉네임 없는 공지 등록 알림
  ///
  /// In ko, this message translates to:
  /// **'공지가 등록됐어요'**
  String get communityChatPreviewPinRegistered;

  /// 목록 미리보기 — 닉네임 없는 공지 수정 알림
  ///
  /// In ko, this message translates to:
  /// **'공지가 수정됐어요'**
  String get communityChatPreviewPinUpdated;

  /// 목록 미리보기 — 닉네임 없는 공지 삭제 알림
  ///
  /// In ko, this message translates to:
  /// **'공지가 삭제됐어요'**
  String get communityChatPreviewPinDeleted;

  /// 채팅방 고정 공지 화면 제목
  ///
  /// In ko, this message translates to:
  /// **'공지'**
  String get communityChatNoticeTitle;

  /// 고정 공지 작성·수정 화면 제목
  ///
  /// In ko, this message translates to:
  /// **'공지글 작성'**
  String get communityChatNoticeWriteTitle;

  /// 고정 공지 작성 화면 — 본문 입력 라벨
  ///
  /// In ko, this message translates to:
  /// **'내용'**
  String get communityChatNoticeLabelContent;

  /// 고정 공지 작성 화면 — 본문 입력 힌트
  ///
  /// In ko, this message translates to:
  /// **'구체적 장소, 시간, 안내 사항, 뒷풀이 여부, 준비물 등을 작성해 보세요'**
  String get communityChatNoticeHint;

  /// 고정 공지 화면 — 공지가 없을 때(멤버)
  ///
  /// In ko, this message translates to:
  /// **'등록된 공지가 없어요'**
  String get communityChatNoticeEmpty;

  /// 고정 공지 화면 — 공지가 없을 때(방장)
  ///
  /// In ko, this message translates to:
  /// **'공지를 등록해 모임 소식을 전해 보세요'**
  String get communityChatNoticeEmptyHost;

  /// 고정 공지 삭제 확인 다이얼로그 제목
  ///
  /// In ko, this message translates to:
  /// **'공지를 삭제할까요'**
  String get communityChatNoticeDeleteConfirmTitle;

  /// 목록 미리보기 — 게임 초대 메시지
  ///
  /// In ko, this message translates to:
  /// **'게임 초대'**
  String get communityChatPreviewInvite;

  /// 목록 미리보기 — 앱이 모르는 메시지 타입
  ///
  /// In ko, this message translates to:
  /// **'새 메시지'**
  String get communityChatPreviewUnsupported;

  /// 채팅방 게임 초대 카드 상단 제목
  ///
  /// In ko, this message translates to:
  /// **'게임이 열렸어요!'**
  String get communityChatInviteOpened;

  /// 채팅방 게임 초대 카드 본문
  ///
  /// In ko, this message translates to:
  /// **'{nickname}님이 [{roomTitle}] 방에 초대했어요'**
  String communityChatInviteTitle(String nickname, String roomTitle);

  /// 채팅방 게임 초대 카드 — 초대코드 표시
  ///
  /// In ko, this message translates to:
  /// **'초대코드 {inviteCode}'**
  String communityChatInviteCode(String inviteCode);

  /// 채팅방 게임 초대 카드 — 참가 버튼
  ///
  /// In ko, this message translates to:
  /// **'게임 참여'**
  String get communityChatInviteJoin;

  /// 채팅방 입력창 힌트
  ///
  /// In ko, this message translates to:
  /// **'메시지 보내기'**
  String get communityChatInputHint;

  /// 모집글 상세 — 이미 참여한 채팅방에 들어가는 버튼
  ///
  /// In ko, this message translates to:
  /// **'채팅방 입장'**
  String get communityChatEnterRoom;

  /// 채팅방 상단 모임 카드 — 인원
  ///
  /// In ko, this message translates to:
  /// **'현재 인원 {current}/{max}명'**
  String communityChatMeetingMembers(String current, int max);

  /// 채팅방 상단 모임 카드 — 모집글(지도)로 가는 링크
  ///
  /// In ko, this message translates to:
  /// **'장소 보기'**
  String get communityChatViewLocation;

  /// 채팅방 상단 모임 카드 — 방장 전용 게임 시작 버튼
  ///
  /// In ko, this message translates to:
  /// **'게임 시작'**
  String get communityChatStartGame;

  /// 게임 생성 후 채팅방 GAME_INVITE 전송 실패 스낵바
  ///
  /// In ko, this message translates to:
  /// **'채팅방에 초대를 보내지 못했어요'**
  String get communityChatInviteSendFailed;

  /// 초대 카드 참가 확인 다이얼로그 — 상단 캡션
  ///
  /// In ko, this message translates to:
  /// **'게임 초대장'**
  String get communityChatInviteDialogTitle;

  /// 초대 카드 참가 확인 다이얼로그 — 본문 2줄
  ///
  /// In ko, this message translates to:
  /// **'{nickname}님이\n게임에 초대했어요'**
  String communityChatInviteDialogBody(String nickname);

  /// 초대 카드 참가 확인 다이얼로그 — 초대코드 라벨
  ///
  /// In ko, this message translates to:
  /// **'방 코드'**
  String get communityChatInviteDialogCodeLabel;

  /// 초대 카드 참가 확인 다이얼로그 — 취소 버튼
  ///
  /// In ko, this message translates to:
  /// **'거절'**
  String get communityChatInviteDialogDecline;

  /// 초대 카드 참가 확인 다이얼로그 — 확인 버튼
  ///
  /// In ko, this message translates to:
  /// **'입장'**
  String get communityChatInviteDialogEnter;

  /// 채팅방 사이드바 — 참가자 수 제목
  ///
  /// In ko, this message translates to:
  /// **'참가자 {count}명'**
  String communityChatMemberCount(int count);

  /// 채팅방 사이드바 — 방장 표시
  ///
  /// In ko, this message translates to:
  /// **'방장'**
  String get communityChatAuthorBadge;

  /// 채팅방 사이드바 — 모집글 상세로
  ///
  /// In ko, this message translates to:
  /// **'모집글 보기'**
  String get communityChatViewPost;

  /// 채팅방 사이드바 — 나가기 버튼
  ///
  /// In ko, this message translates to:
  /// **'채팅방 나가기'**
  String get communityChatLeave;

  /// 나가기 확인 다이얼로그 제목
  ///
  /// In ko, this message translates to:
  /// **'채팅방에서 나갈까요?'**
  String get communityChatLeaveConfirmTitle;

  /// 나가기 확인 다이얼로그 본문
  ///
  /// In ko, this message translates to:
  /// **'나가면 대화 내용을 다시 볼 수 없어요'**
  String get communityChatLeaveConfirmMessage;

  /// 강퇴 확인 다이얼로그 본문 — 게임 로비(dialogKickConfirmMessage)와 달리 재입장 제한이 없다(DEC-0043)
  ///
  /// In ko, this message translates to:
  /// **'내보낸 사람은 바로 방에서 나가게 돼요\n다시 참여하는 건 막지 않아요'**
  String get communityChatKickConfirmMessage;

  /// 채팅방 상단 띠 — 재연결 포기 상태
  ///
  /// In ko, this message translates to:
  /// **'연결이 끊겼어요'**
  String get communityChatConnectionLost;

  /// 채팅방 상단 띠 — 수동 재연결 버튼
  ///
  /// In ko, this message translates to:
  /// **'다시 연결'**
  String get communityChatReconnect;

  /// 채팅방 상단 띠 — 자동 재연결 중
  ///
  /// In ko, this message translates to:
  /// **'연결 중...'**
  String get communityChatReconnecting;

  /// 실패한 내 말풍선 아래 안내
  ///
  /// In ko, this message translates to:
  /// **'전송 실패 · 눌러서 다시 보내기'**
  String get communityChatSendFailed;

  /// 다른 기기에서 나간 방 — 목록으로 내보내며 알림
  ///
  /// In ko, this message translates to:
  /// **'더 이상 이 채팅방의 멤버가 아니에요'**
  String get communityChatEvicted;

  /// 시각 라벨 오전
  ///
  /// In ko, this message translates to:
  /// **'오전'**
  String get timePeriodAm;

  /// 시각 라벨 오후
  ///
  /// In ko, this message translates to:
  /// **'오후'**
  String get timePeriodPm;

  /// 채팅 시각 — 오후 5:34
  ///
  /// In ko, this message translates to:
  /// **'{period} {hour}:{minute}'**
  String communityChatTime(String period, String hour, String minute);

  /// 목록 시각 — 오늘이 아닌 날
  ///
  /// In ko, this message translates to:
  /// **'{month}/{day}'**
  String communityChatDateShort(String month, String day);

  /// 로그인 화면으로 가는 버튼
  ///
  /// In ko, this message translates to:
  /// **'로그인'**
  String get buttonLogin;

  /// No description provided for @errorCodeInvalidMessageType.
  ///
  /// In ko, this message translates to:
  /// **'보낼 수 없는 메시지예요'**
  String get errorCodeInvalidMessageType;

  /// No description provided for @errorCodeEmptyMessage.
  ///
  /// In ko, this message translates to:
  /// **'메시지를 입력해주세요'**
  String get errorCodeEmptyMessage;

  /// No description provided for @errorCodeMessageTooLong.
  ///
  /// In ko, this message translates to:
  /// **'메시지는 500자까지 보낼 수 있어요'**
  String get errorCodeMessageTooLong;

  /// No description provided for @errorCodeInvalidGameInvite.
  ///
  /// In ko, this message translates to:
  /// **'초대 정보가 올바르지 않아요'**
  String get errorCodeInvalidGameInvite;

  /// No description provided for @errorCodeInvalidMessageKey.
  ///
  /// In ko, this message translates to:
  /// **'메시지를 보낼 수 없어요. 다시 시도해주세요'**
  String get errorCodeInvalidMessageKey;

  /// 모집글 상세 — 댓글 섹션 제목 (대댓글 포함 개수)
  ///
  /// In ko, this message translates to:
  /// **'댓글 {count}'**
  String communityDetailCommentCount(int count);

  /// 댓글 입력창 placeholder
  ///
  /// In ko, this message translates to:
  /// **'댓글을 남겨보세요'**
  String get communityCommentHint;

  /// 대댓글 입력창 placeholder
  ///
  /// In ko, this message translates to:
  /// **'대댓글을 남겨보세요'**
  String get communityCommentReplyHint;

  /// 커뮤니티 — 대댓글이 남아 자리만 지킨 삭제 댓글 자리 문구
  ///
  /// In ko, this message translates to:
  /// **'삭제된 댓글이에요'**
  String get communityCommentDeleted;

  /// 댓글이 하나도 없을 때 표시
  ///
  /// In ko, this message translates to:
  /// **'첫 댓글을 남겨보세요'**
  String get communityCommentEmpty;

  /// 댓글 작성 시각 — 1분 미만
  ///
  /// In ko, this message translates to:
  /// **'방금'**
  String get communityCommentJustNow;

  /// 댓글 작성 시각 — 1시간 미만
  ///
  /// In ko, this message translates to:
  /// **'{minutes}분 전'**
  String communityCommentMinutesAgo(int minutes);

  /// 댓글 작성 시각 — 하루 미만
  ///
  /// In ko, this message translates to:
  /// **'{hours}시간 전'**
  String communityCommentHoursAgo(int hours);

  /// 모집글 삭제 확인 다이얼로그 제목
  ///
  /// In ko, this message translates to:
  /// **'모집글을 삭제할까요'**
  String get communityDeleteConfirmTitle;

  /// 모집글 삭제 확인 다이얼로그 본문
  ///
  /// In ko, this message translates to:
  /// **'삭제하면 되돌릴 수 없어요'**
  String get communityDeleteConfirmMessage;

  /// 비로그인 사용자가 쓰기 동작을 시도했을 때 안내
  ///
  /// In ko, this message translates to:
  /// **'로그인이 필요한 기능이에요'**
  String get communityLoginRequiredMessage;

  /// 모집글 더보기 메뉴 — 내 글 수정
  ///
  /// In ko, this message translates to:
  /// **'수정하기'**
  String get communityMenuEdit;

  /// 모집글 더보기 메뉴 — 내 글 삭제
  ///
  /// In ko, this message translates to:
  /// **'삭제하기'**
  String get communityMenuDelete;

  /// 모집글 더보기 메뉴 — 모집중인 글을 마감으로 바꾸기
  ///
  /// In ko, this message translates to:
  /// **'마감하기'**
  String get communityMenuMarkCompleted;

  /// 모집글 더보기 메뉴 — 마감된 글을 모집중으로 되돌리기
  ///
  /// In ko, this message translates to:
  /// **'다시 모집하기'**
  String get communityMenuMarkRecruiting;

  /// 모집글 더보기 메뉴 — 비로그인 사용자에게 보이는 로그인 유도
  ///
  /// In ko, this message translates to:
  /// **'로그인하고 이용하기'**
  String get communityMenuLoginRequired;

  /// 모집글 더보기 메뉴 — 이 글 알림이 꺼져 있을 때 (누르면 켜짐)
  ///
  /// In ko, this message translates to:
  /// **'알림 켜기'**
  String get communityMenuNotificationOn;

  /// 모집글 더보기 메뉴 — 이 글 알림이 켜져 있을 때 (누르면 꺼짐)
  ///
  /// In ko, this message translates to:
  /// **'알림 끄기'**
  String get communityMenuNotificationOff;

  /// 내 댓글 더보기 메뉴 — 대댓글 알림이 꺼져 있을 때 (누르면 켜짐)
  ///
  /// In ko, this message translates to:
  /// **'대댓글 알림 켜기'**
  String get communityMenuReplyNotificationOn;

  /// 내 댓글 더보기 메뉴 — 대댓글 알림이 켜져 있을 때 (누르면 꺼짐)
  ///
  /// In ko, this message translates to:
  /// **'대댓글 알림 끄기'**
  String get communityMenuReplyNotificationOff;

  /// 커뮤니티 카드 — 모집 중인 게시글 배지
  ///
  /// In ko, this message translates to:
  /// **'모집중'**
  String get communityStatusRecruiting;

  /// 커뮤니티 카드 — 모집이 끝난 게시글 배지
  ///
  /// In ko, this message translates to:
  /// **'마감'**
  String get communityStatusCompleted;

  /// 커뮤니티 카드 — 모임 날짜가 지나 끝난 게시글 배지
  ///
  /// In ko, this message translates to:
  /// **'종료'**
  String get communityStatusEnded;

  /// 커뮤니티 카드 — 현재 참여 인원 / 정원
  ///
  /// In ko, this message translates to:
  /// **'{current}/{max}명'**
  String communityHeadcount(int current, int max);

  /// 커뮤니티 카드 — 현재 인원을 백엔드가 아직 주지 않을 때 정원만 표시
  ///
  /// In ko, this message translates to:
  /// **'정원 {max}명'**
  String communityHeadcountMaxOnly(int max);

  /// 커뮤니티 카드 — 모임 일시 표기
  ///
  /// In ko, this message translates to:
  /// **'{month}/{day} ({weekday}) {time}'**
  String communityMeetingAt(
    String month,
    String day,
    String weekday,
    String time,
  );

  /// 커뮤니티 탭 화면 제목
  ///
  /// In ko, this message translates to:
  /// **'커뮤니티'**
  String get pageCommunityTitle;

  /// 커뮤니티 목록이 비어 있을 때 표시되는 안내
  ///
  /// In ko, this message translates to:
  /// **'등록된 모집글이 없어요'**
  String get pageCommunityEmpty;

  /// 내 스크랩 목록 화면 AppBar 제목
  ///
  /// In ko, this message translates to:
  /// **'스크랩'**
  String get pageCommunityScrapTitle;

  /// 내 스크랩 목록이 비어 있을 때 표시되는 안내
  ///
  /// In ko, this message translates to:
  /// **'스크랩한 글이 없어요'**
  String get communityScrapEmpty;

  /// 알림함 화면 AppBar 제목
  ///
  /// In ko, this message translates to:
  /// **'알림'**
  String get pageCommunityNotificationTitle;

  /// 알림함이 비어 있을 때 표시되는 안내
  ///
  /// In ko, this message translates to:
  /// **'받은 알림이 없어요'**
  String get communityNotificationEmpty;

  /// 알림함 카드 — 내 글에 달린 댓글 알림
  ///
  /// In ko, this message translates to:
  /// **'새 댓글: {content}'**
  String communityNotificationNewComment(String content);

  /// 알림함 카드 — 내 댓글에 달린 대댓글 알림
  ///
  /// In ko, this message translates to:
  /// **'새 대댓글: {content}'**
  String communityNotificationNewReply(String content);

  /// 커뮤니티 범위 필터 — 전체 글
  ///
  /// In ko, this message translates to:
  /// **'전체'**
  String get communityScopeAll;

  /// 커뮤니티 범위 필터 — 내 주변 글
  ///
  /// In ko, this message translates to:
  /// **'우리 동네'**
  String get communityScopeNearby;

  /// 커뮤니티 범위 필터 — 내가 참여하는 모임
  ///
  /// In ko, this message translates to:
  /// **'내 모임'**
  String get communityScopeMine;

  /// 커뮤니티 목록 정렬 — 최신순
  ///
  /// In ko, this message translates to:
  /// **'최신순'**
  String get communitySortLatest;

  /// 커뮤니티 목록 정렬 — 인기순
  ///
  /// In ko, this message translates to:
  /// **'인기순'**
  String get communitySortPopular;

  /// 커뮤니티 목록 정렬 — 거리순 (현재 위치 기준)
  ///
  /// In ko, this message translates to:
  /// **'거리순'**
  String get communitySortDistance;

  /// 커뮤니티 목록 정렬 — 마감 임박순
  ///
  /// In ko, this message translates to:
  /// **'마감 임박순'**
  String get communitySortDeadline;

  /// 커뮤니티 정렬 — 거리순 선택 시 위치 권한을 거부했을 때
  ///
  /// In ko, this message translates to:
  /// **'위치 권한이 있어야 거리순으로 볼 수 있어요'**
  String get communitySortNeedsLocation;

  /// 커뮤니티 정렬 — 위치 권한이 영구 거부돼 다시 물을 수 없을 때
  ///
  /// In ko, this message translates to:
  /// **'설정에서 위치 권한을 켜주세요'**
  String get communitySortLocationDenied;

  /// 커뮤니티 검색 — 입력창 안내 문구
  ///
  /// In ko, this message translates to:
  /// **'제목, 장소를 검색해보세요'**
  String get communitySearchHint;

  /// 커뮤니티 검색 — 최근 검색어 목록 제목
  ///
  /// In ko, this message translates to:
  /// **'최근 검색어'**
  String get communitySearchRecent;

  /// 커뮤니티 검색 — 최근 검색어 전체 삭제 버튼
  ///
  /// In ko, this message translates to:
  /// **'모두 삭제'**
  String get communitySearchClearAll;

  /// 커뮤니티 검색 — 결과가 하나도 없을 때
  ///
  /// In ko, this message translates to:
  /// **'검색 결과가 없어요'**
  String get communitySearchEmpty;

  /// 커뮤니티 검색 — 공백을 제외한 검색어가 2자 미만일 때
  ///
  /// In ko, this message translates to:
  /// **'두 글자 이상 입력해주세요'**
  String get communitySearchTooShort;

  /// 커뮤니티 목록 하단 모집글 작성 버튼 (작성 화면 제목 겸용)
  ///
  /// In ko, this message translates to:
  /// **'모집글 작성'**
  String get communityCreatePost;

  /// 모집글 수정 화면 제목 (작성 화면을 수정 모드로 열었을 때)
  ///
  /// In ko, this message translates to:
  /// **'모집글 수정'**
  String get communityEditPost;

  /// 사라진 모집글 상세에서 목록으로 나가는 버튼 — 재시도가 무의미한 경우라 '다시 시도' 대신 쓴다
  ///
  /// In ko, this message translates to:
  /// **'목록으로 돌아가기'**
  String get communityBackToList;

  /// 모집글 작성 — 제목 섹션 라벨
  ///
  /// In ko, this message translates to:
  /// **'제목'**
  String get communityCreateLabelTitle;

  /// 모집글 작성 — 제목 입력 힌트
  ///
  /// In ko, this message translates to:
  /// **'퇴근하고 한 판! 초보 환영'**
  String get communityCreateHintTitle;

  /// 모집글 작성 — 설명 섹션 라벨
  ///
  /// In ko, this message translates to:
  /// **'설명'**
  String get communityCreateLabelContent;

  /// 모집글 작성 — 설명 입력 힌트
  ///
  /// In ko, this message translates to:
  /// **'규칙, 준비물, 뒤풀이 여부 등을 적어주세요'**
  String get communityCreateHintContent;

  /// 모집글 작성 — 날짜 섹션 라벨 (날짜 선택 바텀시트 제목 겸용)
  ///
  /// In ko, this message translates to:
  /// **'날짜'**
  String get communityCreateLabelDate;

  /// 모집글 작성 — 날짜 미선택 상태 힌트
  ///
  /// In ko, this message translates to:
  /// **'모임 날짜를 골라주세요'**
  String get communityCreateHintDate;

  /// 모집글 작성 — 선택된 모임 일시 표기 (26.08.29 (목) 14:30)
  ///
  /// In ko, this message translates to:
  /// **'{year}.{month}.{day} ({weekday}) {time}'**
  String communityCreateDateValue(
    String year,
    String month,
    String day,
    String weekday,
    String time,
  );

  /// 날짜 선택 바텀시트 제목
  ///
  /// In ko, this message translates to:
  /// **'모임 날짜 및 시간'**
  String get communityDateSheetTitle;

  /// 날짜 선택 바텀시트 — 시간 행 라벨
  ///
  /// In ko, this message translates to:
  /// **'시간'**
  String get communityDateSheetRowTime;

  /// 날짜 선택 바텀시트 — 날짜 행의 값 (26.08.29 목)
  ///
  /// In ko, this message translates to:
  /// **'{year}.{month}.{day} {weekday}'**
  String communityDateSheetRowDateValue(
    String year,
    String month,
    String day,
    String weekday,
  );

  /// 모집글 작성 — 장소 섹션 라벨
  ///
  /// In ko, this message translates to:
  /// **'장소'**
  String get communityCreateLabelLocation;

  /// 모집글 작성 — 만나는 곳(placeName) 입력 힌트
  ///
  /// In ko, this message translates to:
  /// **'상세주소를 입력해주세요 ex) 어린이대공원 정문'**
  String get communityCreateHintLocation;

  /// 모집글 작성 - 기본 주소 칸(읽기 전용)의 빈 상태 힌트. 값은 GET /api/community-posts/address가 채우며 지도로만 바뀐다
  ///
  /// In ko, this message translates to:
  /// **'지도에서 위치를 고르면 채워져요'**
  String get communityCreateHintAddress;

  /// 모집글 작성 — 좌표를 아직 안 고른 상태의 지도 카드 안내
  ///
  /// In ko, this message translates to:
  /// **'지도에서 위치를 골라주세요'**
  String get communityCreateHintPickLocation;

  /// 모집글 상세 — 장소 텍스트를 탭해 클립보드에 담았을 때의 안내
  ///
  /// In ko, this message translates to:
  /// **'장소를 복사했어요'**
  String get communityLocationCopied;

  /// 장소 선택 지도 화면 제목
  ///
  /// In ko, this message translates to:
  /// **'장소 선택'**
  String get communityLocationPickerTitle;

  /// 장소 선택 지도 화면 — 현재 핀 위치를 확정하는 버튼
  ///
  /// In ko, this message translates to:
  /// **'이 위치로 선택'**
  String get communityLocationPickerConfirm;

  /// 장소 선택 지도 화면 — 좌표 주소를 조회하는 동안의 안내
  ///
  /// In ko, this message translates to:
  /// **'주소를 확인하는 중이에요'**
  String get communityLocationPickerLoading;

  /// 장소 선택 지도 화면 — 표시할 주소가 없을 때의 안내
  ///
  /// In ko, this message translates to:
  /// **'지도를 눌러 만날 곳을 정해요'**
  String get communityLocationPickerHint;

  /// 장소 선택 지도 화면 — 좌표 주소 조회가 실패했을 때의 안내
  ///
  /// In ko, this message translates to:
  /// **'주소를 찾을 수 없는 곳이에요. 다른 곳을 골라주세요'**
  String get communityLocationPickerNotFound;

  /// 모집글 등록 API 대기 중 로딩 화면 제목 (AppLoading.showMessage)
  ///
  /// In ko, this message translates to:
  /// **'모집글 올리는 중...'**
  String get communityCreateLoading;

  /// No description provided for @communityCreateLoadingSub.
  ///
  /// In ko, this message translates to:
  /// **'모집글을 등록하는 중이에요. 잠시만 기다려주세요'**
  String get communityCreateLoadingSub;

  /// 모집글 수정 API 대기 중 로딩 화면 제목 (AppLoading.showMessage)
  ///
  /// In ko, this message translates to:
  /// **'모집글 고치는 중...'**
  String get communityEditLoading;

  /// No description provided for @communityEditLoadingSub.
  ///
  /// In ko, this message translates to:
  /// **'모집글을 수정하는 중이에요. 잠시만 기다려주세요'**
  String get communityEditLoadingSub;

  /// 모집글 작성 — 모집 인원 섹션 라벨 (인원 선택 바텀시트 제목 겸용)
  ///
  /// In ko, this message translates to:
  /// **'모집 인원'**
  String get communityCreateLabelHeadcount;

  /// 모집글 작성 — 선택된 모집 인원
  ///
  /// In ko, this message translates to:
  /// **'{count}명'**
  String communityHeadcountValue(int count);

  /// 인원 선택 바텀시트 — 인원을 한 번에 더하는 칩
  ///
  /// In ko, this message translates to:
  /// **'+ {count}명'**
  String communityHeadcountQuickAdd(int count);

  /// 모집글 작성 — 인원 감소 버튼 접근성 라벨
  ///
  /// In ko, this message translates to:
  /// **'인원 줄이기'**
  String get communityHeadcountDecrease;

  /// 모집글 작성 — 인원 증가 버튼 접근성 라벨
  ///
  /// In ko, this message translates to:
  /// **'인원 늘리기'**
  String get communityHeadcountIncrease;

  /// 요일 단축 라벨 — 월요일
  ///
  /// In ko, this message translates to:
  /// **'월'**
  String get weekdayMon;

  /// 요일 단축 라벨 — 화요일
  ///
  /// In ko, this message translates to:
  /// **'화'**
  String get weekdayTue;

  /// 요일 단축 라벨 — 수요일
  ///
  /// In ko, this message translates to:
  /// **'수'**
  String get weekdayWed;

  /// 요일 단축 라벨 — 목요일
  ///
  /// In ko, this message translates to:
  /// **'목'**
  String get weekdayThu;

  /// 요일 단축 라벨 — 금요일
  ///
  /// In ko, this message translates to:
  /// **'금'**
  String get weekdayFri;

  /// 요일 단축 라벨 — 토요일
  ///
  /// In ko, this message translates to:
  /// **'토'**
  String get weekdaySat;

  /// 요일 단축 라벨 — 일요일
  ///
  /// In ko, this message translates to:
  /// **'일'**
  String get weekdaySun;

  /// 바텀 네비게이션 — 마이페이지 탭 라벨
  ///
  /// In ko, this message translates to:
  /// **'마이페이지'**
  String get bottomNavMyPage;

  /// 아직 구현되지 않은 탭(커뮤니티·마이페이지)의 안내 문구
  ///
  /// In ko, this message translates to:
  /// **'준비 중이에요'**
  String get comingSoonMessage;

  /// 홈 페이지 — 원격 이미지 배너 접근성 라벨
  ///
  /// In ko, this message translates to:
  /// **'이벤트 배너'**
  String get homeBannerSemanticsLabel;

  /// 홈 진입 시 표시되는 주변 안전 확인 다이얼로그 타이틀
  ///
  /// In ko, this message translates to:
  /// **'주변을 확인하며 이용해 주세요'**
  String get dialogSafetyWarningTitle;

  /// 홈 진입 시 표시되는 주변 안전 확인 다이얼로그 본문
  ///
  /// In ko, this message translates to:
  /// **'게임 중 화면만 보면 위험할 수 있어요\n도로와 주변을 살피며 안전하게 이용해 주세요'**
  String get dialogSafetyWarningMessage;

  /// 주변 안전 확인 다이얼로그의 동의 버튼 ('확인했어요!')
  ///
  /// In ko, this message translates to:
  /// **'확인했어요!'**
  String get buttonAcknowledgedSurroundings;

  /// 홈 페이지 — 안내 다이얼로그 오늘 숨김 옵션
  ///
  /// In ko, this message translates to:
  /// **'오늘은 다시 보지 않기'**
  String get homePageDontShowToday;

  /// 홈 행사 모달 — 이 행사를 다시 띄우지 않는 버튼 (#730)
  ///
  /// In ko, this message translates to:
  /// **'다시 보지 않기'**
  String get homeEventDontShowAgain;

  /// 홈 행사 모달 — 화면 낭독기가 읽는 모달 이름 (#730)
  ///
  /// In ko, this message translates to:
  /// **'행사 안내'**
  String get homeEventSemanticsLabel;

  /// 이미 다른 게임에 참가 중일 때 안내
  ///
  /// In ko, this message translates to:
  /// **'이미 참가 중인 게임이 있어요'**
  String get errorAlreadyInGame;

  /// 게임 상태를 식별할 수 없을 때 표시
  ///
  /// In ko, this message translates to:
  /// **'알 수 없는 게임 상태예요'**
  String get errorUnknownGameState;

  /// 기기 설정 화면으로 이동하는 버튼
  ///
  /// In ko, this message translates to:
  /// **'설정으로 이동'**
  String get buttonGoToSettings;

  /// 방 참여 실패 — 일반 재시도 안내
  ///
  /// In ko, this message translates to:
  /// **'참여에 실패했어요. 다시 시도해주세요'**
  String get errorJoinRetry;

  /// 방 참여 다이얼로그 제목
  ///
  /// In ko, this message translates to:
  /// **'방 참여하기'**
  String get dialogJoinRoomTitle;

  /// 초대 코드 입력 필드 placeholder
  ///
  /// In ko, this message translates to:
  /// **'참여코드를 입력하세요'**
  String get fieldInviteCodeHint;

  /// 초대코드 QR 스캔 안내 다이얼로그 제목
  ///
  /// In ko, this message translates to:
  /// **'초대코드 QR을 스캔하세요'**
  String get dialogScanInviteQrTitle;

  /// 방 참여 액션 버튼
  ///
  /// In ko, this message translates to:
  /// **'참여하기'**
  String get buttonJoin;

  /// 홈 페이지 — 메인 환영 메시지
  ///
  /// In ko, this message translates to:
  /// **'누가 내 치즈\n훔쳐갔어!!!!🧀'**
  String get homePageWelcomeMessage;

  /// 공통 — 게임 생성 버튼
  ///
  /// In ko, this message translates to:
  /// **'방 생성하기'**
  String get buttonCreateRoom;

  /// 공통 — 게임 참여 버튼
  ///
  /// In ko, this message translates to:
  /// **'게임 참여하기'**
  String get buttonJoinRoom;

  /// 방 생성 실패 안내
  ///
  /// In ko, this message translates to:
  /// **'게임 방 생성에 실패했어요. 다시 시도해주세요'**
  String get errorCreateRoomFailed;

  /// 방 생성 — 기본 정보 설정 단계 타이틀
  ///
  /// In ko, this message translates to:
  /// **'기본 정보를 설정해요'**
  String get sessionCreationStepBasicTitle;

  /// 방 생성 — 최종 설정 확인 단계 타이틀
  ///
  /// In ko, this message translates to:
  /// **'최종 설정을 확인해요'**
  String get sessionCreationStepReviewTitle;

  /// 방 생성 — 인원 설정 단계 보조 설명
  ///
  /// In ko, this message translates to:
  /// **'최소 2명부터 게임 진행이 가능해요'**
  String get sessionCreationStepParticipantsHint;

  /// 방 생성 — 기본 정보 단계 보조 설명
  ///
  /// In ko, this message translates to:
  /// **'게임을 진행할 때, 꼭 필요한 정보들이에요'**
  String get sessionCreationStepBasicHint;

  /// 방 생성 — 리뷰 단계 보조 설명
  ///
  /// In ko, this message translates to:
  /// **'추천 설정을 적용했어요. 원하는 대로 변경할 수 있어요'**
  String get sessionCreationStepReviewHint;

  /// 방 생성 — 방 생성하기를 누른 뒤 뜨는 확인 모달 제목
  ///
  /// In ko, this message translates to:
  /// **'이대로 방을 만들까요?'**
  String get sessionCreateConfirmTitle;

  /// 방 생성 — 확인 모달 설명 (두 줄)
  ///
  /// In ko, this message translates to:
  /// **'게임 모드와 세부 설정을 확인했나요?\n지금 설정 그대로 방을 만들어요'**
  String get sessionCreateConfirmMessage;

  /// 방 생성 — 확인 모달 오른쪽 버튼, 실제로 방을 만든다
  ///
  /// In ko, this message translates to:
  /// **'만들기'**
  String get sessionCreateConfirmCreate;

  /// 방 생성 — 모드 선택 단계 제목
  ///
  /// In ko, this message translates to:
  /// **'어떤 모드로 할까요?'**
  String get modeSelectTitle;

  /// 방 생성 — 모드 선택 단계 보조 설명
  ///
  /// In ko, this message translates to:
  /// **'모드마다 규칙이 달라요'**
  String get modeSelectHint;

  /// 방 생성 — 경찰과 도둑 모드 카드 설명
  ///
  /// In ko, this message translates to:
  /// **'잡히면 감옥에 갇혀요'**
  String get modeCardCopsAndRobbersDescription;

  /// 방 생성 — 술래잡기 모드 카드 설명
  ///
  /// In ko, this message translates to:
  /// **'감옥 없이 잡히면 바로 끝나요'**
  String get modeCardHideAndSeekDescription;

  /// 방 생성 최종 확인 — 모드 행 라벨
  ///
  /// In ko, this message translates to:
  /// **'모드'**
  String get confirmRowMode;

  /// 공통 — 다음 단계 버튼
  ///
  /// In ko, this message translates to:
  /// **'다음'**
  String get buttonNext;

  /// 구역 미설정 상태에서 다음 단계 진입 시 안내
  ///
  /// In ko, this message translates to:
  /// **'구역 정보를 먼저 설정해주세요'**
  String get errorZoneNotConfigured;

  /// 플레이그라운드 설정 — 화면 안내문
  ///
  /// In ko, this message translates to:
  /// **'게임이 진행될 전체 구역의 크기를 설정해요'**
  String get setupPlaygroundDescription;

  /// 공통 — 완료 버튼
  ///
  /// In ko, this message translates to:
  /// **'완료'**
  String get buttonDone;

  /// 감옥 설정 — 화면 안내문
  ///
  /// In ko, this message translates to:
  /// **'도둑을 잡아둘 감옥의 위치와 크기를 설정해요'**
  String get setupPrisonDescription;

  /// 감옥 설정 시 플레이그라운드 미설정 안내
  ///
  /// In ko, this message translates to:
  /// **'플레이그라운드를 먼저 설정해주세요'**
  String get errorPlaygroundFirst;

  /// 감옥 설정 시 플레이그라운드 범위 이탈 안내
  ///
  /// In ko, this message translates to:
  /// **'감옥이 플레이그라운드 범위를 벗어났어요'**
  String get errorJailOutsidePlayground;

  /// 더미 닉네임 — 곰 (튜토리얼/스켈레톤용)
  ///
  /// In ko, this message translates to:
  /// **'포근포근곰...'**
  String get dummyNicknameBear;

  /// 방 참여 불가 다이얼로그 타이틀
  ///
  /// In ko, this message translates to:
  /// **'방에 참여할 수 없어요'**
  String get errorCannotJoinRoom;

  /// 권한 없음 — 해당 게임 참가자가 아닐 때 안내
  ///
  /// In ko, this message translates to:
  /// **'해당 게임에 참가하지 않은 사용자예요'**
  String get errorNotInGame;

  /// 강퇴 확인 다이얼로그 타이틀
  ///
  /// In ko, this message translates to:
  /// **'{nickname}님을 내보낼까요?'**
  String dialogKickConfirmTitle(String nickname);

  /// 강퇴 확인 다이얼로그 본문
  ///
  /// In ko, this message translates to:
  /// **'강퇴된 유저는 방에서 즉시 내보내져요\n다시 방에 참가하려면 초대코드를 입력해야 해요'**
  String get dialogKickConfirmMessage;

  /// 참가자 강퇴 확정 버튼
  ///
  /// In ko, this message translates to:
  /// **'내보내기'**
  String get buttonKick;

  /// 참가자 강퇴 실패 시 표시되는 에러 메시지
  ///
  /// In ko, this message translates to:
  /// **'강퇴 처리 중 오류가 생겼어요'**
  String get errorKickFailed;

  /// 강퇴 알림 다이얼로그 제목
  ///
  /// In ko, this message translates to:
  /// **'방에서 내보내졌어요'**
  String get dialogKickedFromRoomTitle;

  /// 강퇴 알림 다이얼로그 본문
  ///
  /// In ko, this message translates to:
  /// **'다시 참가하려면 초대코드를 입력해야 해요'**
  String get dialogKickedFromRoomMessage;

  /// 강퇴된 멤버 알림 (placeholder: 강퇴된 닉네임)
  ///
  /// In ko, this message translates to:
  /// **'{kickedNickname}님이 내보내졌어요'**
  String messageMemberKicked(String kickedNickname);

  /// 대기실 퇴장 확인 다이얼로그 타이틀
  ///
  /// In ko, this message translates to:
  /// **'방을 나갈까요?'**
  String get dialogLeaveRoomTitle;

  /// 대기실 퇴장 확인 다이얼로그 본문
  ///
  /// In ko, this message translates to:
  /// **'나가면 다시 초대코드를 입력해야 해요'**
  String get dialogLeaveRoomMessage;

  /// 대기실 퇴장 확정 버튼
  ///
  /// In ko, this message translates to:
  /// **'나가기'**
  String get buttonLeave;

  /// 초대코드 생성 완료 알림 다이얼로그 타이틀
  ///
  /// In ko, this message translates to:
  /// **'초대코드를 생성했어요'**
  String get dialogInviteCodeCreatedTitle;

  /// 초대코드 공유 다이얼로그 본문
  ///
  /// In ko, this message translates to:
  /// **'친구에게 코드를 공유하고 게임에 참여해 보세요!'**
  String get dialogInviteCodeShareMessage;

  /// 초대코드 클립보드 복사 완료 안내
  ///
  /// In ko, this message translates to:
  /// **'코드를 복사했어요'**
  String get messageCodeCopied;

  /// 공유 액션 버튼
  ///
  /// In ko, this message translates to:
  /// **'공유하기'**
  String get buttonShare;

  /// 공통 — 게임 시작 버튼
  ///
  /// In ko, this message translates to:
  /// **'게임 시작'**
  String get buttonStartGame;

  /// 대기실 — 다른 팀 칸 맨 앞 + 칸 라벨. 누르면 그 팀으로 옮긴다 (#661)
  ///
  /// In ko, this message translates to:
  /// **'역할 바꾸기'**
  String get addSlotChangeRole;

  /// 대기실 — 방장이 게임 시작을 누르면 뜨는 확인창 제목 (#661)
  ///
  /// In ko, this message translates to:
  /// **'게임을 시작할까요?'**
  String get dialogStartGameTitle;

  /// 대기실 — 시작 확인창 경찰 캐릭터 아래 인원 (#661)
  ///
  /// In ko, this message translates to:
  /// **'경찰 {count}명'**
  String dialogStartGamePoliceCount(int count);

  /// 술래잡기용 — 대기실 — 시작 확인창 경찰 캐릭터 아래 인원 (#661)
  ///
  /// In ko, this message translates to:
  /// **'술래 {count}명'**
  String dialogStartGamePoliceCountTag(int count);

  /// 대기실 — 시작 확인창 도둑 캐릭터 아래 인원 (#661)
  ///
  /// In ko, this message translates to:
  /// **'도둑 {count}명'**
  String dialogStartGameRobberCount(int count);

  /// 술래잡기용 — 대기실 — 시작 확인창 도둑 캐릭터 아래 인원 (#661)
  ///
  /// In ko, this message translates to:
  /// **'도망자 {count}명'**
  String dialogStartGameRobberCountTag(int count);

  /// 구역 미리보기 페이지 타이틀
  ///
  /// In ko, this message translates to:
  /// **'게임 구역'**
  String get pageZonePreviewTitle;

  /// 구역 미리보기 — 본문 안내
  ///
  /// In ko, this message translates to:
  /// **'현재 설정된 게임 구역이에요'**
  String get zonePreviewSubtitle;

  /// 게임 규칙 다이얼로그 타이틀
  ///
  /// In ko, this message translates to:
  /// **'게임 규칙'**
  String get titleGameRules;

  /// 게임 규칙 — 경찰 승리 조건 도입부
  ///
  /// In ko, this message translates to:
  /// **'경찰은 모든 도둑을 잡아서'**
  String get gameRulesCopGoalPrefix;

  /// 술래잡기용 — 게임 규칙 — 경찰 승리 조건 도입부
  ///
  /// In ko, this message translates to:
  /// **'술래는 모든 도망자를 찾아서'**
  String get gameRulesCopGoalPrefixTag;

  /// 게임 규칙 — 경찰 승리 조건 강조부
  ///
  /// In ko, this message translates to:
  /// **'체포하면,'**
  String get gameRulesCopGoalSuffix;

  /// 술래잡기용 — 게임 규칙 — 경찰 승리 조건 강조부
  ///
  /// In ko, this message translates to:
  /// **'잡으면,'**
  String get gameRulesCopGoalSuffixTag;

  /// 게임 규칙 — 도둑 승리 조건 도입부 (개행 포함)
  ///
  /// In ko, this message translates to:
  /// **'\n도둑은'**
  String get gameRulesRobberGoalPrefix;

  /// 술래잡기용 — 게임 규칙 — 도둑 승리 조건 도입부 (개행 포함)
  ///
  /// In ko, this message translates to:
  /// **'\n도망자는'**
  String get gameRulesRobberGoalPrefixTag;

  /// 게임 규칙 — 도둑 승리 조건 본문
  ///
  /// In ko, this message translates to:
  /// **'제한 시간이 끝날 때까지 버티면'**
  String get gameRulesRobberGoalCondition;

  /// 게임 규칙 — 승리 조건 종결부
  ///
  /// In ko, this message translates to:
  /// **'승리해요'**
  String get gameRulesWinSuffix;

  /// 게임 규칙 — 위치 공유 1줄 (한국어 어순 1행)
  ///
  /// In ko, this message translates to:
  /// **'도둑팀의 위치는'**
  String get gameRulesLocationShareLine1;

  /// 술래잡기용 — 게임 규칙 — 위치 공유 1줄 (한국어 어순 1행)
  ///
  /// In ko, this message translates to:
  /// **'도망자팀의 위치는'**
  String get gameRulesLocationShareLine1Tag;

  /// 게임 규칙 — 위치 공유 2줄 (주기 강조)
  ///
  /// In ko, this message translates to:
  /// **'{minutes}분마다'**
  String gameRulesLocationShareLine2(int minutes);

  /// 술래잡기용 — 게임 규칙 — 위치 공유 2줄 (주기 강조)
  ///
  /// In ko, this message translates to:
  /// **'{minutes}분마다'**
  String gameRulesLocationShareLine2Tag(int minutes);

  /// 게임 규칙 — 위치 공유 3줄 (한국어 어순 종결)
  ///
  /// In ko, this message translates to:
  /// **'경찰팀에게 공유돼요'**
  String get gameRulesLocationShareLine3;

  /// 술래잡기용 — 게임 규칙 — 위치 공유 3줄 (한국어 어순 종결)
  ///
  /// In ko, this message translates to:
  /// **'술래팀에게 공유돼요'**
  String get gameRulesLocationShareLine3Tag;

  /// 게임 규칙 — 구역 이탈 금지 1줄
  ///
  /// In ko, this message translates to:
  /// **'지정된 게임 구역에서 벗어나면 안 돼요'**
  String get gameRulesZoneRuleLine1;

  /// 게임 규칙 — 구역 이탈 금지 2줄 (개행 + 화살표 포함)
  ///
  /// In ko, this message translates to:
  /// **'\n→ 구역 밖으로 나가면 화면이 잠겨요'**
  String get gameRulesZoneRuleLine2;

  /// 게임 규칙 — 핑 앞 조각 (대기실 다이얼로그 4번)
  ///
  /// In ko, this message translates to:
  /// **'지도를 '**
  String get gameRulesPingPrefix;

  /// 게임 규칙 — 핑 강조 조각
  ///
  /// In ko, this message translates to:
  /// **'길게 누르면'**
  String get gameRulesPingHighlight;

  /// 게임 규칙 — 핑 뒤 조각
  ///
  /// In ko, this message translates to:
  /// **' 핑을 찍어 우리 팀에 알릴 수 있어요'**
  String get gameRulesPingSuffix;

  /// 게임 시작 역할 배너 — 팀 이름 위 작은 라벨
  ///
  /// In ko, this message translates to:
  /// **'내 역할'**
  String get startRoleLabel;

  /// 경찰 역할 배너 제목. 줄바꿈 위치 그대로 두 줄로 보인다
  ///
  /// In ko, this message translates to:
  /// **'도둑을 찾아\n모두 체포해요!'**
  String get startTitlePolice;

  /// 술래잡기용 — 경찰 역할 배너 제목. 줄바꿈 위치 그대로 두 줄로 보인다
  ///
  /// In ko, this message translates to:
  /// **'도망자를 찾아\n모두 잡아요!'**
  String get startTitlePoliceTag;

  /// 도둑 역할 배너 제목. 줄바꿈 위치 그대로 두 줄로 보인다
  ///
  /// In ko, this message translates to:
  /// **'경찰을 피해\n끝까지 도망쳐요!'**
  String get startTitleRobber;

  /// 술래잡기용 — 도둑 역할 배너 제목에서 강조색을 넣을 부분. startTitleRobberTag 안의 글자와 같아야 한다
  ///
  /// In ko, this message translates to:
  /// **'숨어요!'**
  String get startTitleRobberAccentTag;

  /// 술래잡기용 — 도둑 역할 배너 제목. 줄바꿈 위치 그대로 두 줄로 보인다
  ///
  /// In ko, this message translates to:
  /// **'술래를 피해\n끝까지 숨어요!'**
  String get startTitleRobberTag;

  /// 경찰 제목에서 강조색으로 칠할 부분. startTitlePolice 안의 글자와 똑같아야 한다
  ///
  /// In ko, this message translates to:
  /// **'체포해요!'**
  String get startTitlePoliceAccent;

  /// 술래잡기용 — 경찰 제목에서 강조색으로 칠할 부분. startTitlePolice 안의 글자와 똑같아야 한다
  ///
  /// In ko, this message translates to:
  /// **'잡아요!'**
  String get startTitlePoliceAccentTag;

  /// 도둑 제목에서 강조색으로 칠할 부분. startTitleRobber 안의 글자와 똑같아야 한다
  ///
  /// In ko, this message translates to:
  /// **'도망쳐요!'**
  String get startTitleRobberAccent;

  /// 역할 배너 설명. role은 팀 이름이며 강조색으로 보인다
  ///
  /// In ko, this message translates to:
  /// **'이번 판은 {role}이에요'**
  String startRoleSentence(String role);

  /// 대기·설명 화면 큰 남은 시간 위 라벨 (경찰·도둑 공통)
  ///
  /// In ko, this message translates to:
  /// **'경찰 출동까지'**
  String get startWaitCountdownLabel;

  /// 술래잡기용 — 대기·설명 화면 큰 남은 시간 위 라벨 (경찰·도둑 공통)
  ///
  /// In ko, this message translates to:
  /// **'술래 출동까지'**
  String get startWaitCountdownLabelTag;

  /// 출동 뒤 규칙 다시 보기에서 카운트다운 자리의 남은 게임 시간 위 라벨
  ///
  /// In ko, this message translates to:
  /// **'남은 게임 시간'**
  String get startGameTimeLeftLabel;

  /// 경찰 대기 화면 제목
  ///
  /// In ko, this message translates to:
  /// **'도둑이 도망치는 중이에요!'**
  String get startWaitPoliceTitle;

  /// 술래잡기용 — 경찰 대기 화면 제목
  ///
  /// In ko, this message translates to:
  /// **'도망자가 숨는 중이에요!'**
  String get startWaitPoliceTitleTag;

  /// 도둑 설명 화면 제목
  ///
  /// In ko, this message translates to:
  /// **'경찰에게서 멀어지세요!'**
  String get startWaitRobberTitle;

  /// 술래잡기용 — 도둑 설명 화면 제목
  ///
  /// In ko, this message translates to:
  /// **'술래에게서 멀어지세요!'**
  String get startWaitRobberTitleTag;

  /// 대기·설명 장면 미션 카드 라벨 (경찰)
  ///
  /// In ko, this message translates to:
  /// **'경찰 팀 미션'**
  String get startMissionPoliceLabel;

  /// 술래잡기용 — 대기·설명 장면 미션 카드 라벨 (경찰)
  ///
  /// In ko, this message translates to:
  /// **'술래 팀 미션'**
  String get startMissionPoliceLabelTag;

  /// 대기·설명 장면 미션 카드 라벨 (도둑)
  ///
  /// In ko, this message translates to:
  /// **'도둑 팀 미션'**
  String get startMissionRobberLabel;

  /// 술래잡기용 — 대기·설명 장면 미션 카드 라벨 (도둑)
  ///
  /// In ko, this message translates to:
  /// **'도망자 팀 미션'**
  String get startMissionRobberLabelTag;

  /// 대기·설명 장면 미션 카드 본문 (경찰)
  ///
  /// In ko, this message translates to:
  /// **'도둑을 찾아 QR로 모두 체포하세요'**
  String get startMissionPolice;

  /// 술래잡기용 — 대기·설명 장면 미션 카드 본문 (경찰)
  ///
  /// In ko, this message translates to:
  /// **'도망자를 찾아 QR로 모두 잡아요'**
  String get startMissionPoliceTag;

  /// 대기·설명 장면 미션 카드 본문 (도둑)
  ///
  /// In ko, this message translates to:
  /// **'게임이 끝날 때까지 잡히지 말고 도망치세요'**
  String get startMissionRobber;

  /// 도둑 설명 화면 맨 아래 — 화면을 누르면 닫히고 지도로 간다는 안내
  ///
  /// In ko, this message translates to:
  /// **'화면을 누르면 지도로 가요'**
  String get startExplainerTapHint;

  /// 대기·설명 장면 게임 안내 카드에 공지가 나올 때의 라벨(공지는 개수를 몰라 번호 없이)
  ///
  /// In ko, this message translates to:
  /// **'게임 안내'**
  String get startGuideLabel;

  /// 경찰 대기·도둑 설명 화면과 규칙 다시 보기의 회전 규칙 번호
  ///
  /// In ko, this message translates to:
  /// **'게임 안내 {current}/{total}'**
  String startRulesCounter(int current, int total);

  /// 규칙 — 경찰 QR 체포
  ///
  /// In ko, this message translates to:
  /// **'도둑의 QR을 스캔하면 체포돼요'**
  String get startRuleQrArrest;

  /// 술래잡기용 — 규칙 — 경찰 QR 체포
  ///
  /// In ko, this message translates to:
  /// **'도망자의 QR을 스캔하면 잡아요'**
  String get startRuleQrArrestTag;

  /// 규칙 — 핑(같은 팀에만 보임)
  ///
  /// In ko, this message translates to:
  /// **'지도를 길게 누르면 핑을 찍어 우리 팀에 알릴 수 있어요'**
  String get startRulePing;

  /// 규칙(경찰 시점) — 도둑 위치 주기 공개, minutes = 방 설정
  ///
  /// In ko, this message translates to:
  /// **'도둑 위치는 {minutes}분마다 경찰에게 공개돼요'**
  String startRuleRobberReveal(int minutes);

  /// 술래잡기용 — 규칙(경찰 시점) — 도둑 위치 주기 공개, minutes = 방 설정
  ///
  /// In ko, this message translates to:
  /// **'도망자 위치는 {minutes}분마다 술래에게 공개돼요'**
  String startRuleRobberRevealTag(int minutes);

  /// 규칙 — 구역 이탈 시 화면 잠김
  ///
  /// In ko, this message translates to:
  /// **'구역 밖으로 나가면 화면이 잠겨요'**
  String get startRuleZoneLock;

  /// 규칙(도둑 시점) — QR 스캔되면 잡힘
  ///
  /// In ko, this message translates to:
  /// **'경찰이 내 QR을 스캔하면 잡혀요'**
  String get startRuleQrCaught;

  /// 술래잡기용 — 규칙(도둑 시점) — QR 스캔되면 잡힘
  ///
  /// In ko, this message translates to:
  /// **'술래가 내 QR을 스캔하면 잡혀요'**
  String get startRuleQrCaughtTag;

  /// 규칙(도둑 시점) — 내 위치 주기 공개
  ///
  /// In ko, this message translates to:
  /// **'내 위치는 {minutes}분마다 경찰에게 공개돼요'**
  String startRuleMyReveal(int minutes);

  /// 술래잡기용 — 규칙(도둑 시점) — 내 위치 주기 공개
  ///
  /// In ko, this message translates to:
  /// **'내 위치는 {minutes}분마다 술래에게 공개돼요'**
  String startRuleMyRevealTag(int minutes);

  /// 규칙(도둑 시점) — 탈옥. 3초는 JailEscapeDetector.minOutsideDuration
  ///
  /// In ko, this message translates to:
  /// **'잡히면 감옥에 들어갔다가 밖으로 나가 3초가 지나면 탈옥돼요'**
  String get startRuleJailbreak;

  /// 규칙 다시 보기 1 — 승리 조건
  ///
  /// In ko, this message translates to:
  /// **'경찰은 모든 도둑을 체포하면, 도둑은 제한 시간이 끝날 때까지 버티면 승리해요'**
  String get startRuleWin;

  /// 술래잡기용 — 규칙 다시 보기 1 — 승리 조건
  ///
  /// In ko, this message translates to:
  /// **'술래는 모든 도망자를 잡으면, 도망자는 제한 시간이 끝날 때까지 버티면 승리해요'**
  String get startRuleWinTag;

  /// 규칙 다시 보기 2 — 위치 공유 주기
  ///
  /// In ko, this message translates to:
  /// **'도둑팀의 위치는 {minutes}분마다 경찰팀에게 공유돼요'**
  String startRuleTeamReveal(int minutes);

  /// 술래잡기용 — 규칙 다시 보기 2 — 위치 공유 주기
  ///
  /// In ko, this message translates to:
  /// **'도망자팀의 위치는 {minutes}분마다 술래팀에게 공유돼요'**
  String startRuleTeamRevealTag(int minutes);

  /// 규칙 다시 보기 3 — 구역
  ///
  /// In ko, this message translates to:
  /// **'지정된 게임 구역에서 벗어나면 안 돼요. 구역 밖으로 나가면 화면이 잠겨요'**
  String get startRuleZone;

  /// 규칙 다시 보기 6 — 탈옥(팀 공통 시점)
  ///
  /// In ko, this message translates to:
  /// **'잡힌 도둑은 감옥에 들어갔다가 밖으로 나가 3초가 지나면 탈옥해요'**
  String get startRuleJailbreakReplay;

  /// 출동 카운팅 화면 마지막 큰 글자 (5·4·3·2·1 다음)
  ///
  /// In ko, this message translates to:
  /// **'출동!'**
  String get dispatchCountdownGo;

  /// ⓘ 위치 1회 안내 — 위쪽 공지 배너
  ///
  /// In ko, this message translates to:
  /// **'규칙은 오른쪽 위 ⓘ에서 다시 볼 수 있어요'**
  String get startRulesHint;

  /// 공통 — 인원수 단위 (명)
  ///
  /// In ko, this message translates to:
  /// **'명'**
  String get unitPerson;

  /// 공통 — 시간 단위 (분)
  ///
  /// In ko, this message translates to:
  /// **'분'**
  String get unitMinutes;

  /// 게임 설정 — 위치 공유 비활성 경고
  ///
  /// In ko, this message translates to:
  /// **'도둑의 위치가 공유되지 않아요!'**
  String get gameSettingNoLocationShareWarning;

  /// 술래잡기용 — 게임 설정 — 위치 공유 비활성 경고
  ///
  /// In ko, this message translates to:
  /// **'도망자의 위치가 공유되지 않아요!'**
  String get gameSettingNoLocationShareWarningTag;

  /// 게임 설정 — 경찰 출동 시간 prefix
  ///
  /// In ko, this message translates to:
  /// **'도둑 시작 후'**
  String get gameSettingPoliceStartPrefix;

  /// 술래잡기용 — 게임 설정 — 경찰 출동 시간 prefix
  ///
  /// In ko, this message translates to:
  /// **'도망자 시작 후'**
  String get gameSettingPoliceStartPrefixTag;

  /// 게임 설정 — 경찰 출동 시간 suffix
  ///
  /// In ko, this message translates to:
  /// **'뒤'**
  String get gameSettingPoliceStartSuffix;

  /// 방 생성 — 상한을 넘는 입력을 막았을 때 안내 (max 는 단위 포함, 예: 50명)
  ///
  /// In ko, this message translates to:
  /// **'최대 {max}까지 설정할 수 있어요'**
  String warnMaxReached(String max);

  /// 방 생성 — 게임 시간 범위 경고
  ///
  /// In ko, this message translates to:
  /// **'게임 시간은 {min}분부터 {max}분까지 설정할 수 있어요'**
  String warnRoundDurationRange(int min, int max);

  /// 방 생성 — 위치 공유·경찰 시작이 게임 시간 이상일 때 경고
  ///
  /// In ko, this message translates to:
  /// **'게임 시간보다 짧게 설정해 주세요'**
  String get warnShorterThanRoundDuration;

  /// 방 생성 — 경찰 시작 시간 하한 경고
  ///
  /// In ko, this message translates to:
  /// **'경찰 시작 시간은 1분부터 설정할 수 있어요'**
  String get warnPoliceWaitMin;

  /// 술래잡기용 — 방 생성 — 경찰 시작 시간 하한 경고
  ///
  /// In ko, this message translates to:
  /// **'술래 시작 시간은 1분부터 설정할 수 있어요'**
  String get warnPoliceWaitMinTag;

  /// 방 생성 — 구역을 그리다 나갈 때 확인 타이틀
  ///
  /// In ko, this message translates to:
  /// **'방 만들기를 그만할까요?'**
  String get dialogQuitCreationTitle;

  /// 방 생성 — 이탈 확인 본문
  ///
  /// In ko, this message translates to:
  /// **'그리던 구역은 사라져요'**
  String get dialogQuitCreationMessage;

  /// 방 생성 — 이탈 확인의 계속 버튼
  ///
  /// In ko, this message translates to:
  /// **'계속 만들기'**
  String get buttonKeepCreating;

  /// 방 생성 — 이탈 확인의 그만 버튼
  ///
  /// In ko, this message translates to:
  /// **'그만하기'**
  String get buttonQuitCreation;

  /// 대기실 설정 카드 섹션 타이틀
  ///
  /// In ko, this message translates to:
  /// **'설정'**
  String get sectionTitleSettings;

  /// 대기실 설정 카드의 참여 인원 라벨
  ///
  /// In ko, this message translates to:
  /// **'참여 인원'**
  String get labelParticipantCount;

  /// 게임 설정 — 라운드 제한 시간 라벨
  ///
  /// In ko, this message translates to:
  /// **'게임 시간'**
  String get fieldRoundTimeLimit;

  /// 게임 설정 — 위치 공유 간격 라벨
  ///
  /// In ko, this message translates to:
  /// **'도둑 위치 공유 간격'**
  String get fieldLocationShareInterval;

  /// 술래잡기용 — 게임 설정 — 위치 공유 간격 라벨
  ///
  /// In ko, this message translates to:
  /// **'도망자 위치 공유 간격'**
  String get fieldLocationShareIntervalTag;

  /// 게임 설정 — 경찰 출동 시간 라벨
  ///
  /// In ko, this message translates to:
  /// **'경찰 시작 시간'**
  String get fieldPoliceDispatchTime;

  /// 술래잡기용 — 게임 설정 — 경찰 출동 시간 라벨
  ///
  /// In ko, this message translates to:
  /// **'술래 시작 시간'**
  String get fieldPoliceDispatchTimeTag;

  /// 팀 섹션 — 현재 인원수 표기
  ///
  /// In ko, this message translates to:
  /// **'현재 인원 {count}명'**
  String teamSectionCurrentCount(int count);

  /// 대기실 구역 카드 섹션 타이틀
  ///
  /// In ko, this message translates to:
  /// **'구역'**
  String get sectionTitleZone;

  /// 로그아웃 처리 중 일반 오류 안내
  ///
  /// In ko, this message translates to:
  /// **'로그아웃 중 오류가 생겼어요'**
  String get errorLogoutGeneric;

  /// Firebase 인증 — 사용자 정보 조회 실패
  ///
  /// In ko, this message translates to:
  /// **'로그인 정보를 가져올 수 없어요. 다시 시도해주세요'**
  String get errorAuthUserNotFound;

  /// Firebase 인증 — 토큰 발급 실패
  ///
  /// In ko, this message translates to:
  /// **'인증에 실패했어요. 다시 시도해주세요'**
  String get errorAuthTokenIssueFailed;

  /// Firebase 인증 — 토큰 검증 실패
  ///
  /// In ko, this message translates to:
  /// **'로그인 정보가 만료됐어요. 다시 로그인해주세요'**
  String get errorAuthTokenValidationFailed;

  /// Firebase 인증 — 잘못된 인증 정보
  ///
  /// In ko, this message translates to:
  /// **'잘못된 인증 정보예요'**
  String get errorAuthInvalidCredential;

  /// Firebase 인증 — 비활성화된 계정
  ///
  /// In ko, this message translates to:
  /// **'비활성화된 계정이에요'**
  String get errorAuthAccountDisabled;

  /// Firebase 인증 — 요청 과다 (rate limit)
  ///
  /// In ko, this message translates to:
  /// **'요청이 너무 많아요. 잠시 후 다시 시도해주세요'**
  String get errorAuthTooManyRequests;

  /// Firebase 인증 — 비활성화된 로그인 방법
  ///
  /// In ko, this message translates to:
  /// **'이 로그인 방법은 현재 사용할 수 없어요'**
  String get errorAuthSignInMethodUnavailable;

  /// Firebase 인증 — 설정 오류 (API 키 등)
  ///
  /// In ko, this message translates to:
  /// **'일시적인 오류가 생겼어요. 잠시 후 다시 시도해주세요'**
  String get errorAuthFirebaseConfig;

  /// Firebase 인증 — 내부 오류
  ///
  /// In ko, this message translates to:
  /// **'일시적인 오류가 생겼어요. 잠시 후 다시 시도해주세요'**
  String get errorAuthFirebaseInternal;

  /// Firebase 인증 — 특정 provider 로그인 실패 (Google/Apple 등)
  ///
  /// In ko, this message translates to:
  /// **'{provider} 로그인에 실패했어요. 다시 시도해주세요'**
  String errorAuthProviderLoginFailed(String provider);

  /// Firebase 인증 — 일반 로그인 실패 (provider 미지정)
  ///
  /// In ko, this message translates to:
  /// **'로그인에 실패했어요. 다시 시도해주세요'**
  String get errorAuthLoginFailed;

  /// 마케팅 정보 수신 동의 링크 라벨
  ///
  /// In ko, this message translates to:
  /// **'마케팅 정보 수신'**
  String get linkMarketingConsent;

  /// 약관 동의 페이지 — 동의 후 시작 버튼
  ///
  /// In ko, this message translates to:
  /// **'동의하고 시작하기'**
  String get agreementPageAgreeButton;

  /// 약관 동의 페이지 — 본문 타이틀
  ///
  /// In ko, this message translates to:
  /// **'서비스 이용을 위해\n약관에 동의해주세요'**
  String get agreementPageTitle;

  /// 약관 동의 페이지 — 필수 약관 안내
  ///
  /// In ko, this message translates to:
  /// **'필수 약관에 모두 동의해야 서비스를 이용하실 수 있어요'**
  String get agreementPageRequiredNotice;

  /// 네트워크 미연결 시 표시되는 안내 (약관 동의/스플래시 등 공용)
  ///
  /// In ko, this message translates to:
  /// **'아직 네트워크에 연결되지 않았어요'**
  String get errorNetworkNotConnected;

  /// 필수 약관 미동의 안내
  ///
  /// In ko, this message translates to:
  /// **'필수 약관에 모두 동의해주세요'**
  String get errorRequiredAgreementsMissing;

  /// 회원 탈퇴 완료 토스트
  ///
  /// In ko, this message translates to:
  /// **'회원탈퇴를 완료했어요'**
  String get messageAccountDeleted;

  /// 만 14세 이상 확인 다이얼로그 타이틀
  ///
  /// In ko, this message translates to:
  /// **'만 14세 이상이신가요?'**
  String get dialogAge14ConfirmTitle;

  /// 만 14세 이상 확인 다이얼로그 본문
  ///
  /// In ko, this message translates to:
  /// **'경찰과 도둑은 만 14세 이상만 가입할 수 있어요\n입력한 정보는 나이 확인에만 써요'**
  String get dialogAge14ConfirmMessage;

  /// 로그인 처리 중 발생한 일반 오류
  ///
  /// In ko, this message translates to:
  /// **'로그인 중 오류가 생겼어요'**
  String get errorLoginGeneric;

  /// Apple 로그인 전용 오류 메시지
  ///
  /// In ko, this message translates to:
  /// **'Apple 로그인 중 오류가 생겼어요'**
  String get errorAppleLoginFailed;

  /// 만 14세 미만 가입 차단 안내
  ///
  /// In ko, this message translates to:
  /// **'만 14세 미만은 서비스를 이용할 수 없어요'**
  String get errorAgeRestrictionUnder14;

  /// 로그인 페이지 로고 아래 표시되는 앱 한 줄 소개 카피
  ///
  /// In ko, this message translates to:
  /// **'실시간 GPS 기반 오프라인 추격 레이스'**
  String get loginPageTagline;

  /// 로그인 페이지 약관 안내 접두사 (예: '로그인 시 ~ 에 동의합니다')
  ///
  /// In ko, this message translates to:
  /// **'로그인 시'**
  String get loginPageAgreementPrefix;

  /// 공통 — 개인정보 처리방침 링크 텍스트
  ///
  /// In ko, this message translates to:
  /// **'개인정보 처리방침'**
  String get linkPrivacyPolicy;

  /// 공통 — 이용약관 링크 텍스트
  ///
  /// In ko, this message translates to:
  /// **'이용약관'**
  String get linkTermsOfService;

  /// 공통 — 위치정보 이용약관 링크 텍스트
  ///
  /// In ko, this message translates to:
  /// **'위치정보 이용약관'**
  String get linkLocationTerms;

  /// 로그인 페이지 약관 안내 접미사
  ///
  /// In ko, this message translates to:
  /// **'에 동의해요'**
  String get loginPageAgreementSuffix;

  /// 닉네임 저장 완료 토스트
  ///
  /// In ko, this message translates to:
  /// **'닉네임이 저장되었어요'**
  String get messageNicknameSaved;

  /// 닉네임 설정 페이지 — 메인 타이틀
  ///
  /// In ko, this message translates to:
  /// **'닉네임을 설정해요'**
  String get nicknameSetupTitle;

  /// 닉네임 설정 페이지 — 보조 안내문
  ///
  /// In ko, this message translates to:
  /// **'서비스 내에서 계속 사용될 닉네임이에요\n1~10글자로 생성할 수 있어요'**
  String get nicknameSetupSubtitle;

  /// 공통 — 닉네임 입력 필드 placeholder
  ///
  /// In ko, this message translates to:
  /// **'닉네임을 입력하세요'**
  String get fieldNicknameHint;

  /// 닉네임 중복 확인 버튼
  ///
  /// In ko, this message translates to:
  /// **'중복 확인'**
  String get buttonCheckNicknameDuplicate;

  /// 닉네임 검증 — 글자 수 부족
  ///
  /// In ko, this message translates to:
  /// **'1글자 미만의 닉네임은 사용할 수 없어요'**
  String get errorNicknameTooShort;

  /// 닉네임 검증 — 이미 사용 중
  ///
  /// In ko, this message translates to:
  /// **'중복된 닉네임이에요. 다른 닉네임을 입력하세요'**
  String get errorNicknameDuplicated;

  /// 닉네임 검증 — 금칙어 포함
  ///
  /// In ko, this message translates to:
  /// **'사용할 수 없는 표현이 들어 있어요. 다른 닉네임을 입력하세요'**
  String get errorNicknameBannedWord;

  /// 닉네임 검증 — 사용 가능
  ///
  /// In ko, this message translates to:
  /// **'사용 가능한 닉네임이에요'**
  String get nicknameAvailable;

  /// 스플래시 — 자동 로그인 진행 안내
  ///
  /// In ko, this message translates to:
  /// **'다시 현장으로 복귀 중...'**
  String get splashReturningToScene;

  /// 네트워크 연결 실패 다이얼로그 타이틀
  ///
  /// In ko, this message translates to:
  /// **'네트워크 연결 실패'**
  String get dialogNetworkConnectionFailedTitle;

  /// 스플래시 — 오프라인 다이얼로그 본문 (스플래시 화면 본문 splashOfflineMessage와 별개)
  ///
  /// In ko, this message translates to:
  /// **'인터넷 연결을 확인한 후\n다시 시도해주세요'**
  String get dialogSplashOfflineMessage;

  /// 스플래시 — 대기 안내
  ///
  /// In ko, this message translates to:
  /// **'잠시만 기다려주세요'**
  String get splashPleaseWait;

  /// 스플래시 — 제작 크레딧 태그라인
  ///
  /// In ko, this message translates to:
  /// **'by 동심지키미'**
  String get splashCreditTag;

  /// 스플래시 — 오프라인 상태 타이틀
  ///
  /// In ko, this message translates to:
  /// **'인터넷 연결이 필요해요'**
  String get splashOfflineTitle;

  /// 스플래시 — 오프라인 상태 본문
  ///
  /// In ko, this message translates to:
  /// **'연결 상태를 확인한 후\n다시 시도해주세요'**
  String get splashOfflineMessage;

  /// 원인을 특정할 수 없는 일반 오류 메시지 (auth fallback 등)
  ///
  /// In ko, this message translates to:
  /// **'알 수 없는 오류가 생겼어요'**
  String get errorUnknown;

  /// 로그아웃 실패 안내
  ///
  /// In ko, this message translates to:
  /// **'로그아웃에 실패했어요'**
  String get errorLogoutFailed;

  /// 약관 — 전체 동의 체크박스 라벨
  ///
  /// In ko, this message translates to:
  /// **'전체 동의'**
  String get agreementAllCheckboxLabel;

  /// 약관 항목 — 필수 태그
  ///
  /// In ko, this message translates to:
  /// **'[필수]'**
  String get agreementItemRequiredTag;

  /// 약관 항목 — 선택 태그
  ///
  /// In ko, this message translates to:
  /// **'[선택]'**
  String get agreementItemOptionalTag;

  /// 게임 종료 시 화면 상단에 표시되는 배너 타이틀
  ///
  /// In ko, this message translates to:
  /// **'게임 종료!'**
  String get gameOverBannerTitle;

  /// 게임 종료 사유 — 도둑 전원 체포로 종료
  ///
  /// In ko, this message translates to:
  /// **'도둑이 모두 체포됐어요!'**
  String get gameOverReasonAllArrested;

  /// 술래잡기용 — 게임 종료 사유 — 도둑 전원 체포로 종료
  ///
  /// In ko, this message translates to:
  /// **'도망자가 모두 잡혔어요!'**
  String get gameOverReasonAllArrestedTag;

  /// 게임 종료 사유 — 제한 시간 만료
  ///
  /// In ko, this message translates to:
  /// **'제한 시간이 끝났어요!'**
  String get gameOverReasonTimeUp;

  /// 게임 종료 사유 — 경찰 전원 퇴장(몰수)으로 도둑 승리
  ///
  /// In ko, this message translates to:
  /// **'경찰이 모두 퇴장했어요!'**
  String get gameOverReasonPoliceForfeited;

  /// 술래잡기용 — 게임 종료 사유 — 경찰 전원 퇴장(몰수)으로 도둑 승리
  ///
  /// In ko, this message translates to:
  /// **'술래가 모두 퇴장했어요!'**
  String get gameOverReasonPoliceForfeitedTag;

  /// 게임 종료 사유 — 도둑 전원 퇴장(몰수)으로 경찰 승리
  ///
  /// In ko, this message translates to:
  /// **'도둑이 모두 퇴장했어요!'**
  String get gameOverReasonRobberForfeited;

  /// 술래잡기용 — 게임 종료 사유 — 도둑 전원 퇴장(몰수)으로 경찰 승리
  ///
  /// In ko, this message translates to:
  /// **'도망자가 모두 퇴장했어요!'**
  String get gameOverReasonRobberForfeitedTag;

  /// GAME_OVER 소켓 이벤트 유실 등으로 승패/통계 정보를 복구할 수 없을 때 표시하는 중립 종료 메시지
  ///
  /// In ko, this message translates to:
  /// **'게임이 끝났어요'**
  String get gameOverFallbackMessage;

  /// 경찰 팀 라벨 (팀명)
  ///
  /// In ko, this message translates to:
  /// **'경찰팀'**
  String get gameTeamCop;

  /// 도둑 팀 라벨 (팀명)
  ///
  /// In ko, this message translates to:
  /// **'도둑팀'**
  String get gameTeamRobber;

  /// 술래잡기 술래 팀 라벨 (팀명, 임시 이름)
  ///
  /// In ko, this message translates to:
  /// **'술래팀'**
  String get gameTeamSeeker;

  /// 술래잡기 도망자 팀 라벨 (팀명, 임시 이름)
  ///
  /// In ko, this message translates to:
  /// **'도망자팀'**
  String get gameTeamHider;

  /// 게임 결과 — 승리
  ///
  /// In ko, this message translates to:
  /// **'승리'**
  String get gameResultWin;

  /// 게임 결과 — 패배
  ///
  /// In ko, this message translates to:
  /// **'패배'**
  String get gameResultLose;

  /// 게임 종료 다이얼로그 메시지 — 승리팀 안내
  ///
  /// In ko, this message translates to:
  /// **'{winnerTeamLabel}의 승리예요!'**
  String messageGameOverWinner(Object winnerTeamLabel);

  /// 경찰 역할 단일 라벨 (닉네임 누락 시 fallback 포함)
  ///
  /// In ko, this message translates to:
  /// **'경찰'**
  String get gameRoleCopLabel;

  /// 도둑 역할 단일 라벨 (닉네임 누락 시 fallback 포함)
  ///
  /// In ko, this message translates to:
  /// **'도둑'**
  String get gameRoleRobberLabel;

  /// 술래잡기 술래 역할 단일 라벨 (임시 이름)
  ///
  /// In ko, this message translates to:
  /// **'술래'**
  String get gameRoleSeekerLabel;

  /// 술래잡기 도망자 역할 단일 라벨 (임시 이름)
  ///
  /// In ko, this message translates to:
  /// **'도망자'**
  String get gameRoleHiderLabel;

  /// 게임 모드 이름 — 경찰과 도둑
  ///
  /// In ko, this message translates to:
  /// **'경찰과 도둑'**
  String get gameModeCopsAndRobbers;

  /// 게임 모드 이름 — 술래잡기
  ///
  /// In ko, this message translates to:
  /// **'술래잡기'**
  String get gameModeHideAndSeek;

  /// 게임 모드 이름 — 좀비
  ///
  /// In ko, this message translates to:
  /// **'좀비'**
  String get gameModeZombie;

  /// 좀비 모드의 경찰 팀 표시 이름
  ///
  /// In ko, this message translates to:
  /// **'좀비팀'**
  String get gameTeamZombie;

  /// 좀비 모드의 도둑 팀 표시 이름
  ///
  /// In ko, this message translates to:
  /// **'생존자팀'**
  String get gameTeamSurvivor;

  /// 좀비 모드의 경찰 역할 라벨
  ///
  /// In ko, this message translates to:
  /// **'좀비'**
  String get gameRoleZombieLabel;

  /// 좀비 모드의 도둑 역할 라벨
  ///
  /// In ko, this message translates to:
  /// **'생존자'**
  String get gameRoleSurvivorLabel;

  /// 게임 모드 이름 — 현상수배
  ///
  /// In ko, this message translates to:
  /// **'현상수배'**
  String get gameModeWanted;

  /// 현상수배의 쫓는 쪽(경찰 팀) 표시 이름
  ///
  /// In ko, this message translates to:
  /// **'보안관'**
  String get gameRoleSheriffLabel;

  /// 현상수배의 쫓기는 쪽(도둑 팀) 표시 이름
  ///
  /// In ko, this message translates to:
  /// **'수배범'**
  String get gameRoleWantedLabel;

  /// 체포 실패 — 경찰 대기 시간 중
  ///
  /// In ko, this message translates to:
  /// **'경찰 대기 시간 중에는 도둑을 체포할 수 없어요'**
  String get errorCannotArrestDuringWait;

  /// 술래잡기용 — 체포 실패 — 경찰 대기 시간 중
  ///
  /// In ko, this message translates to:
  /// **'술래 대기 시간 중에는 도망자를 잡을 수 없어요'**
  String get errorCannotArrestDuringWaitTag;

  /// 도둑 수배 QR 스캐너 페이지 타이틀
  ///
  /// In ko, this message translates to:
  /// **'도둑의 수배 QR을 스캔하세요'**
  String get qrScannerWantedRobberTitle;

  /// 술래잡기용 — 도둑 수배 QR 스캐너 페이지 타이틀
  ///
  /// In ko, this message translates to:
  /// **'도망자의 QR을 스캔하세요'**
  String get qrScannerWantedRobberTitleTag;

  /// QR 스캔 실패 — QR 만료
  ///
  /// In ko, this message translates to:
  /// **'만료된 QR이에요. QR 새로고침을 요청하세요'**
  String get errorExpiredQr;

  /// 체포 실패 — 이미 체포된 도둑
  ///
  /// In ko, this message translates to:
  /// **'이미 체포된 도둑이에요'**
  String get errorAlreadyArrested;

  /// 술래잡기용 — 체포 실패 — 이미 체포된 도둑
  ///
  /// In ko, this message translates to:
  /// **'이미 잡힌 도망자예요'**
  String get errorAlreadyArrestedTag;

  /// 체포된 도둑에게 표시되는 잠금 오버레이 타이틀
  ///
  /// In ko, this message translates to:
  /// **'체포되었어요!'**
  String get gameArrestOverlayTitle;

  /// 체포 잠금 오버레이 안내 본문
  ///
  /// In ko, this message translates to:
  /// **'감옥에 들어갔다가 벗어나면 자동으로 탈옥해요\n자동 탈옥이 안 되면 아래 버튼을 눌러 주세요'**
  String get gameArrestOverlayMessage;

  /// 술래잡기에서 잡힌 도망자에게 보이는 관전 오버레이 타이틀
  ///
  /// In ko, this message translates to:
  /// **'잡혔어요'**
  String get gameArrestOverlayTitleTag;

  /// 술래잡기에서 잡힌 도망자에게 보이는 관전 오버레이 본문 (탈출 없음)
  ///
  /// In ko, this message translates to:
  /// **'게임이 끝날 때까지 지켜볼 수 있어요'**
  String get gameArrestOverlayMessageTag;

  /// 자동 탈옥 실패에 대비한 수동 탈옥 버튼
  ///
  /// In ko, this message translates to:
  /// **'탈옥하기'**
  String get gameArrestOverlayEscapeCompleteButton;

  /// 공통 — 탈옥 액션 버튼 라벨
  ///
  /// In ko, this message translates to:
  /// **'탈옥'**
  String get buttonEscape;

  /// 공통 — 부정 응답 버튼
  ///
  /// In ko, this message translates to:
  /// **'아니요'**
  String get buttonNo;

  /// 게임 종료 결과 다이얼로그의 체포 횟수 라벨
  ///
  /// In ko, this message translates to:
  /// **'체포 횟수'**
  String get labelArrestCount;

  /// 술래잡기용 — 게임 종료 결과 다이얼로그의 체포 횟수 라벨
  ///
  /// In ko, this message translates to:
  /// **'잡은 횟수'**
  String get labelArrestCountTag;

  /// 게임 종료 결과 — 남은 도둑 라벨
  ///
  /// In ko, this message translates to:
  /// **'남은 도둑'**
  String get fieldRemainingRobbers;

  /// 술래잡기용 — 게임 종료 결과 — 남은 도둑 라벨
  ///
  /// In ko, this message translates to:
  /// **'남은 도망자'**
  String get fieldRemainingRobbersTag;

  /// 게임 종료 결과 — 게임 진행 시간 라벨
  ///
  /// In ko, this message translates to:
  /// **'게임 진행 시간'**
  String get fieldGamePlaytime;

  /// 공통 — 홈 화면으로 이동 버튼
  ///
  /// In ko, this message translates to:
  /// **'홈으로'**
  String get buttonGoHome;

  /// 공통 — 다시 플레이 버튼
  ///
  /// In ko, this message translates to:
  /// **'한 번 더'**
  String get buttonPlayAgain;

  /// 내 기록 — 저장 실패 스낵바
  ///
  /// In ko, this message translates to:
  /// **'저장에 실패했어요'**
  String get messageSaveFailed;

  /// 게임 종료 결과 이미지 저장/공유 선택 다이얼로그 제목
  ///
  /// In ko, this message translates to:
  /// **'이미지를 어떻게 할까요?'**
  String get dialogImageActionTitle;

  /// 게임 종료 결과 이미지 저장 버튼
  ///
  /// In ko, this message translates to:
  /// **'저장하기'**
  String get buttonSaveImage;

  /// 게임 종료 결과 이미지 저장 완료 스낵바
  ///
  /// In ko, this message translates to:
  /// **'이미지를 저장했어요'**
  String get messageImageSaved;

  /// 내 기록 — 공유 완료 스낵바
  ///
  /// In ko, this message translates to:
  /// **'공유했어요'**
  String get messageShareComplete;

  /// 내 기록 — 경로가 없을 때 표시
  ///
  /// In ko, this message translates to:
  /// **'이동 기록 없음'**
  String get labelNoRoute;

  /// 게임 종료 결과 — 전체(팀) 통계 탭 라벨
  ///
  /// In ko, this message translates to:
  /// **'전체'**
  String get tabResultTeam;

  /// 게임 종료 결과 — 개인 기록 탭 라벨
  ///
  /// In ko, this message translates to:
  /// **'개인'**
  String get tabResultMine;

  /// 게임 종료 결과 개인 탭 — 내 닉네임 행 라벨
  ///
  /// In ko, this message translates to:
  /// **'닉네임'**
  String get labelNickname;

  /// No description provided for @labelUnknownUser.
  ///
  /// In ko, this message translates to:
  /// **'알수없음'**
  String get labelUnknownUser;

  /// 게임 종료 결과 개인 탭 — 경찰 본인이 체포한 횟수. 전체 탭의 팀 합계(labelArrestCount)와 구분
  ///
  /// In ko, this message translates to:
  /// **'내 체포 횟수'**
  String get labelMyArrestCount;

  /// 술래잡기용 — 게임 종료 결과 개인 탭 — 경찰 본인이 체포한 횟수. 전체 탭의 팀 합계(labelArrestCount)와 구분
  ///
  /// In ko, this message translates to:
  /// **'내가 잡은 횟수'**
  String get labelMyArrestCountTag;

  /// 게임 종료 결과 개인 탭 — 내 체포 ÷ 팀 총 체포 (정수 %)
  ///
  /// In ko, this message translates to:
  /// **'팀 체포 기여도'**
  String get labelTeamArrestShare;

  /// 술래잡기용 — 게임 종료 결과 개인 탭 — 내 체포 ÷ 팀 총 체포 (정수 %)
  ///
  /// In ko, this message translates to:
  /// **'팀 잡기 기여도'**
  String get labelTeamArrestShareTag;

  /// 게임 종료 결과 개인 탭 — 도둑 본인이 잡힌 횟수
  ///
  /// In ko, this message translates to:
  /// **'잡힌 횟수'**
  String get labelMyArrestedCount;

  /// 게임 종료 결과 개인 탭 — 도둑의 종료 시점 상태 라벨 (값은 statusAlive/statusJailed)
  ///
  /// In ko, this message translates to:
  /// **'종료 시점 상태'**
  String get labelFinalStatus;

  /// 게임 종료 결과 카드 — 내가 우리 팀 MVP일 때 거리 옆 왕관 아래 라벨 (경찰·도둑 공통)
  ///
  /// In ko, this message translates to:
  /// **'MVP'**
  String get labelMvp;

  /// 게임 종료 모달 — 팀 MVP가 있을 때 「게임 종료!」 카드가 흔들린 뒤 바뀌는 문구
  ///
  /// In ko, this message translates to:
  /// **'MVP는 누굴까?!'**
  String get mvpRevealTease;

  /// MVP 공개 화면 — 경찰 팀 MVP 라벨
  ///
  /// In ko, this message translates to:
  /// **'경찰 팀 MVP'**
  String get labelPoliceTeamMvp;

  /// 술래잡기용 — MVP 공개 화면 — 경찰 팀 MVP 라벨
  ///
  /// In ko, this message translates to:
  /// **'술래 팀 MVP'**
  String get labelPoliceTeamMvpTag;

  /// MVP 공개 화면 — 도둑 팀 MVP 라벨
  ///
  /// In ko, this message translates to:
  /// **'도둑 팀 MVP'**
  String get labelRobberTeamMvp;

  /// 술래잡기용 — MVP 공개 화면 — 도둑 팀 MVP 라벨
  ///
  /// In ko, this message translates to:
  /// **'도망자 팀 MVP'**
  String get labelRobberTeamMvpTag;

  /// MVP 공개 화면 하단 바 — 등장 연출이 끝난 뒤에만 보이는 안내
  ///
  /// In ko, this message translates to:
  /// **'화면을 누르면 다음 결과로 넘어가요'**
  String get mvpRevealTapToContinue;

  /// MVP 공개 화면 상단 제목
  ///
  /// In ko, this message translates to:
  /// **'게임 결과'**
  String get mvpRevealTitle;

  /// MVP 공개 화면 — 경찰 MVP 닉네임 아래 문구
  ///
  /// In ko, this message translates to:
  /// **'경찰 팀 최고의 활약'**
  String get mvpRevealPoliceSubtitle;

  /// 술래잡기용 — MVP 공개 화면 — 경찰 MVP 닉네임 아래 문구
  ///
  /// In ko, this message translates to:
  /// **'술래 팀 최고의 활약'**
  String get mvpRevealPoliceSubtitleTag;

  /// MVP 공개 화면 — 도둑 MVP 닉네임 아래 문구
  ///
  /// In ko, this message translates to:
  /// **'도둑 팀 최고의 활약'**
  String get mvpRevealRobberSubtitle;

  /// 술래잡기용 — MVP 공개 화면 — 도둑 MVP 닉네임 아래 문구
  ///
  /// In ko, this message translates to:
  /// **'도망자 팀 최고의 활약'**
  String get mvpRevealRobberSubtitleTag;

  /// 게임 종료 결과 — 종료 시점 상태 값 ALIVE
  ///
  /// In ko, this message translates to:
  /// **'생존'**
  String get statusAlive;

  /// 게임 종료 결과 — 종료 시점 상태 값 JAILED (용어집: 수감됨/Jailed/收監中)
  ///
  /// In ko, this message translates to:
  /// **'수감'**
  String get statusJailed;

  /// 술래잡기용 — 게임 종료 결과 — 종료 시점 상태 값 JAILED (용어집: 수감됨/Jailed/收監中)
  ///
  /// In ko, this message translates to:
  /// **'잡힘'**
  String get statusJailedTag;

  /// 다음 도둑 위치 공개까지 남은 시간 카운트다운 (mm:ss 포함)
  ///
  /// In ko, this message translates to:
  /// **'다음 도둑 위치 공개까지 {formatted}'**
  String gameLocationRevealCountdown(String formatted);

  /// 술래잡기용 — 다음 도둑 위치 공개까지 남은 시간 카운트다운 (mm:ss 포함)
  ///
  /// In ko, this message translates to:
  /// **'다음 도망자 위치 공개까지 {formatted}'**
  String gameLocationRevealCountdownTag(String formatted);

  /// 잠금 화면 게임 현황 — 게임 남은 시간 라벨 (iOS Live Activity)
  ///
  /// In ko, this message translates to:
  /// **'남은 시간'**
  String get lockScreenRemainingTime;

  /// 잠금 화면 게임 현황 — Android 알림 본문의 도주 중 도둑 수 / 전체 도둑 수
  ///
  /// In ko, this message translates to:
  /// **'남은 도둑 {alive}/{total}'**
  String lockScreenRemainingRobbers(int alive, int total);

  /// 술래잡기용 — 잠금 화면 게임 현황 — Android 알림 본문의 도주 중 도둑 수 / 전체 도둑 수
  ///
  /// In ko, this message translates to:
  /// **'남은 도망자 {alive}/{total}'**
  String lockScreenRemainingRobbersTag(int alive, int total);

  /// 잠금 화면 게임 현황 — Android 알림 본문의 다음 위치 공개 시각 (time은 HH:mm)
  ///
  /// In ko, this message translates to:
  /// **'{time} 위치 공개'**
  String lockScreenRevealAt(String time);

  /// 잠금 화면 게임 현황 — 다음 위치 공개 카운트다운 라벨 (iOS Live Activity)
  ///
  /// In ko, this message translates to:
  /// **'위치 공개'**
  String get lockScreenLocationReveal;

  /// 잠금 화면 카드의 좁은 줄에 쓰는 남은 인원 라벨 (#790)
  ///
  /// In ko, this message translates to:
  /// **'남은 도둑'**
  String get lockScreenRobbersLabel;

  /// No description provided for @lockScreenHidersLabel.
  ///
  /// In ko, this message translates to:
  /// **'남은 도망자'**
  String get lockScreenHidersLabel;

  /// No description provided for @lockScreenSurvivorsLabel.
  ///
  /// In ko, this message translates to:
  /// **'남은 생존자'**
  String get lockScreenSurvivorsLabel;

  /// No description provided for @lockScreenShrink.
  ///
  /// In ko, this message translates to:
  /// **'구역 축소'**
  String get lockScreenShrink;

  /// 잠금 화면 — 다음 구역 축소 시각 (#668)
  ///
  /// In ko, this message translates to:
  /// **'{time} 구역 축소'**
  String lockScreenShrinkAt(String time);

  /// 잠금 화면 게임 현황 — 종료 시각이 지난 뒤(앱이 종료 신호를 못 보낸 경우) 표시 (iOS Live Activity)
  ///
  /// In ko, this message translates to:
  /// **'게임 종료'**
  String get lockScreenGameOver;

  /// 참가자 체포 확인 다이얼로그 타이틀
  ///
  /// In ko, this message translates to:
  /// **'해당 플레이어를 체포하셨나요?'**
  String get dialogArrestConfirmTitle;

  /// 술래잡기용 — 참가자 체포 확인 다이얼로그 타이틀
  ///
  /// In ko, this message translates to:
  /// **'해당 플레이어를 잡으셨나요?'**
  String get dialogArrestConfirmTitleTag;

  /// 공통 — 긍정 응답 버튼
  ///
  /// In ko, this message translates to:
  /// **'네'**
  String get buttonYes;

  /// 탈옥 시도 확인 다이얼로그 본문
  ///
  /// In ko, this message translates to:
  /// **'탈옥할까요?'**
  String get dialogEscapeAttemptMessage;

  /// 참가자 오버레이 — 현재 인원 라벨
  ///
  /// In ko, this message translates to:
  /// **'현재'**
  String get gameParticipantOverlayCurrent;

  /// 참가자 오버레이 — 인원 수 표기 (단위: 명)
  ///
  /// In ko, this message translates to:
  /// **'{count}명'**
  String gameParticipantOverlayCount(int count);

  /// 도둑 상태 — 도주 중 표기
  ///
  /// In ko, this message translates to:
  /// **'도주 중!'**
  String get gameRobberStatusEscaping;

  /// 경찰 출동 시작까지 남은 시간 카운트다운 (mm:ss 포함)
  ///
  /// In ko, this message translates to:
  /// **'경찰 시작까지 {formatted}'**
  String gamePoliceStartCountdown(String formatted);

  /// 술래잡기용 — 경찰 출동 시작까지 남은 시간 카운트다운 (mm:ss 포함)
  ///
  /// In ko, this message translates to:
  /// **'술래 시작까지 {formatted}'**
  String gamePoliceStartCountdownTag(String formatted);

  /// 도둑 수배 QR 다이얼로그 타이틀
  ///
  /// In ko, this message translates to:
  /// **'수배 QR'**
  String get gameQrDisplayTitle;

  /// 도둑 수배 QR 다이얼로그 안내 본문
  ///
  /// In ko, this message translates to:
  /// **'경찰에게 QR을 보여주세요'**
  String get gameQrDisplayMessage;

  /// 술래잡기용 — 도둑 수배 QR 다이얼로그 안내 본문
  ///
  /// In ko, this message translates to:
  /// **'술래에게 QR을 보여주세요'**
  String get gameQrDisplayMessageTag;

  /// 공통 — 닫기 버튼
  ///
  /// In ko, this message translates to:
  /// **'닫기'**
  String get buttonClose;

  /// 카메라 권한 요청 다이얼로그 타이틀
  ///
  /// In ko, this message translates to:
  /// **'카메라 권한 필요'**
  String get dialogCameraPermissionTitle;

  /// 카메라 권한 요청 다이얼로그 본문
  ///
  /// In ko, this message translates to:
  /// **'QR코드를 스캔하려면 카메라 권한이 필요해요\n설정에서 카메라 권한을 허용해주세요'**
  String get dialogCameraPermissionMessage;

  /// QR 스캐너 — 카메라 초기화 실패 안내
  ///
  /// In ko, this message translates to:
  /// **'카메라를 사용할 수 없어요'**
  String get errorCameraUnavailable;

  /// 플레이 영역 이탈 시 표시되는 배너
  ///
  /// In ko, this message translates to:
  /// **'플레이그라운드를 벗어났어요'**
  String get gameZoneExitBanner;

  /// 채팅 메시지 복사 완료 토스트
  ///
  /// In ko, this message translates to:
  /// **'메시지가 복사되었어요'**
  String get messageMessageCopied;

  /// 사용자 차단 완료 안내
  ///
  /// In ko, this message translates to:
  /// **'해당 유저를 차단했어요'**
  String get messageUserBlocked;

  /// 신고 사유 입력 필드 라벨
  ///
  /// In ko, this message translates to:
  /// **'신고 내용'**
  String get fieldReportContentLabel;

  /// 신고 사유 입력 필드 placeholder
  ///
  /// In ko, this message translates to:
  /// **'신고 사유를 자세히 작성해 주세요\n(상황 또는 대화 내용을 포함해 주세요)'**
  String get fieldReportReasonHint;

  /// 신고 공통 버튼 라벨
  ///
  /// In ko, this message translates to:
  /// **'신고하기'**
  String get buttonReport;

  /// 신고 제출 완료 안내 메시지
  ///
  /// In ko, this message translates to:
  /// **'신고가 접수되었어요'**
  String get messageReportSubmitted;

  /// 신고 제출 실패 안내
  ///
  /// In ko, this message translates to:
  /// **'신고에 실패했어요'**
  String get errorReportFailed;

  /// 텍스트 복사 액션 버튼
  ///
  /// In ko, this message translates to:
  /// **'복사하기'**
  String get buttonCopy;

  /// 사용자 차단 액션 버튼
  ///
  /// In ko, this message translates to:
  /// **'차단하기'**
  String get buttonBlock;

  /// 신고 유형 선택 화면 — 목록 위 라벨
  ///
  /// In ko, this message translates to:
  /// **'신고 유형'**
  String get reportCategoryLabel;

  /// 미읽음 힌트 부분 — 전체 채팅 미읽음 수
  ///
  /// In ko, this message translates to:
  /// **'전체 {all}개'**
  String chatInputBarUnreadAll(String all);

  /// 미읽음 힌트 부분 — 팀 채팅 미읽음 수
  ///
  /// In ko, this message translates to:
  /// **'팀 {team}개'**
  String chatInputBarUnreadTeam(String team);

  /// 채팅 입력바 위 미읽음 힌트 wrapper — body에는 '전체 N개 · 팀 N개' 같은 부분 라벨이 들어감
  ///
  /// In ko, this message translates to:
  /// **'안 읽은 메시지 [{body}]'**
  String chatInputBarUnreadHint(String body);

  /// 채팅 입력바 — STOMP 연결 중 placeholder
  ///
  /// In ko, this message translates to:
  /// **'연결 중...'**
  String get chatInputBarConnecting;

  /// 채팅 입력바 — 메시지 입력 placeholder
  ///
  /// In ko, this message translates to:
  /// **'채팅을 입력하세요'**
  String get chatInputBarHint;

  /// 채팅 메시지 리스트 — 메시지 0건 빈 상태 안내
  ///
  /// In ko, this message translates to:
  /// **'채팅을 시작해보세요'**
  String get chatMessageListEmpty;

  /// No description provided for @gameChatTitle.
  ///
  /// In ko, this message translates to:
  /// **'채팅'**
  String get gameChatTitle;

  /// No description provided for @gameChatTeamInputHint.
  ///
  /// In ko, this message translates to:
  /// **'팀원에게 메시지 보내기'**
  String get gameChatTeamInputHint;

  /// No description provided for @gameChatAllInputHint.
  ///
  /// In ko, this message translates to:
  /// **'모두에게 메시지 보내기'**
  String get gameChatAllInputHint;

  /// No description provided for @gameChatBackToMap.
  ///
  /// In ko, this message translates to:
  /// **'지도 보기'**
  String get gameChatBackToMap;

  /// No description provided for @gameChatTeamHint.
  ///
  /// In ko, this message translates to:
  /// **'팀원에게만 메시지가 보여요'**
  String get gameChatTeamHint;

  /// No description provided for @gameChatAllHint.
  ///
  /// In ko, this message translates to:
  /// **'경찰과 도둑 모두에게 메시지가 보여요'**
  String get gameChatAllHint;

  /// 술래잡기용 — gameChatAllHint
  ///
  /// In ko, this message translates to:
  /// **'술래와 도망자 모두에게 메시지가 보여요'**
  String get gameChatAllHintTag;

  /// 채팅 화면에서 최신 메시지로 스크롤 이동하는 버튼 라벨
  ///
  /// In ko, this message translates to:
  /// **'최신 메시지로 이동'**
  String get buttonGoToLatestMessage;

  /// 채팅 날짜 구분선 — 월요일 단축 라벨
  ///
  /// In ko, this message translates to:
  /// **'월'**
  String get chatWeekdayMon;

  /// 채팅 날짜 구분선 — 화요일 단축 라벨
  ///
  /// In ko, this message translates to:
  /// **'화'**
  String get chatWeekdayTue;

  /// 채팅 날짜 구분선 — 수요일 단축 라벨
  ///
  /// In ko, this message translates to:
  /// **'수'**
  String get chatWeekdayWed;

  /// 채팅 날짜 구분선 — 목요일 단축 라벨
  ///
  /// In ko, this message translates to:
  /// **'목'**
  String get chatWeekdayThu;

  /// 채팅 날짜 구분선 — 금요일 단축 라벨
  ///
  /// In ko, this message translates to:
  /// **'금'**
  String get chatWeekdayFri;

  /// 채팅 날짜 구분선 — 토요일 단축 라벨
  ///
  /// In ko, this message translates to:
  /// **'토'**
  String get chatWeekdaySat;

  /// 채팅 날짜 구분선 — 일요일 단축 라벨
  ///
  /// In ko, this message translates to:
  /// **'일'**
  String get chatWeekdaySun;

  /// 채팅 날짜 구분선 — 날짜+요일 라벨 (요일은 chatWeekday* 키 값이 들어감)
  ///
  /// In ko, this message translates to:
  /// **'{year}년 {month}월 {day}일 {weekday}요일'**
  String chatDateSeparator(
    String year,
    String month,
    String day,
    String weekday,
  );

  /// 채팅 오버레이 — 전체 채팅 탭 제목
  ///
  /// In ko, this message translates to:
  /// **'전체 채팅'**
  String get chatScopeAllTitle;

  /// 채팅 오버레이 — 팀 채팅 탭 제목
  ///
  /// In ko, this message translates to:
  /// **'팀 채팅'**
  String get chatScopeTeamTitle;

  /// No description provided for @gameChatPushUnavailable.
  ///
  /// In ko, this message translates to:
  /// **'지금은 이 게임의 채팅을 열 수 없어요'**
  String get gameChatPushUnavailable;

  /// 게임·대기실 중 커뮤니티 채팅·댓글 알림을 탭했을 때 — 게임 화면을 지키려 이동하지 않음을 알리는 스낵바
  ///
  /// In ko, this message translates to:
  /// **'지금은 커뮤니티 알림을 열 수 없어요'**
  String get communityPushUnavailableInGame;

  /// 채팅 프리뷰 카드 — 시스템 공지 태그
  ///
  /// In ko, this message translates to:
  /// **'공지'**
  String get chatPreviewTagNotice;

  /// 채팅 프리뷰 카드 — 팀 채팅 태그
  ///
  /// In ko, this message translates to:
  /// **'팀'**
  String get chatPreviewTagTeam;

  /// 채팅 프리뷰 카드 — 전체 채팅 태그
  ///
  /// In ko, this message translates to:
  /// **'전체'**
  String get chatPreviewTagAll;

  /// 설정 변경사항 저장 완료 안내 메시지
  ///
  /// In ko, this message translates to:
  /// **'변경사항이 저장되었어요'**
  String get messageChangesSaved;

  /// 일시적 오류 발생 시 재시도 유도 공통 메시지
  ///
  /// In ko, this message translates to:
  /// **'일시적인 오류가 생겼어요. 다시 시도해주세요'**
  String get errorTemporaryRetry;

  /// 이용약관/정책 설정 페이지 타이틀
  ///
  /// In ko, this message translates to:
  /// **'이용약관 및 정책'**
  String get pageAgreementSettingsTitle;

  /// 약관 동의 정보 조회 실패 안내
  ///
  /// In ko, this message translates to:
  /// **'약관 동의 현황을 불러오지 못했어요'**
  String get errorAgreementLoadFailed;

  /// 재시도 공통 버튼 라벨
  ///
  /// In ko, this message translates to:
  /// **'다시 시도'**
  String get buttonRetry;

  /// 변경사항 저장 공통 버튼 라벨
  ///
  /// In ko, this message translates to:
  /// **'변경사항 저장'**
  String get buttonSaveChanges;

  /// 법적 문서(약관/정책) 로드 실패 안내
  ///
  /// In ko, this message translates to:
  /// **'문서를 불러오지 못했어요'**
  String get errorLegalDocumentLoadFailed;

  /// 설정 페이지 AppBar 타이틀
  ///
  /// In ko, this message translates to:
  /// **'설정'**
  String get pageSettingsTitle;

  /// 설정 — 계정 섹션 헤더
  ///
  /// In ko, this message translates to:
  /// **'계정'**
  String get settingsSectionAccount;

  /// 설정 — 닉네임 변경 메뉴
  ///
  /// In ko, this message translates to:
  /// **'닉네임 변경'**
  String get settingsAccountChangeNickname;

  /// 설정 — 내 스크랩 목록 메뉴
  ///
  /// In ko, this message translates to:
  /// **'내 스크랩'**
  String get settingsAccountMyScraps;

  /// 설정 — 앱 설정 섹션 헤더
  ///
  /// In ko, this message translates to:
  /// **'앱 설정'**
  String get settingsSectionAppPreferences;

  /// 설정 — 게임 알림 토글 메뉴 라벨
  ///
  /// In ko, this message translates to:
  /// **'게임 알림'**
  String get settingsAppGameNotification;

  /// 설정 — 게임 알림 토글 메뉴 부제
  ///
  /// In ko, this message translates to:
  /// **'게임 진행 중 발생하는 이벤트 알림을 설정해요'**
  String get settingsAppGameNotificationDescription;

  /// 마이페이지 앱 설정 — 커뮤니티 푸시 알림 수신 동의 스위치
  ///
  /// In ko, this message translates to:
  /// **'커뮤니티 알림'**
  String get settingsAppCommunityNotification;

  /// 커뮤니티 알림 스위치 설명 — 끄면 푸시만 막히고 알림함은 그대로라는 점을 알린다
  ///
  /// In ko, this message translates to:
  /// **'댓글·대댓글·채팅 푸시를 받아요. 꺼도 알림함에는 쌓여요'**
  String get settingsAppCommunityNotificationDescription;

  /// 설정 — 시스템 알림 설정 메뉴 라벨
  ///
  /// In ko, this message translates to:
  /// **'알림'**
  String get settingsAppGeneralNotification;

  /// 설정 — 시스템 알림 설정 부제의 강조 토큰 (스타일 분리 위해 별도 키)
  ///
  /// In ko, this message translates to:
  /// **'게임 중 알림'**
  String get settingsAppGeneralNotificationHighlight;

  /// 설정 — 시스템 알림 설정 부제의 나머지 토큰 (Highlight 뒤에 이어붙임)
  ///
  /// In ko, this message translates to:
  /// **'을 포함한 앱에서 보내는 모든 알림을 설정해요'**
  String get settingsAppGeneralNotificationDetail;

  /// 설정 — 위치 권한 관리 메뉴 라벨
  ///
  /// In ko, this message translates to:
  /// **'위치 권한 관리'**
  String get settingsAppLocationPermission;

  /// 설정 — 위치 권한 관리 메뉴 부제
  ///
  /// In ko, this message translates to:
  /// **'기기 설정에서 위치 권한을 변경할 수 있어요'**
  String get settingsAppLocationPermissionDescription;

  /// 설정 — 이용 안내 섹션 헤더
  ///
  /// In ko, this message translates to:
  /// **'이용 안내'**
  String get settingsSectionGuide;

  /// 설정 — 버그 제보 메뉴 라벨
  ///
  /// In ko, this message translates to:
  /// **'버그 제보'**
  String get settingsGuideBugReport;

  /// 설정 — 이용약관 및 정책 메뉴 (페이지 진입)
  ///
  /// In ko, this message translates to:
  /// **'이용약관 및 정책'**
  String get settingsGuideAgreements;

  /// 설정 — 오픈소스 라이선스 및 데이터 출처 메뉴 (웹뷰 진입)
  ///
  /// In ko, this message translates to:
  /// **'오픈소스 라이선스'**
  String get settingsGuideOpenSourceLicenses;

  /// 설정 — 기타 섹션 헤더 (로그아웃/탈퇴 등)
  ///
  /// In ko, this message translates to:
  /// **'기타'**
  String get settingsSectionEtc;

  /// 설정 — 회원 탈퇴 메뉴 라벨
  ///
  /// In ko, this message translates to:
  /// **'회원 탈퇴'**
  String get settingsEtcDeleteAccount;

  /// 설정 — 앱 버전 표시 메뉴 라벨
  ///
  /// In ko, this message translates to:
  /// **'앱 버전'**
  String get settingsAppVersionLabel;

  /// 설정 — 공식 SNS 채널 아이콘 행 상단 안내 문구
  ///
  /// In ko, this message translates to:
  /// **'더 많은 소식이 궁금하다면 👀'**
  String get settingsSnsPrompt;

  /// 게임 알림 설정 변경 실패 메시지
  ///
  /// In ko, this message translates to:
  /// **'게임 알림 설정을 변경하지 못했어요'**
  String get errorGameNotificationToggleFailed;

  /// 프로필 아이콘 변경 실패 메시지
  ///
  /// In ko, this message translates to:
  /// **'프로필 아이콘을 변경하지 못했어요'**
  String get errorProfileIconUpdateFailed;

  /// 버그 제보 다이얼로그 타이틀
  ///
  /// In ko, this message translates to:
  /// **'버그 제보'**
  String get titleBugReport;

  /// 버그 제보 입력 필드 라벨
  ///
  /// In ko, this message translates to:
  /// **'버그 내용'**
  String get fieldBugReportLabel;

  /// 버그 제보 입력 필드 placeholder
  ///
  /// In ko, this message translates to:
  /// **'어떤 문제가 발생했나요?\n발생 상황을 자세히 적어주세요(시간, 기기 정보 포함)'**
  String get fieldBugReportHint;

  /// 버그 제보 다이얼로그 — 제출 버튼 라벨
  ///
  /// In ko, this message translates to:
  /// **'제보하기'**
  String get buttonSubmitReport;

  /// 버그 제보 접수 완료 안내
  ///
  /// In ko, this message translates to:
  /// **'버그 제보가 접수되었어요'**
  String get messageBugReportSubmitted;

  /// 로그아웃 확인 다이얼로그 제목
  ///
  /// In ko, this message translates to:
  /// **'로그아웃'**
  String get dialogLogoutTitle;

  /// 로그아웃 확인 다이얼로그 본문
  ///
  /// In ko, this message translates to:
  /// **'정말 로그아웃할까요?'**
  String get dialogLogoutMessage;

  /// 로그아웃 실패 스낵바 메시지
  ///
  /// In ko, this message translates to:
  /// **'로그아웃에 실패했어요'**
  String get snackbarLogoutFailed;

  /// 로그아웃 성공 스낵바 메시지
  ///
  /// In ko, this message translates to:
  /// **'로그아웃했어요'**
  String get snackbarLogoutSuccess;

  /// 회원 탈퇴 확인 다이얼로그 제목
  ///
  /// In ko, this message translates to:
  /// **'회원 탈퇴'**
  String get dialogDeleteAccountTitle;

  /// 회원 탈퇴 확인 다이얼로그 본문 — 비가역성 경고 + 확인 키워드 입력 요구
  ///
  /// In ko, this message translates to:
  /// **'탈퇴하면 모든 데이터가 사라지고\n되돌릴 수 없어요\n\n계속하려면 \"delete\"를 입력하세요'**
  String get dialogDeleteAccountMessage;

  /// 회원 탈퇴 확인 입력 필드 placeholder (사용자가 직접 입력해야 하는 키워드)
  ///
  /// In ko, this message translates to:
  /// **'delete'**
  String get fieldDeleteAccountHint;

  /// 회원 탈퇴 확정 버튼
  ///
  /// In ko, this message translates to:
  /// **'탈퇴'**
  String get buttonDeleteAccount;

  /// 신고 처리 중 예외가 발생했을 때 표시되는 메시지
  ///
  /// In ko, this message translates to:
  /// **'신고 처리 중 오류가 생겼어요'**
  String get errorReportGeneric;

  /// 신고 카테고리 — 낚시/놀람/도배 (ReportCategory.bait)
  ///
  /// In ko, this message translates to:
  /// **'낚시/놀람/도배'**
  String get reportCategoryBait;

  /// 신고 카테고리 — 욕설/비하 (ReportCategory.abuse)
  ///
  /// In ko, this message translates to:
  /// **'욕설/비하'**
  String get reportCategoryAbuse;

  /// 신고 카테고리 — 사칭/사기 (ReportCategory.impersonation)
  ///
  /// In ko, this message translates to:
  /// **'사칭/사기'**
  String get reportCategoryImpersonation;

  /// 신고 카테고리 — 광고/스팸 (ReportCategory.spam)
  ///
  /// In ko, this message translates to:
  /// **'광고/스팸'**
  String get reportCategorySpam;

  /// 신고 카테고리 — 부정 행위/버그 악용 (ReportCategory.exploit)
  ///
  /// In ko, this message translates to:
  /// **'부정 행위/버그 악용'**
  String get reportCategoryExploit;

  /// 신고 카테고리 — 팀 사기 저하 (ReportCategory.teamSabotage)
  ///
  /// In ko, this message translates to:
  /// **'팀 사기 저하'**
  String get reportCategoryTeamSabotage;

  /// 신고 카테고리 — 기타 (ReportCategory.other, 직접 입력)
  ///
  /// In ko, this message translates to:
  /// **'기타(직접 작성)'**
  String get reportCategoryOther;

  /// 닉네임 중복 확인 중 예외가 발생했을 때 표시되는 메시지
  ///
  /// In ko, this message translates to:
  /// **'닉네임 확인 중 예기치 않은 오류가 생겼어요'**
  String get errorNicknameCheckUnexpected;

  /// 닉네임 변경 실패 시 표시되는 예외 메시지
  ///
  /// In ko, this message translates to:
  /// **'닉네임 변경 중 예기치 않은 오류가 생겼어요'**
  String get errorNicknameUpdateUnexpected;

  /// 사용자 정보 조회 실패 안내
  ///
  /// In ko, this message translates to:
  /// **'사용자 정보 조회 중 오류가 생겼어요'**
  String get errorUserInfoFetch;

  /// 회원 탈퇴 처리 중 예기치 않은 오류 안내
  ///
  /// In ko, this message translates to:
  /// **'회원 탈퇴 중 예기치 않은 오류가 생겼어요'**
  String get errorDeleteAccountUnexpected;

  /// 회원 탈퇴 전 Apple 토큰 철회 실패 안내
  ///
  /// In ko, this message translates to:
  /// **'Apple 계정 연결을 해제하지 못했어요. 다시 시도해 주세요'**
  String get errorAppleTokenRevokeFailed;

  /// 약관 동의 상태 조회 중 예기치 않은 오류 안내
  ///
  /// In ko, this message translates to:
  /// **'약관 동의 상태 조회 중 예기치 않은 오류가 생겼어요'**
  String get errorAgreementFetchUnexpected;

  /// 약관 동의 저장 중 예기치 않은 오류 안내
  ///
  /// In ko, this message translates to:
  /// **'약관 동의 저장 중 예기치 않은 오류가 생겼어요'**
  String get errorAgreementSaveUnexpected;

  /// 게임 푸시 알림 동의 조회 중 예기치 않은 오류 안내
  ///
  /// In ko, this message translates to:
  /// **'게임 푸시 알림 동의 조회 중 예기치 않은 오류가 생겼어요'**
  String get errorGamePushFetchUnexpected;

  /// 게임 푸시 알림 동의 업데이트 중 예기치 않은 오류 안내
  ///
  /// In ko, this message translates to:
  /// **'게임 푸시 알림 동의 업데이트 중 예기치 않은 오류가 생겼어요'**
  String get errorGamePushUpdateUnexpected;

  /// 커뮤니티 푸시 알림 동의 조회 실패
  ///
  /// In ko, this message translates to:
  /// **'커뮤니티 푸시 알림 동의 조회 중 예기치 않은 오류가 생겼어요'**
  String get errorCommunityPushFetchUnexpected;

  /// 커뮤니티 푸시 알림 동의 업데이트 실패
  ///
  /// In ko, this message translates to:
  /// **'커뮤니티 알림 설정을 변경하지 못했어요'**
  String get errorCommunityPushUpdateUnexpected;

  /// 인증 토큰 조회 실패 — secure storage에 토큰이 없거나 만료된 토큰 정리 후
  ///
  /// In ko, this message translates to:
  /// **'로그인 정보를 확인할 수 없어요. 다시 로그인해주세요'**
  String get errorAuthTokenMissing;

  /// 서버 연결 실패 — STOMP/REST 모두 실패 시 재시도 권장 안내
  ///
  /// In ko, this message translates to:
  /// **'서버에 연결할 수 없어요. 잠시 후 다시 시도해주세요'**
  String get errorServerUnreachable;

  /// 인증 토큰 만료 — 재로그인 유도
  ///
  /// In ko, this message translates to:
  /// **'인증이 만료됐어요. 재로그인이 필요해요'**
  String get errorAuthExpired;

  /// 공지사항 로딩 중 예외가 발생했을 때 표시되는 메시지
  ///
  /// In ko, this message translates to:
  /// **'공지사항을 불러오는 중 오류가 생겼어요'**
  String get errorNoticesLoadGeneric;

  /// 커뮤니티 모집글 로딩 중 예외가 발생했을 때 표시되는 메시지
  ///
  /// In ko, this message translates to:
  /// **'모집글을 불러오는 중 오류가 생겼어요'**
  String get errorCommunityPostsLoadGeneric;

  /// 커뮤니티 목록 조회 실패 시 화면에 표시되는 메시지
  ///
  /// In ko, this message translates to:
  /// **'모집글을 불러오지 못했어요'**
  String get errorCommunityPostsLoadFailed;

  /// 커뮤니티 모집글 수정 중 예외가 발생했을 때 표시되는 메시지
  ///
  /// In ko, this message translates to:
  /// **'모집글을 수정하는 중 오류가 생겼어요'**
  String get errorCommunityPostUpdateGeneric;

  /// 커뮤니티 모집글 삭제 중 예외가 발생했을 때 표시되는 메시지
  ///
  /// In ko, this message translates to:
  /// **'모집글을 삭제하는 중 오류가 생겼어요'**
  String get errorCommunityPostDeleteGeneric;

  /// 커뮤니티 모집 상태 변경 중 예외가 발생했을 때 표시되는 메시지
  ///
  /// In ko, this message translates to:
  /// **'모집 상태를 바꾸는 중 오류가 생겼어요'**
  String get errorCommunityPostStatusGeneric;

  /// 커뮤니티 모집글 등록 중 예외가 발생했을 때 표시되는 메시지
  ///
  /// In ko, this message translates to:
  /// **'모집글을 등록하는 중 오류가 생겼어요'**
  String get errorCommunityPostCreateGeneric;

  /// 커뮤니티 — 댓글 목록 조회 실패(일반)
  ///
  /// In ko, this message translates to:
  /// **'댓글을 불러오는 중 오류가 생겼어요'**
  String get errorCommunityCommentsLoadGeneric;

  /// 커뮤니티 — 댓글 작성 실패(일반)
  ///
  /// In ko, this message translates to:
  /// **'댓글을 남기는 중 오류가 생겼어요'**
  String get errorCommunityCommentCreateGeneric;

  /// 커뮤니티 — 댓글 삭제 실패(일반)
  ///
  /// In ko, this message translates to:
  /// **'댓글을 삭제하는 중 오류가 생겼어요'**
  String get errorCommunityCommentDeleteGeneric;

  /// 커뮤니티 — 좋아요·스크랩 토글 실패(일반)
  ///
  /// In ko, this message translates to:
  /// **'요청을 처리하지 못했어요. 잠시 후 다시 시도해주세요'**
  String get errorCommunityReactionGeneric;

  /// 커뮤니티 — 내 스크랩 목록 조회 실패(일반)
  ///
  /// In ko, this message translates to:
  /// **'스크랩 목록을 불러오지 못했어요. 잠시 후 다시 시도해주세요'**
  String get errorCommunityScrapsLoadGeneric;

  /// 커뮤니티 — 알림함 목록 조회 실패(일반)
  ///
  /// In ko, this message translates to:
  /// **'알림 목록을 불러오지 못했어요. 잠시 후 다시 시도해주세요'**
  String get errorCommunityNotificationsLoadGeneric;

  /// 커뮤니티 — 안 읽은 알림 개수 조회 실패(일반)
  ///
  /// In ko, this message translates to:
  /// **'안 읽은 알림 개수를 불러오지 못했어요'**
  String get errorCommunityNotificationUnreadCountLoadGeneric;

  /// 커뮤니티 — 알림 읽음 처리 실패(일반)
  ///
  /// In ko, this message translates to:
  /// **'알림 읽음 처리에 실패했어요'**
  String get errorCommunityNotificationReadGeneric;

  /// 게시글별 알림 켜기/끄기 실패
  ///
  /// In ko, this message translates to:
  /// **'이 글의 알림 설정을 변경하지 못했어요'**
  String get errorCommunityPostNotificationUpdateGeneric;

  /// 댓글별 대댓글 알림 켜기/끄기 실패
  ///
  /// In ko, this message translates to:
  /// **'대댓글 알림 설정을 변경하지 못했어요'**
  String get errorCommunityCommentNotificationUpdateGeneric;

  /// 모집글 작성 중 좌표 주소 조회에 실패했을 때 표시되는 메시지
  ///
  /// In ko, this message translates to:
  /// **'주소를 불러오는 중 오류가 생겼어요'**
  String get errorCommunityAddressLoadGeneric;

  /// 공지사항 로딩 실패 안내
  ///
  /// In ko, this message translates to:
  /// **'공지사항을 불러오지 못했어요'**
  String get errorNoticeLoadFailed;

  /// 공지사항 페이지 AppBar 제목
  ///
  /// In ko, this message translates to:
  /// **'공지사항'**
  String get pageNoticesTitle;

  /// 공지사항 페이지 — 공지가 0건일 때 표시하는 빈 상태 메시지
  ///
  /// In ko, this message translates to:
  /// **'등록된 공지사항이 없어요'**
  String get pageNoticesEmpty;

  /// 공지사항 카테고리 필터 칩 — 전체(필터 없음)
  ///
  /// In ko, this message translates to:
  /// **'전체'**
  String get noticeCategoryAll;

  /// 공지사항 카테고리 필터 칩 — 일반 공지(백엔드 기본 카테고리)
  ///
  /// In ko, this message translates to:
  /// **'공지'**
  String get noticeCategoryNotice;

  /// 공지사항 카테고리 필터 칩 — 서버 점검
  ///
  /// In ko, this message translates to:
  /// **'점검'**
  String get noticeCategoryMaintenance;

  /// 공지사항 카테고리 필터 칩 — 이벤트
  ///
  /// In ko, this message translates to:
  /// **'이벤트'**
  String get noticeCategoryEvent;

  /// 공지사항 카테고리 필터 칩 — 앱 업데이트
  ///
  /// In ko, this message translates to:
  /// **'업데이트'**
  String get noticeCategoryUpdate;

  /// 공지 카드 펼침 본문 위 — 요청한 언어의 번역이 없어 서버가 대체한 공지(language != requestedLanguage)에만 표시
  ///
  /// In ko, this message translates to:
  /// **'아직 번역 준비 중이라 원문 그대로 보여드려요'**
  String get noticeTranslationFallback;

  /// 게임 진입 시 area(구역) 정보 로드 실패 안내
  ///
  /// In ko, this message translates to:
  /// **'구역 정보를 불러오지 못했어요'**
  String get errorAreaLoadFailed;

  /// 404 페이지 AppBar 제목
  ///
  /// In ko, this message translates to:
  /// **'페이지를 찾을 수 없어요'**
  String get pageNotFoundTitle;

  /// 404 페이지 본문 — 잘못된 경로 진입 시 안내
  ///
  /// In ko, this message translates to:
  /// **'요청하신 페이지가 없어요'**
  String get pageNotFoundMessage;

  /// 404 페이지 — 시도한 경로 표시 (디버깅 도움)
  ///
  /// In ko, this message translates to:
  /// **'경로: {path}'**
  String pageNotFoundPath(String path);

  /// 로그아웃 공통 버튼 라벨
  ///
  /// In ko, this message translates to:
  /// **'로그아웃'**
  String get buttonLogout;

  /// 버그 제보 처리 중 예외가 발생했을 때 표시되는 메시지
  ///
  /// In ko, this message translates to:
  /// **'버그 제보 처리 중 오류가 생겼어요'**
  String get errorBugReportFailed;

  /// START 1단계 — 제한 시간 안내
  ///
  /// In ko, this message translates to:
  /// **'제한 시간은 {minutes}분이에요'**
  String gameEventStartTime(int minutes);

  /// START 2단계 — 게임 시작 예고
  ///
  /// In ko, this message translates to:
  /// **'잠시 후 게임이 시작돼요.  모든 플레이어는 준비하세요!'**
  String get gameEventStartReady;

  /// START 3단계 — 신고/차단 안내
  ///
  /// In ko, this message translates to:
  /// **'게임 중 채팅을 길게 누르면 불편한 유저를 신고하고 차단할 수 있어요'**
  String get gameEventStartReportTip;

  /// START 4단계 — 게임 시작 확정
  ///
  /// In ko, this message translates to:
  /// **'게임 시작!  행운을 빌어요!'**
  String get gameEventStartGo;

  /// 경찰 출동 확정
  ///
  /// In ko, this message translates to:
  /// **'경찰 출동!  도둑은 도망치세요!'**
  String get gameEventPoliceMove;

  /// 술래잡기용 — 경찰 출동 확정
  ///
  /// In ko, this message translates to:
  /// **'술래 이동 시작!  도망자는 숨으세요!'**
  String get gameEventPoliceMoveTag;

  /// 도둑 위치 공개 안내
  ///
  /// In ko, this message translates to:
  /// **'현재 도둑의 위치가 공개돼요!'**
  String get gameEventLocationReveal;

  /// 술래잡기용 — 도둑 위치 공개 안내
  ///
  /// In ko, this message translates to:
  /// **'도망자 위치 공개!'**
  String get gameEventLocationRevealTag;

  /// 체포 공지 — @icon_police/@icon_robber 마커는 채팅 버블에서 SVG로 치환
  ///
  /// In ko, this message translates to:
  /// **'@icon_police [{policeNickname}]님이 @icon_robber [{robberNickname}]님을 체포했어요!'**
  String gameEventArrestNotice(String policeNickname, String robberNickname);

  /// 술래잡기용 — 체포 공지 — @icon_police/@icon_robber 마커는 채팅 버블에서 SVG로 치환
  ///
  /// In ko, this message translates to:
  /// **'@icon_police [{policeNickname}]님이 @icon_robber [{robberNickname}]님을 잡았어요!'**
  String gameEventArrestNoticeTag(String policeNickname, String robberNickname);

  /// 탈옥 공지
  ///
  /// In ko, this message translates to:
  /// **'도둑이 탈옥했어요! 지금 바로 체포하세요!'**
  String get gameEventEscapeNotice;

  /// 인게임 중도 퇴장 공지 배너 — 닉네임과 팀 라벨 표시
  ///
  /// In ko, this message translates to:
  /// **'[{nickname}]({teamLabel}) 님이 게임에서 나갔어요'**
  String gameEventPlayerLeftNotice(String nickname, String teamLabel);

  /// 지도 로드 실패 시 표시 메시지
  ///
  /// In ko, this message translates to:
  /// **'{mapName} 로드 실패'**
  String mapErrorLoadFailed(String mapName);

  /// 게임 입장 시 발생한 예기치 않은 오류
  ///
  /// In ko, this message translates to:
  /// **'게임 입장 중 예기치 않은 오류가 생겼어요'**
  String get errorGameJoinUnexpected;

  /// 딥링크로 새 방 참가 시도 시 이미 참여 중인 방이 있어 현재 방으로 복귀할 때 표시하는 안내 (409)
  ///
  /// In ko, this message translates to:
  /// **'이미 참여 중인 방이 있어요'**
  String get deeplinkAlreadyInRoom;

  /// 로그인 후 자동 join 시 SharedPreferences 읽기 실패
  ///
  /// In ko, this message translates to:
  /// **'대기 중인 초대 코드를 불러오지 못했어요'**
  String get errorPendingInviteLoad;

  /// 딥링크 → 로그인 리다이렉트 직전 SharedPreferences 쓰기 실패
  ///
  /// In ko, this message translates to:
  /// **'초대 코드 저장에 실패했어요'**
  String get errorPendingInviteSave;

  /// join 완료 후 SharedPreferences 삭제 실패
  ///
  /// In ko, this message translates to:
  /// **'초대 코드 삭제에 실패했어요'**
  String get errorPendingInviteClear;

  /// 카톡 등 공유 시 본문 (URL 은 별도로 append)
  ///
  /// In ko, this message translates to:
  /// **'친구가 경찰과도둑 방에 초대했어요! 초대 코드 {inviteCode}'**
  String shareInviteMessage(String inviteCode);

  /// 술래잡기용 — 카톡 등 공유 시 본문 (URL 은 별도로 append)
  ///
  /// In ko, this message translates to:
  /// **'친구가 술래잡기 방에 초대했어요! 초대 코드 {inviteCode}'**
  String shareInviteMessageTag(String inviteCode);

  /// No description provided for @errorCodeMissingRequestPart.
  ///
  /// In ko, this message translates to:
  /// **'요청에 필요한 파트가 누락됐어요'**
  String get errorCodeMissingRequestPart;

  /// No description provided for @errorCodeInvalidRequestBody.
  ///
  /// In ko, this message translates to:
  /// **'요청 본문의 형식이 잘못됐어요'**
  String get errorCodeInvalidRequestBody;

  /// No description provided for @errorCodeInvalidQueryParameter.
  ///
  /// In ko, this message translates to:
  /// **'쿼리 파라미터의 형식이 잘못됐어요'**
  String get errorCodeInvalidQueryParameter;

  /// No description provided for @errorCodeQueryParameterTypeMismatch.
  ///
  /// In ko, this message translates to:
  /// **'요청 파라미터의 타입이 잘못됐어요'**
  String get errorCodeQueryParameterTypeMismatch;

  /// No description provided for @errorCodeInvalidInputValue.
  ///
  /// In ko, this message translates to:
  /// **'입력값이 조건에 맞지 않아요'**
  String get errorCodeInvalidInputValue;

  /// ADDRESS_NOT_FOUND — 좌표에 주소·국가가 없어 게시글 생성·수정이 거절된 경우. 같은 핀으로는 재시도해도 실패하므로 공통 폴백(errorTemporaryRetry)을 쓰면 안 된다. 장소 선택 화면의 communityLocationPickerNotFound와 같은 문구.
  ///
  /// In ko, this message translates to:
  /// **'주소를 찾을 수 없는 곳이에요. 다른 곳을 골라주세요'**
  String get errorCodeAddressNotFound;

  /// No description provided for @errorCodeInvalidDestination.
  ///
  /// In ko, this message translates to:
  /// **'잘못된 연결 경로예요'**
  String get errorCodeInvalidDestination;

  /// No description provided for @errorCodeUnsupportedMediaType.
  ///
  /// In ko, this message translates to:
  /// **'지원하지 않는 형식이에요'**
  String get errorCodeUnsupportedMediaType;

  /// No description provided for @errorCodeMethodNotAllowed.
  ///
  /// In ko, this message translates to:
  /// **'허용되지 않은 요청이에요'**
  String get errorCodeMethodNotAllowed;

  /// No description provided for @errorCodeEndpointNotFound.
  ///
  /// In ko, this message translates to:
  /// **'요청 경로를 찾을 수 없어요'**
  String get errorCodeEndpointNotFound;

  /// No description provided for @errorCodeInvalidSocketSession.
  ///
  /// In ko, this message translates to:
  /// **'세션 정보를 찾을 수 없어요. 다시 연결해주세요'**
  String get errorCodeInvalidSocketSession;

  /// No description provided for @errorCodeUnauthorizedSubscription.
  ///
  /// In ko, this message translates to:
  /// **'해당 팀 전용 채널을 구독할 권한이 없어요'**
  String get errorCodeUnauthorizedSubscription;

  /// 의도적으로 백엔드 detail과 다름. INTERNAL_SERVER_ERROR·FIREBASE_INIT_ERROR·FIREBASE_CONFIG_NOT_FOUND·ENCRYPTION_FAILED·DECRYPTION_FAILED·INVALID_ENCRYPTION_KEY·FIREBASE_SERVER_ERROR·NICKNAME_GENERATION_FAILED·INVITE_CODE_GENERATION_FAILED 등 서버 내부/인프라성 5xx 코드는 내부 기술 정보(암호화 키 규격, Firebase 설정 경로, 관리자 문의 안내 등) 노출을 막기 위해 공통 문구로 collapse한다. 신규 5xx 코드도 동일 정책 적용.
  ///
  /// In ko, this message translates to:
  /// **'일시적인 오류가 생겼어요. 잠시 후 다시 시도해주세요'**
  String get errorCodeInternalServerError;

  /// LOCK_TIMEOUT(409) — 같은 방에 요청이 몰려 서버가 3초 안에 처리하지 못한 경우. 다시 누르면 된다.
  ///
  /// In ko, this message translates to:
  /// **'요청이 몰려 처리하지 못했어요. 잠시 후 다시 시도해주세요'**
  String get errorCodeLockTimeout;

  /// No description provided for @errorCodeFirebaseInitError.
  ///
  /// In ko, this message translates to:
  /// **'일시적인 오류가 생겼어요. 잠시 후 다시 시도해주세요'**
  String get errorCodeFirebaseInitError;

  /// No description provided for @errorCodeFirebaseConfigNotFound.
  ///
  /// In ko, this message translates to:
  /// **'일시적인 오류가 생겼어요. 잠시 후 다시 시도해주세요'**
  String get errorCodeFirebaseConfigNotFound;

  /// No description provided for @errorCodeEncryptionFailed.
  ///
  /// In ko, this message translates to:
  /// **'일시적인 오류가 생겼어요. 잠시 후 다시 시도해주세요'**
  String get errorCodeEncryptionFailed;

  /// No description provided for @errorCodeDecryptionFailed.
  ///
  /// In ko, this message translates to:
  /// **'일시적인 오류가 생겼어요. 잠시 후 다시 시도해주세요'**
  String get errorCodeDecryptionFailed;

  /// No description provided for @errorCodeInvalidEncryptionKey.
  ///
  /// In ko, this message translates to:
  /// **'일시적인 오류가 생겼어요. 잠시 후 다시 시도해주세요'**
  String get errorCodeInvalidEncryptionKey;

  /// No description provided for @errorCodeSocialLoginFailed.
  ///
  /// In ko, this message translates to:
  /// **'소셜 로그인에 실패했어요'**
  String get errorCodeSocialLoginFailed;

  /// No description provided for @errorCodeAccessTokenExpired.
  ///
  /// In ko, this message translates to:
  /// **'인증 정보가 만료됐어요'**
  String get errorCodeAccessTokenExpired;

  /// No description provided for @errorCodeRefreshTokenExpired.
  ///
  /// In ko, this message translates to:
  /// **'로그인이 만료됐어요. 다시 로그인해주세요'**
  String get errorCodeRefreshTokenExpired;

  /// No description provided for @errorCodeInvalidToken.
  ///
  /// In ko, this message translates to:
  /// **'인증 정보가 올바르지 않아요. 다시 로그인해주세요'**
  String get errorCodeInvalidToken;

  /// No description provided for @errorCodeUnauthenticatedRequest.
  ///
  /// In ko, this message translates to:
  /// **'로그인이 필요해요'**
  String get errorCodeUnauthenticatedRequest;

  /// No description provided for @errorCodeExpiredFirebaseToken.
  ///
  /// In ko, this message translates to:
  /// **'인증이 만료됐어요. 다시 시도해주세요'**
  String get errorCodeExpiredFirebaseToken;

  /// No description provided for @errorCodeInvalidFirebaseToken.
  ///
  /// In ko, this message translates to:
  /// **'인증에 실패했어요. 다시 시도해주세요'**
  String get errorCodeInvalidFirebaseToken;

  /// No description provided for @errorCodeUnsupportedSocialType.
  ///
  /// In ko, this message translates to:
  /// **'지원하지 않는 소셜 로그인 방식이에요'**
  String get errorCodeUnsupportedSocialType;

  /// No description provided for @errorCodeForbiddenAdminOnly.
  ///
  /// In ko, this message translates to:
  /// **'관리자 권한이 필요해요'**
  String get errorCodeForbiddenAdminOnly;

  /// No description provided for @errorCodeNicknameGenerationFailed.
  ///
  /// In ko, this message translates to:
  /// **'회원가입에 실패했어요. 잠시 후 다시 시도해주세요'**
  String get errorCodeNicknameGenerationFailed;

  /// No description provided for @errorCodeFirebaseServerError.
  ///
  /// In ko, this message translates to:
  /// **'일시적인 오류가 생겼어요. 잠시 후 다시 시도해주세요'**
  String get errorCodeFirebaseServerError;

  /// No description provided for @errorCodeUserNotFound.
  ///
  /// In ko, this message translates to:
  /// **'해당 유저를 찾을 수 없어요'**
  String get errorCodeUserNotFound;

  /// No description provided for @errorCodeDuplicatedNickname.
  ///
  /// In ko, this message translates to:
  /// **'이미 사용 중인 닉네임이에요. 다른 닉네임을 선택해주세요'**
  String get errorCodeDuplicatedNickname;

  /// No description provided for @errorCodeCannotWithdraw.
  ///
  /// In ko, this message translates to:
  /// **'진행 중인 게임 세션이 있어 탈퇴할 수 없어요'**
  String get errorCodeCannotWithdraw;

  /// No description provided for @errorCodeRequiredTermsNotAgreed.
  ///
  /// In ko, this message translates to:
  /// **'필수 약관은 모두 동의해야 해요'**
  String get errorCodeRequiredTermsNotAgreed;

  /// No description provided for @errorCodeGameNotFound.
  ///
  /// In ko, this message translates to:
  /// **'요청하신 게임 정보가 존재하지 않아요'**
  String get errorCodeGameNotFound;

  /// No description provided for @errorCodeGameNotInProgress.
  ///
  /// In ko, this message translates to:
  /// **'게임이 진행 중인 상태가 아니에요'**
  String get errorCodeGameNotInProgress;

  /// No description provided for @errorCodeRadioNotAllowedInEventGame.
  ///
  /// In ko, this message translates to:
  /// **'이벤트 게임에서는 무전을 쓸 수 없어요'**
  String get errorCodeRadioNotAllowedInEventGame;

  /// 방장이 무전을 끈 방에서 토큰이 거절됐을 때 (#723, BE RADIO_DISABLED_IN_GAME)
  ///
  /// In ko, this message translates to:
  /// **'이 방은 무전을 쓰지 않아요'**
  String get errorCodeRadioDisabledInGame;

  /// No description provided for @errorCodeOnlyPoliceCanUseRadio.
  ///
  /// In ko, this message translates to:
  /// **'무전은 경찰만 쓸 수 있어요'**
  String get errorCodeOnlyPoliceCanUseRadio;

  /// No description provided for @errorCodeOnlyPoliceCanUseRadioTag.
  ///
  /// In ko, this message translates to:
  /// **'무전은 술래만 쓸 수 있어요'**
  String get errorCodeOnlyPoliceCanUseRadioTag;

  /// No description provided for @errorCodeRadioPoliceWaitingTime.
  ///
  /// In ko, this message translates to:
  /// **'경찰이 출동한 뒤에 쓸 수 있어요'**
  String get errorCodeRadioPoliceWaitingTime;

  /// No description provided for @errorCodeRadioPoliceWaitingTimeTag.
  ///
  /// In ko, this message translates to:
  /// **'술래가 움직이기 시작한 뒤에 쓸 수 있어요'**
  String get errorCodeRadioPoliceWaitingTimeTag;

  /// No description provided for @errorCodeRadioServerBusy.
  ///
  /// In ko, this message translates to:
  /// **'지금 무전 사용자가 많아요\n혼잡이 풀리면 자동으로 연결돼요'**
  String get errorCodeRadioServerBusy;

  /// No description provided for @errorCodeGameNotActive.
  ///
  /// In ko, this message translates to:
  /// **'대기 중이거나 진행 중인 게임에서만 조회할 수 있어요'**
  String get errorCodeGameNotActive;

  /// No description provided for @errorCodeGameNotWaiting.
  ///
  /// In ko, this message translates to:
  /// **'대기 중인 게임에서만 설정을 변경할 수 있어요'**
  String get errorCodeGameNotWaiting;

  /// No description provided for @errorCodeInvalidLocationInterval.
  ///
  /// In ko, this message translates to:
  /// **'위치 공개 주기는 라운드 시간보다 짧아야 해요'**
  String get errorCodeInvalidLocationInterval;

  /// No description provided for @errorCodeInvalidPoliceWaitTime.
  ///
  /// In ko, this message translates to:
  /// **'경찰 대기 시간은 라운드 시간보다 짧아야 해요'**
  String get errorCodeInvalidPoliceWaitTime;

  /// 술래잡기용 — errorCodeInvalidPoliceWaitTime
  ///
  /// In ko, this message translates to:
  /// **'술래 대기 시간은 라운드 시간보다 짧아야 해요'**
  String get errorCodeInvalidPoliceWaitTimeTag;

  /// No description provided for @errorCodeInviteCodeGenerationFailed.
  ///
  /// In ko, this message translates to:
  /// **'초대 코드 생성에 실패했어요. 잠시 후 다시 시도해주세요'**
  String get errorCodeInviteCodeGenerationFailed;

  /// No description provided for @errorCodeInvalidJailRadius.
  ///
  /// In ko, this message translates to:
  /// **'감옥의 반지름이 플레이그라운드의 반지름보다 크거나 같을 수 없어요'**
  String get errorCodeInvalidJailRadius;

  /// No description provided for @errorCodeJailOutsidePlayground.
  ///
  /// In ko, this message translates to:
  /// **'감옥은 플레이그라운드 내부에 완전히 포함되어야 해요'**
  String get errorCodeJailOutsidePlayground;

  /// No description provided for @errorCodeGameAreaNotFound.
  ///
  /// In ko, this message translates to:
  /// **'해당 게임 구역을 찾을 수 없어요'**
  String get errorCodeGameAreaNotFound;

  /// No description provided for @errorCodeAlreadyParticipating.
  ///
  /// In ko, this message translates to:
  /// **'이미 해당 게임에 참가하고 있어요'**
  String get errorCodeAlreadyParticipating;

  /// No description provided for @errorCodeGameAlreadyStarted.
  ///
  /// In ko, this message translates to:
  /// **'이미 시작된 게임에는 참여할 수 없어요'**
  String get errorCodeGameAlreadyStarted;

  /// No description provided for @errorCodeGameFull.
  ///
  /// In ko, this message translates to:
  /// **'게임에 참가할 수 있는 최대 인원을 초과했어요'**
  String get errorCodeGameFull;

  /// No description provided for @errorCodeInvalidInviteCode.
  ///
  /// In ko, this message translates to:
  /// **'입력하신 초대 코드가 유효하지 않아요'**
  String get errorCodeInvalidInviteCode;

  /// No description provided for @errorCodeParticipantNotFound.
  ///
  /// In ko, this message translates to:
  /// **'해당 게임에 참가하지 않은 사용자예요'**
  String get errorCodeParticipantNotFound;

  /// No description provided for @errorCodeNotAParticipant.
  ///
  /// In ko, this message translates to:
  /// **'해당 게임의 참가자가 아니에요'**
  String get errorCodeNotAParticipant;

  /// No description provided for @errorCodeCannotLeaveDuringGame.
  ///
  /// In ko, this message translates to:
  /// **'게임이 시작된 이후에는 방을 나갈 수 없어요'**
  String get errorCodeCannotLeaveDuringGame;

  /// No description provided for @errorCodeLobbyActionNotAllowed.
  ///
  /// In ko, this message translates to:
  /// **'게임이 시작된 이후에는 로비 상태를 변경할 수 없어요'**
  String get errorCodeLobbyActionNotAllowed;

  /// No description provided for @errorCodeNotHost.
  ///
  /// In ko, this message translates to:
  /// **'방장만 할 수 있어요'**
  String get errorCodeNotHost;

  /// No description provided for @errorCodeInvalidTeamComposition.
  ///
  /// In ko, this message translates to:
  /// **'게임을 시작하려면 경찰과 도둑 팀에 각각 최소 1명 이상의 참가자가 필요해요'**
  String get errorCodeInvalidTeamComposition;

  /// 술래잡기용 — errorCodeInvalidTeamComposition
  ///
  /// In ko, this message translates to:
  /// **'게임을 시작하려면 술래와 도망자 팀에 각각 최소 1명 이상의 참가자가 필요해요'**
  String get errorCodeInvalidTeamCompositionTag;

  /// No description provided for @errorCodeNotRobberTeam.
  ///
  /// In ko, this message translates to:
  /// **'도둑 팀만 위치를 전송할 수 있어요'**
  String get errorCodeNotRobberTeam;

  /// 술래잡기용 — errorCodeNotRobberTeam
  ///
  /// In ko, this message translates to:
  /// **'도망자 팀만 위치를 전송할 수 있어요'**
  String get errorCodeNotRobberTeamTag;

  /// No description provided for @errorCodeParticipantGameMismatch.
  ///
  /// In ko, this message translates to:
  /// **'경찰과 도둑이 서로 다른 게임에 참여하고 있어요'**
  String get errorCodeParticipantGameMismatch;

  /// 술래잡기용 — errorCodeParticipantGameMismatch
  ///
  /// In ko, this message translates to:
  /// **'술래와 도망자가 서로 다른 게임에 참여하고 있어요'**
  String get errorCodeParticipantGameMismatchTag;

  /// No description provided for @errorCodeOnlyPoliceCanArrest.
  ///
  /// In ko, this message translates to:
  /// **'경찰 팀만 도둑을 체포할 수 있어요'**
  String get errorCodeOnlyPoliceCanArrest;

  /// 술래잡기용 — errorCodeOnlyPoliceCanArrest
  ///
  /// In ko, this message translates to:
  /// **'술래 팀만 도망자를 잡을 수 있어요'**
  String get errorCodeOnlyPoliceCanArrestTag;

  /// No description provided for @errorCodeOnlyRobberCanBeArrested.
  ///
  /// In ko, this message translates to:
  /// **'도둑 팀만 체포될 수 있어요'**
  String get errorCodeOnlyRobberCanBeArrested;

  /// 술래잡기용 — errorCodeOnlyRobberCanBeArrested
  ///
  /// In ko, this message translates to:
  /// **'도망자 팀만 잡힐 수 있어요'**
  String get errorCodeOnlyRobberCanBeArrestedTag;

  /// No description provided for @errorCodeOnlyRobberCanEscape.
  ///
  /// In ko, this message translates to:
  /// **'도둑 팀만 탈옥할 수 있어요'**
  String get errorCodeOnlyRobberCanEscape;

  /// No description provided for @errorCodeAlreadyArrested.
  ///
  /// In ko, this message translates to:
  /// **'이미 수감된 도둑이에요'**
  String get errorCodeAlreadyArrested;

  /// 술래잡기용 — errorCodeAlreadyArrested
  ///
  /// In ko, this message translates to:
  /// **'이미 잡힌 도망자예요'**
  String get errorCodeAlreadyArrestedTag;

  /// No description provided for @errorCodeNotJailed.
  ///
  /// In ko, this message translates to:
  /// **'수감된 상태에서만 탈옥할 수 있어요'**
  String get errorCodeNotJailed;

  /// No description provided for @errorCodeShrinkRequiresCircleArea.
  ///
  /// In ko, this message translates to:
  /// **'구역 축소는 원형 구역에서만 쓸 수 있어요'**
  String get errorCodeShrinkRequiresCircleArea;

  /// No description provided for @errorCodeInvalidShrinkFinalRadius.
  ///
  /// In ko, this message translates to:
  /// **'구역 축소 반경이 맞지 않아요. 구역을 다시 확인해 주세요'**
  String get errorCodeInvalidShrinkFinalRadius;

  /// No description provided for @errorCodeForceArrestNotAllowedInEventGame.
  ///
  /// In ko, this message translates to:
  /// **'이벤트 게임에서는 쓸 수 없어요'**
  String get errorCodeForceArrestNotAllowedInEventGame;

  /// No description provided for @errorCodeEscapeNotAllowedInMode.
  ///
  /// In ko, this message translates to:
  /// **'이 게임 모드에서는 탈옥할 수 없어요'**
  String get errorCodeEscapeNotAllowedInMode;

  /// No description provided for @errorCodeEventGameNotSupportedInMode.
  ///
  /// In ko, this message translates to:
  /// **'이 게임 모드는 이벤트 게임으로 만들 수 없어요'**
  String get errorCodeEventGameNotSupportedInMode;

  /// No description provided for @errorCodeJailAreaRequired.
  ///
  /// In ko, this message translates to:
  /// **'이 게임 모드는 감옥 구역을 정해야 해요'**
  String get errorCodeJailAreaRequired;

  /// No description provided for @errorCodeJailAreaNotAllowed.
  ///
  /// In ko, this message translates to:
  /// **'이 게임 모드에는 감옥 구역이 없어요'**
  String get errorCodeJailAreaNotAllowed;

  /// No description provided for @errorCodeWithdrawalUserNotFound.
  ///
  /// In ko, this message translates to:
  /// **'가입되지 않은 계정이에요'**
  String get errorCodeWithdrawalUserNotFound;

  /// No description provided for @shrinkAutoOffSnackbar.
  ///
  /// In ko, this message translates to:
  /// **'구역이 작아져서 구역 축소를 껐어요'**
  String get shrinkAutoOffSnackbar;

  /// No description provided for @shrinkTitle.
  ///
  /// In ko, this message translates to:
  /// **'구역 축소'**
  String get shrinkTitle;

  /// No description provided for @shrinkDescOff.
  ///
  /// In ko, this message translates to:
  /// **'구역이 점점 줄어들어요'**
  String get shrinkDescOff;

  /// 구역 축소 켬 — 시작 반경에서 최종 반경까지 (#668)
  ///
  /// In ko, this message translates to:
  /// **'{start} → {end}까지 줄어요'**
  String shrinkDescOn(String start, String end);

  /// No description provided for @shrinkLockTooSmall.
  ///
  /// In ko, this message translates to:
  /// **'구역이 작아서 쓸 수 없어요'**
  String get shrinkLockTooSmall;

  /// No description provided for @shrinkLockNotCircle.
  ///
  /// In ko, this message translates to:
  /// **'원형 구역에서만 쓸 수 있어요'**
  String get shrinkLockNotCircle;

  /// No description provided for @shrinkPinHint.
  ///
  /// In ko, this message translates to:
  /// **'핀으로 그리면 구역 축소를 쓸 수 없어요'**
  String get shrinkPinHint;

  /// 방 설정 무전 카드 설명 한 줄 — 튜토리얼 무전 장면 첫 줄과 같은 문구 (#723)
  ///
  /// In ko, this message translates to:
  /// **'버튼을 길게 누르는 동안 말해요'**
  String get radioCardDesc;

  /// 방 설정 무전 카드 제목 옆 칩 — 세 언어 공통 (#723)
  ///
  /// In ko, this message translates to:
  /// **'Beta'**
  String get radioBetaChip;

  /// 구역 축소 (#668)
  ///
  /// In ko, this message translates to:
  /// **'구역이 줄었어요 ({stage}/4)'**
  String gameShrinkNotice(int stage);

  /// 앱바 — 다음 도둑 위치 공개와 다음 구역 축소까지 남은 시간 한 줄 (#668)
  ///
  /// In ko, this message translates to:
  /// **'위치 공개 {reveal} | 구역 축소 {shrink}'**
  String gameRevealShrinkCountdown(String reveal, String shrink);

  /// No description provided for @gameShrinkFinalNotice.
  ///
  /// In ko, this message translates to:
  /// **'마지막 구역이에요. 더 줄어들지 않아요'**
  String get gameShrinkFinalNotice;

  /// No description provided for @pingOutsideShrunkZone.
  ///
  /// In ko, this message translates to:
  /// **'줄어든 구역 밖에는 핑을 찍을 수 없어요'**
  String get pingOutsideShrunkZone;

  /// 구역 밖 경고 횟수와 다음 경고까지 남은 시간 (#668)
  ///
  /// In ko, this message translates to:
  /// **'경고 {count}/{max} · 다음 경고까지 {formatted}'**
  String zoneWarnStatus(int count, int max, String formatted);

  /// 구역 밖 강제 체포 공지 (#668)
  ///
  /// In ko, this message translates to:
  /// **'[{robberNickname}]님이 구역 밖에 오래 있어서 잡혔어요!'**
  String gameEventForcedArrestNotice(String robberNickname);

  /// No description provided for @errorCodePoliceWaitingTime.
  ///
  /// In ko, this message translates to:
  /// **'경찰은 대기 시간 동안 도둑을 체포할 수 없어요'**
  String get errorCodePoliceWaitingTime;

  /// 술래잡기용 — errorCodePoliceWaitingTime
  ///
  /// In ko, this message translates to:
  /// **'술래는 대기 시간 동안 도망자를 잡을 수 없어요'**
  String get errorCodePoliceWaitingTimeTag;

  /// No description provided for @errorCodeCannotKickYourself.
  ///
  /// In ko, this message translates to:
  /// **'방장은 자기 자신을 강퇴할 수 없어요'**
  String get errorCodeCannotKickYourself;

  /// No description provided for @errorCodeNoticeNotFound.
  ///
  /// In ko, this message translates to:
  /// **'해당 공지사항을 찾을 수 없어요'**
  String get errorCodeNoticeNotFound;

  /// DUPLICATE_TRANSLATION_LANGUAGE·MISSING_ORIGINAL_TRANSLATION 공용. 공지 작성·수정은 어드민 콘솔만 부르므로 앱에는 노출되지 않는다
  ///
  /// In ko, this message translates to:
  /// **'공지 번역 정보가 올바르지 않아요'**
  String get errorCodeNoticeTranslationInvalid;

  /// No description provided for @errorCodeGameResultNotFound.
  ///
  /// In ko, this message translates to:
  /// **'해당 게임 결과를 찾을 수 없어요'**
  String get errorCodeGameResultNotFound;

  /// No description provided for @errorCodeEtcReasonRequired.
  ///
  /// In ko, this message translates to:
  /// **'신고 유형이 기타일 때 사유를 입력해야 해요'**
  String get errorCodeEtcReasonRequired;

  /// No description provided for @errorCodeSelfReport.
  ///
  /// In ko, this message translates to:
  /// **'본인을 신고할 수 없어요'**
  String get errorCodeSelfReport;

  /// No description provided for @errorCodeDuplicateReport.
  ///
  /// In ko, this message translates to:
  /// **'해당 게임에서 이미 신고한 사용자예요'**
  String get errorCodeDuplicateReport;

  /// No description provided for @errorCodeReportNotFound.
  ///
  /// In ko, this message translates to:
  /// **'해당 신고 내역이 존재하지 않아요'**
  String get errorCodeReportNotFound;

  /// 커뮤니티 채팅 신고 — 대상 메시지가 서버에 없음
  ///
  /// In ko, this message translates to:
  /// **'해당 메시지를 찾을 수 없어요'**
  String get errorCodeChatMessageNotFound;

  /// No description provided for @errorCodeReportTargetNotFound.
  ///
  /// In ko, this message translates to:
  /// **'해당 게임에 존재하지 않는 참가자예요'**
  String get errorCodeReportTargetNotFound;

  /// No description provided for @errorCodeInvalidMeetingDate.
  ///
  /// In ko, this message translates to:
  /// **'모임 시간은 지금 이후로 골라주세요'**
  String get errorCodeInvalidMeetingDate;

  /// 커뮤니티 — 댓글이 서버에 없음
  ///
  /// In ko, this message translates to:
  /// **'이미 삭제된 댓글이에요'**
  String get errorCodeCommentNotFound;

  /// 커뮤니티 — 남의 댓글 삭제 시도
  ///
  /// In ko, this message translates to:
  /// **'내가 쓴 댓글만 지울 수 있어요'**
  String get errorCodeForbiddenNotCommentAuthor;

  /// 커뮤니티 — 대댓글 대상이 사라졌거나 조건이 어긋남
  ///
  /// In ko, this message translates to:
  /// **'대댓글을 달려던 댓글이 사라졌어요. 새로고침 후 다시 시도해주세요'**
  String get errorCodeReplyTargetGone;

  /// 커뮤니티 — 2단을 넘는 대댓글 시도
  ///
  /// In ko, this message translates to:
  /// **'대댓글에는 대댓글을 달 수 없어요'**
  String get errorCodeInvalidCommentDepth;

  /// No description provided for @errorCodePostNotFound.
  ///
  /// In ko, this message translates to:
  /// **'이미 삭제된 모집글이에요'**
  String get errorCodePostNotFound;

  /// No description provided for @errorCodeForbiddenNotAuthor.
  ///
  /// In ko, this message translates to:
  /// **'방장만 수정하거나 삭제할 수 있어요'**
  String get errorCodeForbiddenNotAuthor;

  /// No description provided for @errorCodeCountryNotSpecified.
  ///
  /// In ko, this message translates to:
  /// **'국가를 확인할 수 없는 곳이에요. 다른 곳에서 다시 시도해주세요'**
  String get errorCodeCountryNotSpecified;

  /// ADDRESS_LOOKUP_FAILED — 역지오코딩 벤더가 둘 다 실패한 경우. ADDRESS_NOT_FOUND(그 좌표에 주소 자체가 없음)와 달리 일시적 장애라 같은 핀으로 재시도하면 될 수 있다.
  ///
  /// In ko, this message translates to:
  /// **'주소 조회에 실패했어요. 잠시 후 다시 시도해주세요'**
  String get errorCodeAddressLookupFailed;

  /// No description provided for @errorCodeRecruitmentClosed.
  ///
  /// In ko, this message translates to:
  /// **'이미 마감된 모집글이에요'**
  String get errorCodeRecruitmentClosed;

  /// No description provided for @errorCodeUnsupportedListScope.
  ///
  /// In ko, this message translates to:
  /// **'지원하지 않는 목록 범위예요'**
  String get errorCodeUnsupportedListScope;

  /// No description provided for @errorCodeUnsupportedListSort.
  ///
  /// In ko, this message translates to:
  /// **'지원하지 않는 정렬 방식이에요'**
  String get errorCodeUnsupportedListSort;

  /// No description provided for @errorCodeAlreadyJoined.
  ///
  /// In ko, this message translates to:
  /// **'이미 참여한 채팅방이에요'**
  String get errorCodeAlreadyJoined;

  /// No description provided for @errorCodeAuthorCannotLeave.
  ///
  /// In ko, this message translates to:
  /// **'방장은 채팅방을 나갈 수 없어요'**
  String get errorCodeAuthorCannotLeave;

  /// No description provided for @errorCodeChatRoomFull.
  ///
  /// In ko, this message translates to:
  /// **'채팅방 정원이 가득 찼어요'**
  String get errorCodeChatRoomFull;

  /// No description provided for @errorCodeJoinedChatRoomLimitExceeded.
  ///
  /// In ko, this message translates to:
  /// **'참여할 수 있는 채팅방 수를 초과했어요. 다른 채팅방을 나간 뒤 다시 시도해주세요'**
  String get errorCodeJoinedChatRoomLimitExceeded;

  /// No description provided for @errorCodeNotAChatMember.
  ///
  /// In ko, this message translates to:
  /// **'해당 채팅방의 참여자가 아니에요'**
  String get errorCodeNotAChatMember;

  /// No description provided for @errorCodeForbiddenNotChatHost.
  ///
  /// In ko, this message translates to:
  /// **'방장만 참여자를 강퇴할 수 있어요'**
  String get errorCodeForbiddenNotChatHost;

  /// CHAT_MEMBER_NOT_FOUND — 강퇴 대상이 이미 나간 경우. NOT_A_CHAT_MEMBER(내가 멤버가 아님)와 주체가 달라 문구를 나눈다
  ///
  /// In ko, this message translates to:
  /// **'이미 채팅방을 나간 참여자예요'**
  String get errorCodeChatMemberNotFound;

  /// FORBIDDEN_NOT_CHAT_PIN_HOST — 공지 등록·수정·삭제는 방장만. 강퇴의 FORBIDDEN_NOT_CHAT_HOST와 코드가 다르다
  ///
  /// In ko, this message translates to:
  /// **'방장만 공지를 등록하거나 수정할 수 있어요'**
  String get errorCodeForbiddenNotChatPinHost;

  /// CHAT_PIN_NOT_FOUND — 방장이 삭제한 직후 다른 기기에서 수정을 누른 경우
  ///
  /// In ko, this message translates to:
  /// **'등록된 공지가 없어요'**
  String get errorCodeChatPinNotFound;

  /// No description provided for @errorCommunityChatNoticeLoadGeneric.
  ///
  /// In ko, this message translates to:
  /// **'공지를 불러오지 못했어요. 잠시 후 다시 시도해주세요'**
  String get errorCommunityChatNoticeLoadGeneric;

  /// No description provided for @errorCommunityChatNoticeSaveGeneric.
  ///
  /// In ko, this message translates to:
  /// **'공지를 저장하지 못했어요. 잠시 후 다시 시도해주세요'**
  String get errorCommunityChatNoticeSaveGeneric;

  /// No description provided for @errorCommunityChatNoticeDeleteGeneric.
  ///
  /// In ko, this message translates to:
  /// **'공지를 삭제하지 못했어요. 잠시 후 다시 시도해주세요'**
  String get errorCommunityChatNoticeDeleteGeneric;

  /// No description provided for @errorCodeConflictingCountryFilter.
  ///
  /// In ko, this message translates to:
  /// **'국가 조건이 서로 충돌해요'**
  String get errorCodeConflictingCountryFilter;

  /// 좋아요·스크랩 상태가 서버와 어긋났을 때 (ALREADY_LIKED·LIKE_NOT_FOUND·ALREADY_SCRAPPED·SCRAP_NOT_FOUND 공용)
  ///
  /// In ko, this message translates to:
  /// **'이미 반영된 상태예요'**
  String get errorCodeReactionAlreadyApplied;

  /// 맵 핑 선택 카드 — 상대 발견 핑 라벨
  ///
  /// In ko, this message translates to:
  /// **'발견'**
  String get pingFound;

  /// 맵 핑 선택 카드 — 상대 의심 핑 라벨
  ///
  /// In ko, this message translates to:
  /// **'의심'**
  String get pingSuspect;

  /// 핑 rate-limit 쿨다운 중 안내 (마침표 없음)
  ///
  /// In ko, this message translates to:
  /// **'잠시 후 다시 시도해주세요'**
  String get pingCooldownNotice;

  /// 격자를 켠 경찰이 발견 핑을 찍을 때 팀 채팅에 자동으로 올라가는 말 — 보낸 사람 이름으로 나감 (#636)
  ///
  /// In ko, this message translates to:
  /// **'{cell}에서 도둑을 봤어요'**
  String pingChatFoundRobber(String cell);

  /// 술래잡기용 — 격자를 켠 경찰이 발견 핑을 찍을 때 팀 채팅에 자동으로 올라가는 말 — 보낸 사람 이름으로 나감 (#636)
  ///
  /// In ko, this message translates to:
  /// **'{cell}에서 도망자를 봤어요'**
  String pingChatFoundRobberTag(String cell);

  /// 격자를 켠 경찰이 의심 핑을 찍을 때 팀 채팅 자동 문구 (#636)
  ///
  /// In ko, this message translates to:
  /// **'{cell}에 도둑이 있는 것 같아요'**
  String pingChatSuspectRobber(String cell);

  /// 술래잡기용 — 격자를 켠 경찰이 의심 핑을 찍을 때 팀 채팅 자동 문구 (#636)
  ///
  /// In ko, this message translates to:
  /// **'{cell}에 도망자가 있는 것 같아요'**
  String pingChatSuspectRobberTag(String cell);

  /// 격자를 켠 도둑이 발견 핑을 찍을 때 팀 채팅 자동 문구 (#636)
  ///
  /// In ko, this message translates to:
  /// **'{cell}에서 경찰을 봤어요'**
  String pingChatFoundCops(String cell);

  /// 술래잡기용 — 격자를 켠 도둑이 발견 핑을 찍을 때 팀 채팅 자동 문구 (#636)
  ///
  /// In ko, this message translates to:
  /// **'{cell}에서 술래를 봤어요'**
  String pingChatFoundCopsTag(String cell);

  /// 격자를 켠 도둑이 의심 핑을 찍을 때 팀 채팅 자동 문구 (#636)
  ///
  /// In ko, this message translates to:
  /// **'{cell}에 경찰이 있는 것 같아요'**
  String pingChatSuspectCops(String cell);

  /// 술래잡기용 — 격자를 켠 도둑이 의심 핑을 찍을 때 팀 채팅 자동 문구 (#636)
  ///
  /// In ko, this message translates to:
  /// **'{cell}에 술래가 있는 것 같아요'**
  String pingChatSuspectCopsTag(String cell);

  /// 인게임 중도 퇴장 확인 다이얼로그 타이틀
  ///
  /// In ko, this message translates to:
  /// **'게임에서 나갈까요?'**
  String get gameLeaveConfirmTitle;

  /// 인게임 중도 퇴장 확인 다이얼로그 본문
  ///
  /// In ko, this message translates to:
  /// **'진행 중인 게임에서 나가게 돼요'**
  String get gameLeaveConfirmMessage;

  /// 인게임 중도 퇴장 실패 시 스낵바 메시지
  ///
  /// In ko, this message translates to:
  /// **'퇴장하지 못했어요. 잠시 후 다시 시도해주세요'**
  String get gameLeaveFailedMessage;

  /// No description provided for @gameEventArrestSuccessTitle.
  ///
  /// In ko, this message translates to:
  /// **'운영진 검거'**
  String get gameEventArrestSuccessTitle;

  /// 이벤트 모드 — 체포 성공 메시지
  ///
  /// In ko, this message translates to:
  /// **'{nickname} 검거 성공'**
  String gameEventArrestSuccessMessage(String nickname);

  /// No description provided for @gameEventArrestSuccessConfirm.
  ///
  /// In ko, this message translates to:
  /// **'확인'**
  String get gameEventArrestSuccessConfirm;

  /// No description provided for @errorEventArrestRequestFailed.
  ///
  /// In ko, this message translates to:
  /// **'체포 요청 전송에 실패했어요. 다시 시도해 주세요'**
  String get errorEventArrestRequestFailed;

  /// 술래잡기용 — errorEventArrestRequestFailed
  ///
  /// In ko, this message translates to:
  /// **'잡기 요청 전송에 실패했어요. 다시 시도해 주세요'**
  String get errorEventArrestRequestFailedTag;

  /// No description provided for @gameEventResultTitle.
  ///
  /// In ko, this message translates to:
  /// **'수사 종료'**
  String get gameEventResultTitle;

  /// 이벤트 모드 인게임 — 증거보드 진행판 제목
  ///
  /// In ko, this message translates to:
  /// **'검거 현황'**
  String get gameEventProgressTitle;

  /// 이벤트 모드 결과 — 검거한 운영진 수
  ///
  /// In ko, this message translates to:
  /// **'{count, plural, other{운영진 {count}명 검거}}'**
  String gameEventResultArrestCount(int count);

  /// 온보딩 4/4 — 커뮤니티
  ///
  /// In ko, this message translates to:
  /// **'같이 할 사람도 여기서 구해요'**
  String get onboardingCommunityTitle;

  /// 온보딩 4/4 본문
  ///
  /// In ko, this message translates to:
  /// **'동네에서 함께 뛸 사람을 커뮤니티에서 찾아보세요. 장소와 시간을 보고 바로 참여할 수 있어요'**
  String get onboardingCommunityBody;

  /// 온보딩 건너뛰기 버튼
  ///
  /// In ko, this message translates to:
  /// **'건너뛰기'**
  String get buttonSkip;

  /// 마이페이지 이용 안내 — 온보딩 재열람
  ///
  /// In ko, this message translates to:
  /// **'앱 소개 다시 보기'**
  String get settingsGuideAppIntro;

  /// 온보딩 마지막 장 — 온보딩을 닫고 로그인으로 진행
  ///
  /// In ko, this message translates to:
  /// **'시작하기'**
  String get onboardingStartButton;

  /// 당겨서 새로고침 중 스크린리더가 읽는 문구 (화면에는 보이지 않음)
  ///
  /// In ko, this message translates to:
  /// **'불러오는 중이에요'**
  String get refreshLoadingLabel;

  /// 인게임 플로팅 메뉴를 여는 버튼의 스크린리더 문구
  ///
  /// In ko, this message translates to:
  /// **'메뉴 열기'**
  String get gameMenuOpen;

  /// 인게임 플로팅 메뉴를 닫는 버튼의 스크린리더 문구
  ///
  /// In ko, this message translates to:
  /// **'메뉴 닫기'**
  String get gameMenuClose;

  /// 플로팅 메뉴 항목: 좌표 격자 켜고 끄기
  ///
  /// In ko, this message translates to:
  /// **'좌표'**
  String get gameMenuGrid;

  /// 지도 위 버튼(스크린리더가 읽음): 위성 사진 지도 켜고 끄기
  ///
  /// In ko, this message translates to:
  /// **'위성'**
  String get gameMenuSatellite;

  /// 플로팅 메뉴 항목: 참가자 목록
  ///
  /// In ko, this message translates to:
  /// **'참가자'**
  String get gameMenuParticipants;

  /// 플로팅 메뉴 항목: 경찰의 QR 스캔
  ///
  /// In ko, this message translates to:
  /// **'체포'**
  String get gameMenuArrest;

  /// 술래잡기용 — 플로팅 메뉴 항목: 경찰의 QR 스캔
  ///
  /// In ko, this message translates to:
  /// **'잡기'**
  String get gameMenuArrestTag;

  /// 플로팅 메뉴 항목: 도둑의 QR 보여 주기
  ///
  /// In ko, this message translates to:
  /// **'내 QR'**
  String get gameMenuMyQr;

  /// 플로팅 메뉴 항목: 이벤트 게임 경찰의 증거보드
  ///
  /// In ko, this message translates to:
  /// **'증거보드'**
  String get gameMenuEvidence;

  /// No description provided for @tutorialZoneTitle.
  ///
  /// In ko, this message translates to:
  /// **'우리 동네가 플레이그라운드예요'**
  String get tutorialZoneTitle;

  /// No description provided for @tutorialZoneBody.
  ///
  /// In ko, this message translates to:
  /// **'구역 안에서 진짜로 뛰어요'**
  String get tutorialZoneBody;

  /// No description provided for @tutorialMapTitle.
  ///
  /// In ko, this message translates to:
  /// **'게임 중 지도는 이렇게 보여요'**
  String get tutorialMapTitle;

  /// No description provided for @tutorialMapBodyClassic.
  ///
  /// In ko, this message translates to:
  /// **'도둑의 실제 위치가 주기마다 표시돼요'**
  String get tutorialMapBodyClassic;

  /// No description provided for @tutorialMapBodyTag.
  ///
  /// In ko, this message translates to:
  /// **'도망자의 실제 위치가 주기마다 표시돼요'**
  String get tutorialMapBodyTag;

  /// No description provided for @tutorialChaseTitleClassic.
  ///
  /// In ko, this message translates to:
  /// **'경찰은 잡고, 도둑은 도망쳐요'**
  String get tutorialChaseTitleClassic;

  /// No description provided for @tutorialChaseBodyClassic.
  ///
  /// In ko, this message translates to:
  /// **'경찰은 도둑을 쫓아가 실제로 터치해요'**
  String get tutorialChaseBodyClassic;

  /// No description provided for @tutorialChaseTitleTag.
  ///
  /// In ko, this message translates to:
  /// **'술래는 잡고, 도망자는 숨어요'**
  String get tutorialChaseTitleTag;

  /// No description provided for @tutorialChaseBodyTag.
  ///
  /// In ko, this message translates to:
  /// **'술래가 쫓아가 QR을 스캔하면 잡혀요'**
  String get tutorialChaseBodyTag;

  /// No description provided for @tutorialShowQrTitle.
  ///
  /// In ko, this message translates to:
  /// **'터치되면 QR을 보여줘요'**
  String get tutorialShowQrTitle;

  /// 술래잡기용 — tutorialShowQrTitle
  ///
  /// In ko, this message translates to:
  /// **'술래가 오면 QR을 보여줘요'**
  String get tutorialShowQrTitleTag;

  /// No description provided for @tutorialShowQrBody.
  ///
  /// In ko, this message translates to:
  /// **'도둑은 메뉴에서 내 QR을 눌러요'**
  String get tutorialShowQrBody;

  /// 술래잡기용 — tutorialShowQrBody
  ///
  /// In ko, this message translates to:
  /// **'도망자는 메뉴에서 내 QR을 눌러요'**
  String get tutorialShowQrBodyTag;

  /// No description provided for @tutorialScanTitle.
  ///
  /// In ko, this message translates to:
  /// **'QR을 찍으면 체포돼요'**
  String get tutorialScanTitle;

  /// 술래잡기용 — tutorialScanTitle
  ///
  /// In ko, this message translates to:
  /// **'QR을 찍으면 잡혀요'**
  String get tutorialScanTitleTag;

  /// No description provided for @tutorialScanBody.
  ///
  /// In ko, this message translates to:
  /// **'경찰이 도둑의 QR을 스캔하면 체포돼요'**
  String get tutorialScanBody;

  /// 술래잡기용 — tutorialScanBody
  ///
  /// In ko, this message translates to:
  /// **'술래가 도망자의 QR을 스캔하면 잡혀요'**
  String get tutorialScanBodyTag;

  /// No description provided for @tutorialJailTitle.
  ///
  /// In ko, this message translates to:
  /// **'잡히면 감옥으로 가요'**
  String get tutorialJailTitle;

  /// No description provided for @tutorialJailBody.
  ///
  /// In ko, this message translates to:
  /// **'잡힌 도둑은 감옥으로 이동해야 해요'**
  String get tutorialJailBody;

  /// No description provided for @tutorialRescueTitle.
  ///
  /// In ko, this message translates to:
  /// **'동료가 터치하면 풀려나요'**
  String get tutorialRescueTitle;

  /// No description provided for @tutorialRescueBody.
  ///
  /// In ko, this message translates to:
  /// **'잡힌 도둑은 다른 도둑이 터치해야 탈옥할 수 있어요'**
  String get tutorialRescueBody;

  /// No description provided for @tutorialEscapeTitle.
  ///
  /// In ko, this message translates to:
  /// **'감옥을 나가면 탈옥해요'**
  String get tutorialEscapeTitle;

  /// No description provided for @tutorialEscapeBody.
  ///
  /// In ko, this message translates to:
  /// **'3초 동안 감옥 밖에 있으면 자동 탈옥!\n안 되면 탈옥 버튼으로 직접 탈옥해요'**
  String get tutorialEscapeBody;

  /// No description provided for @tutorialOutTitle.
  ///
  /// In ko, this message translates to:
  /// **'잡히면 바로 끝이에요'**
  String get tutorialOutTitle;

  /// No description provided for @tutorialOutBody.
  ///
  /// In ko, this message translates to:
  /// **'감옥은 없어요. 마지막 한 명까지 잡으면 술래가 이겨요'**
  String get tutorialOutBody;

  /// No description provided for @tutorialShrinkTitle.
  ///
  /// In ko, this message translates to:
  /// **'구역이 점점 좁아지기도 해요'**
  String get tutorialShrinkTitle;

  /// No description provided for @tutorialShrinkBodyClassic.
  ///
  /// In ko, this message translates to:
  /// **'방을 만들 때 방장이 선택할 수 있어요\n구역 밖에 있으면 경고 후 자동으로 체포돼요'**
  String get tutorialShrinkBodyClassic;

  /// No description provided for @tutorialShrinkBodyTag.
  ///
  /// In ko, this message translates to:
  /// **'방을 만들 때 방장이 선택할 수 있어요\n구역 밖에 있으면 경고 후 자동으로 잡혀요'**
  String get tutorialShrinkBodyTag;

  /// 방 입장 튜토리얼 무전 장면 제목 (#719) — 튜토리얼은 역할을 모르고 열려 도둑도 본다
  ///
  /// In ko, this message translates to:
  /// **'경찰만 무전기를 쓸 수 있어요'**
  String get tutorialRadioTitle;

  /// 술래잡기용 — tutorialRadioTitle
  ///
  /// In ko, this message translates to:
  /// **'술래만 무전기를 쓸 수 있어요'**
  String get tutorialRadioTitleTag;

  /// 튜토리얼 무전 장면 본문 — 누르는 동안만 송신, 발언권은 한 명 (#719)
  ///
  /// In ko, this message translates to:
  /// **'버튼을 길게 누르는 동안 말해요\n한 번에 한 명만 말할 수 있어요'**
  String get tutorialRadioBody;

  /// 튜토리얼 무전·좌표 장면에서 먼저 말하는 동료 경찰의 예시 닉네임 (radioSpeaking의 nickname 자리, 팀 채팅 미리보기 이름)
  ///
  /// In ko, this message translates to:
  /// **'의민'**
  String get tutorialRadioSampleName;

  /// 튜토리얼 좌표 장면 제목 (#719)
  ///
  /// In ko, this message translates to:
  /// **'좌표로 위치를 알려요'**
  String get tutorialGridTitle;

  /// 튜토리얼 좌표 장면 본문 — 좌표를 켠 사람의 핑은 팀 채팅으로도 간다 (DEC-0100)
  ///
  /// In ko, this message translates to:
  /// **'메뉴에서 좌표를 켜고 지도를 길게 누르면\n칸 이름이 팀 채팅으로도 가요'**
  String get tutorialGridBody;

  /// No description provided for @tutorialFinishTitle.
  ///
  /// In ko, this message translates to:
  /// **'이제 시작하러 가볼까요?'**
  String get tutorialFinishTitle;

  /// No description provided for @tutorialCalloutTouch.
  ///
  /// In ko, this message translates to:
  /// **'터치!'**
  String get tutorialCalloutTouch;

  /// No description provided for @tutorialCalloutArrest.
  ///
  /// In ko, this message translates to:
  /// **'체포!'**
  String get tutorialCalloutArrest;

  /// 술래잡기용 — tutorialCalloutArrest
  ///
  /// In ko, this message translates to:
  /// **'잡았다!'**
  String get tutorialCalloutArrestTag;

  /// 좀비 모드 튜토리얼 좀비 뽑기 장면 제목 (#738, 초안)
  ///
  /// In ko, this message translates to:
  /// **'게임을 시작할 때\n좀비를 무작위로 뽑아요'**
  String get tutorialDrawTitle;

  /// 좀비 모드 튜토리얼 좀비 뽑기 장면 본문 (#738, 초안)
  ///
  /// In ko, this message translates to:
  /// **'방장은 몇 명인지만 정해요'**
  String get tutorialDrawBody;

  /// 좀비 모드 튜토리얼 시야 변화 장면 제목 (#738, 초안)
  ///
  /// In ko, this message translates to:
  /// **'감염이 늘수록 시야가 바뀌어요'**
  String get tutorialSightTitle;

  /// 좀비 모드 튜토리얼 시야 변화 장면 본문 (#738, 초안)
  ///
  /// In ko, this message translates to:
  /// **'처음엔 좀비가 넓게 봐요\n감염이 늘면 생존자가 넓게 봐요'**
  String get tutorialSightBody;

  /// 좀비 모드 튜토리얼 승패 장면 제목 (#738, 초안)
  ///
  /// In ko, this message translates to:
  /// **'한 명이라도 살아남으면\n생존자가 이겨요'**
  String get tutorialWinTitle;

  /// 좀비 모드 튜토리얼 승패 장면 본문 (#738, 초안)
  ///
  /// In ko, this message translates to:
  /// **'모두 감염되면 좀비가 이겨요'**
  String get tutorialWinBody;

  /// 좀비 모드 튜토리얼 시야 장면 제목 (#738, 초안)
  ///
  /// In ko, this message translates to:
  /// **'상대는 내 시야에 들어와야 보여요'**
  String get tutorialVisionTitle;

  /// 좀비 모드 튜토리얼 시야 장면 본문 (#738, 초안)
  ///
  /// In ko, this message translates to:
  /// **'상대 위치는 정해진 시간마다 보여요\n같은 편은 항상 보여요'**
  String get tutorialVisionBody;

  /// 좀비 모드용 — tutorialChaseTitleClassic (#738, 초안)
  ///
  /// In ko, this message translates to:
  /// **'좀비는 잡고, 생존자는 도망쳐요'**
  String get tutorialChaseTitleZombie;

  /// 좀비 모드용 — tutorialChaseBodyClassic (#738, 초안)
  ///
  /// In ko, this message translates to:
  /// **'좀비가 쫓아가 QR을 스캔하면 감염돼요'**
  String get tutorialChaseBodyZombie;

  /// 좀비 모드용 — tutorialShowQrTitle (#738, 초안)
  ///
  /// In ko, this message translates to:
  /// **'좀비가 오면 QR을 보여줘요'**
  String get tutorialShowQrTitleZombie;

  /// 좀비 모드용 — tutorialShowQrBody (#738, 초안)
  ///
  /// In ko, this message translates to:
  /// **'생존자는 메뉴에서 내 QR을 눌러요'**
  String get tutorialShowQrBodyZombie;

  /// 좀비 모드용 — tutorialScanTitle (#738, 초안)
  ///
  /// In ko, this message translates to:
  /// **'QR을 찍으면 감염돼요'**
  String get tutorialScanTitleZombie;

  /// 좀비 모드용 — tutorialScanBody (#738, 초안)
  ///
  /// In ko, this message translates to:
  /// **'좀비가 생존자의 QR을 스캔하면 감염돼요'**
  String get tutorialScanBodyZombie;

  /// 좀비 모드 튜토리얼 감염 장면 제목 (#738, 초안)
  ///
  /// In ko, this message translates to:
  /// **'감염되면 바로 좀비가 돼요'**
  String get tutorialInfectTitle;

  /// 좀비 모드 튜토리얼 감염 장면 본문 (#738, 초안)
  ///
  /// In ko, this message translates to:
  /// **'감옥에 가지 않고\n바로 남은 생존자를 쫓아요'**
  String get tutorialInfectBody;

  /// 좀비 모드용 — tutorialShrinkBodyClassic (#738, 초안)
  ///
  /// In ko, this message translates to:
  /// **'방을 만들 때 방장이 고를 수 있어요\n구역 밖에 오래 있으면 경고를 받은 뒤 감염돼요'**
  String get tutorialShrinkBodyZombie;

  /// 좀비 모드용 — tutorialRadioTitle (#738, 초안)
  ///
  /// In ko, this message translates to:
  /// **'좀비만 무전기를 쓸 수 있어요'**
  String get tutorialRadioTitleZombie;

  /// 좀비 모드용 — tutorialCalloutArrest (#738, 초안)
  ///
  /// In ko, this message translates to:
  /// **'감염!'**
  String get tutorialCalloutArrestZombie;

  /// No description provided for @onboardingRunTitle.
  ///
  /// In ko, this message translates to:
  /// **'밖에서 진짜로 뛰는 게임이에요'**
  String get onboardingRunTitle;

  /// No description provided for @onboardingRunBody.
  ///
  /// In ko, this message translates to:
  /// **'우리 동네가 플레이그라운드가 돼요'**
  String get onboardingRunBody;

  /// No description provided for @onboardingPickTitle.
  ///
  /// In ko, this message translates to:
  /// **'뛸 구역은 직접 정해요'**
  String get onboardingPickTitle;

  /// No description provided for @onboardingPickBody.
  ///
  /// In ko, this message translates to:
  /// **'방을 만들 때 지도에서 구역을 골라요'**
  String get onboardingPickBody;

  /// No description provided for @onboardingFriendsTitle.
  ///
  /// In ko, this message translates to:
  /// **'초대 코드로 친구를 불러요'**
  String get onboardingFriendsTitle;

  /// No description provided for @onboardingFriendsBody.
  ///
  /// In ko, this message translates to:
  /// **'코드나 QR을 공유하면 같은 방에 들어와요'**
  String get onboardingFriendsBody;

  /// No description provided for @onboardingGuideTitle.
  ///
  /// In ko, this message translates to:
  /// **'앱이 게임을 진행해요'**
  String get onboardingGuideTitle;

  /// No description provided for @onboardingGuideBody.
  ///
  /// In ko, this message translates to:
  /// **'남은 시간도, 구역 이탈도 앱이 알려줘요'**
  String get onboardingGuideBody;

  /// No description provided for @onboardingRecordTitle.
  ///
  /// In ko, this message translates to:
  /// **'달린 기록도 남아요'**
  String get onboardingRecordTitle;

  /// No description provided for @onboardingRecordBody.
  ///
  /// In ko, this message translates to:
  /// **'게임이 끝나면 이동 경로와 거리를 볼 수 있어요'**
  String get onboardingRecordBody;

  /// 다른 경찰이 무전 버튼을 누르고 말하는 동안 무전 버튼 위 파란 알약 — 채팅 말풍선과 헷갈리지 않게 '무전'을 넣었다 (#697)
  ///
  /// In ko, this message translates to:
  /// **'{nickname} 무전 중'**
  String radioSpeaking(String nickname);

  /// 참가자 목록에 아직 없는 경찰이 말할 때 이름 대신 쓰는 말 (radioSpeaking의 nickname 자리)
  ///
  /// In ko, this message translates to:
  /// **'경찰'**
  String get radioSpeakerFallback;

  /// No description provided for @radioSpeakerFallbackTag.
  ///
  /// In ko, this message translates to:
  /// **'술래'**
  String get radioSpeakerFallbackTag;

  /// 무전 마이크 권한 안내 다이얼로그 타이틀 (거부한 뒤 무전 버튼을 다시 눌렀을 때)
  ///
  /// In ko, this message translates to:
  /// **'마이크 권한 필요'**
  String get dialogMicPermissionTitle;

  /// 무전 마이크 권한 안내 다이얼로그 본문
  ///
  /// In ko, this message translates to:
  /// **'무전으로 말하려면 마이크 권한이 필요해요\n설정에서 마이크 권한을 허용해주세요'**
  String get dialogMicPermissionMessage;

  /// 혼잡으로 막혔던 무전이 풀려 연결된 순간 스낵바 (#722)
  ///
  /// In ko, this message translates to:
  /// **'무전이 연결됐어요'**
  String get radioConnected;

  /// No description provided for @errorCodeInvalidStartChaserCount.
  ///
  /// In ko, this message translates to:
  /// **'시작 좀비는 1명부터 참가자 수보다 적게 정할 수 있어요'**
  String get errorCodeInvalidStartChaserCount;

  /// No description provided for @errorCodeTooManyStartChasers.
  ///
  /// In ko, this message translates to:
  /// **'참가자가 좀비 수보다 많아야 시작할 수 있어요'**
  String get errorCodeTooManyStartChasers;

  /// No description provided for @errorCodeTeamChangeNotAllowedInMode.
  ///
  /// In ko, this message translates to:
  /// **'이 모드는 게임을 시작할 때 팀을 무작위로 정해요'**
  String get errorCodeTeamChangeNotAllowedInMode;

  /// No description provided for @errorCodeChatNotAllowedInMode.
  ///
  /// In ko, this message translates to:
  /// **'이 모드는 채팅 없이 진행해요'**
  String get errorCodeChatNotAllowedInMode;

  /// No description provided for @errorCodeInvalidPoliceWaitTimeZombie.
  ///
  /// In ko, this message translates to:
  /// **'좀비 대기 시간은 라운드 시간보다 짧게 정할 수 있어요'**
  String get errorCodeInvalidPoliceWaitTimeZombie;

  /// No description provided for @errorCodeInvalidTeamCompositionZombie.
  ///
  /// In ko, this message translates to:
  /// **'게임을 시작하려면 참가자가 2명 이상 필요해요'**
  String get errorCodeInvalidTeamCompositionZombie;

  /// 현상수배 모드용 — 대기실 시작 버튼이 꺼진 이유 (4명 미만)
  ///
  /// In ko, this message translates to:
  /// **'게임을 시작하려면 참가자가 4명 이상 필요해요'**
  String get errorCodeInvalidTeamCompositionWanted;

  /// No description provided for @errorCodeParticipantGameMismatchZombie.
  ///
  /// In ko, this message translates to:
  /// **'좀비와 생존자가 서로 다른 게임에 참여하고 있어요'**
  String get errorCodeParticipantGameMismatchZombie;

  /// No description provided for @errorCodeOnlyPoliceCanArrestZombie.
  ///
  /// In ko, this message translates to:
  /// **'좀비만 생존자를 감염시킬 수 있어요'**
  String get errorCodeOnlyPoliceCanArrestZombie;

  /// No description provided for @errorCodeOnlyRobberCanBeArrestedZombie.
  ///
  /// In ko, this message translates to:
  /// **'생존자의 QR만 스캔할 수 있어요'**
  String get errorCodeOnlyRobberCanBeArrestedZombie;

  /// No description provided for @errorCodePoliceWaitingTimeZombie.
  ///
  /// In ko, this message translates to:
  /// **'좀비가 출동한 뒤부터 생존자를 감염시킬 수 있어요'**
  String get errorCodePoliceWaitingTimeZombie;

  /// No description provided for @errorCodeOnlyPoliceCanUseRadioZombie.
  ///
  /// In ko, this message translates to:
  /// **'무전은 좀비만 쓸 수 있어요'**
  String get errorCodeOnlyPoliceCanUseRadioZombie;

  /// No description provided for @errorCodeRadioPoliceWaitingTimeZombie.
  ///
  /// In ko, this message translates to:
  /// **'좀비가 움직이기 시작한 뒤에 쓸 수 있어요'**
  String get errorCodeRadioPoliceWaitingTimeZombie;

  /// 좀비 모드 — 모드 선택 카드 설명
  ///
  /// In ko, this message translates to:
  /// **'잡히면 좀비가 되어 함께 쫓아요'**
  String get modeCardZombieDescription;

  /// 현상수배 — 모드 선택 카드 설명
  ///
  /// In ko, this message translates to:
  /// **'모두가 수배범 한 명을 쫓아요'**
  String get modeCardWantedDescription;

  /// 모드 선택 카드 — 이기는 조건 소제목
  ///
  /// In ko, this message translates to:
  /// **'이기는 조건'**
  String get modeCardWinLabel;

  /// 모드 선택 카드 — 경찰과 도둑 이기는 조건
  ///
  /// In ko, this message translates to:
  /// **'끝까지 한 명이라도 남으면 도둑 승리'**
  String get modeCardCopsAndRobbersWin;

  /// 모드 선택 카드 — 술래잡기 이기는 조건
  ///
  /// In ko, this message translates to:
  /// **'끝까지 한 명이라도 남으면 도망자 승리'**
  String get modeCardHideAndSeekWin;

  /// 모드 선택 카드 — 좀비 이기는 조건
  ///
  /// In ko, this message translates to:
  /// **'끝까지 한 명이라도 남으면 생존자 승리'**
  String get modeCardZombieWin;

  /// 모드 선택 카드 — 현상수배 이기는 조건
  ///
  /// In ko, this message translates to:
  /// **'현상금을 가장 많이 모으면 1등'**
  String get modeCardWantedWin;

  /// 좀비 모드 — 게임 설정 — 시작 좀비 수 라벨
  ///
  /// In ko, this message translates to:
  /// **'시작 좀비 수'**
  String get fieldStartZombieCount;

  /// 좀비 모드 — 방 생성 — 시작 좀비 수 범위 경고 (max는 참여 인원 - 1)
  ///
  /// In ko, this message translates to:
  /// **'시작 좀비 수는 1명부터 {max}명까지 설정할 수 있어요'**
  String warnStartZombieRange(int max);

  /// 좀비 모드용 — 게임 설정 — 위치 공유 간격 라벨
  ///
  /// In ko, this message translates to:
  /// **'위치 공유 간격'**
  String get fieldLocationShareIntervalZombie;

  /// 좀비 모드용 — 게임 설정 — 경찰 출동 시간 라벨
  ///
  /// In ko, this message translates to:
  /// **'좀비 시작 시간'**
  String get fieldPoliceDispatchTimeZombie;

  /// 좀비 모드용 — 게임 설정 — 경찰 출동 시작 지연 시간 표기
  ///
  /// In ko, this message translates to:
  /// **'생존자 시작 후 {minutes}분 뒤'**
  String gameSettingPoliceStartDelayZombie(int minutes);

  /// 좀비 모드용 — 방 생성 — 경찰 시작 시간 값 앞 문구
  ///
  /// In ko, this message translates to:
  /// **'생존자 시작 후'**
  String get gameSettingPoliceStartPrefixZombie;

  /// 좀비 모드용 — 위치 공유 0분 안내
  ///
  /// In ko, this message translates to:
  /// **'위치를 공유하지 않아요!'**
  String get gameSettingNoLocationShareWarningZombie;

  /// 좀비 모드용 — 방 생성 — 경찰 시작 시간 하한 경고
  ///
  /// In ko, this message translates to:
  /// **'좀비 시작 시간은 1분부터 설정할 수 있어요'**
  String get warnPoliceWaitMinZombie;

  /// 좀비 모드용 — 대기실 — 좀비 칸 제목
  ///
  /// In ko, this message translates to:
  /// **'좀비'**
  String get lobbyZombieTitle;

  /// 좀비 모드용 — 대기실 — 좀비 칸 제목 옆 인원 안내
  ///
  /// In ko, this message translates to:
  /// **'시작할 때 무작위 {count}명'**
  String lobbyZombieRandomCount(int count);

  /// 좀비 모드용 — 대기실 — 좀비 캐릭터 이름 자리 문구
  ///
  /// In ko, this message translates to:
  /// **'누가 될까요?'**
  String get lobbyZombieWhoLabel;

  /// 좀비 모드용 — 대기실 — 참가자 칸 제목
  ///
  /// In ko, this message translates to:
  /// **'참가자'**
  String get lobbyParticipantsTitle;

  /// 좀비 모드용 — 대기실 — 시작 확인창 좀비 캐릭터 아래 인원
  ///
  /// In ko, this message translates to:
  /// **'좀비 {count}명'**
  String dialogStartGamePoliceCountZombie(int count);

  /// 현상수배 모드용 — 대기실 — 시작 확인창 보안관 캐릭터 아래 인원
  ///
  /// In ko, this message translates to:
  /// **'보안관 {count}명'**
  String dialogStartGamePoliceCountWanted(int count);

  /// 좀비 모드용 — 대기실 — 시작 확인창 생존자 캐릭터 아래 인원
  ///
  /// In ko, this message translates to:
  /// **'생존자 {count}명'**
  String dialogStartGameRobberCountZombie(int count);

  /// 현상수배 모드용 — 대기실 — 시작 확인창 수배범 캐릭터 아래 인원 (늘 1명)
  ///
  /// In ko, this message translates to:
  /// **'수배범 {count}명'**
  String dialogStartGameRobberCountWanted(int count);

  /// 좀비 모드용 — 카톡 등 공유 시 본문 (URL 은 별도로 append)
  ///
  /// In ko, this message translates to:
  /// **'친구가 좀비 모드 방에 초대했어요! 초대 코드 {inviteCode}'**
  String shareInviteMessageZombie(String inviteCode);

  /// 현상수배 모드용 — 카톡 등 공유 시 본문 (URL 은 별도로 append)
  ///
  /// In ko, this message translates to:
  /// **'친구가 현상수배 모드 방에 초대했어요! 초대 코드 {inviteCode}'**
  String shareInviteMessageWanted(String inviteCode);

  /// 좀비 모드용 — 게임 규칙 — 좀비 목표 앞 문구
  ///
  /// In ko, this message translates to:
  /// **'좀비는 모든 생존자를 찾아서'**
  String get gameRulesCopGoalPrefixZombie;

  /// 좀비 모드용 — 게임 규칙 — 좀비 목표 강조 문구
  ///
  /// In ko, this message translates to:
  /// **'감염시키면,'**
  String get gameRulesCopGoalSuffixZombie;

  /// 좀비 모드용 — 게임 규칙 — 생존자 목표 앞 문구
  ///
  /// In ko, this message translates to:
  /// **'\n생존자는'**
  String get gameRulesRobberGoalPrefixZombie;

  /// 좀비 모드용 — 게임 규칙 — 위치 공유 1줄
  ///
  /// In ko, this message translates to:
  /// **'양 팀의 위치는'**
  String get gameRulesLocationShareLine1Zombie;

  /// 좀비 모드용 — 게임 규칙 — 위치 공유 2줄 (주기 강조)
  ///
  /// In ko, this message translates to:
  /// **'{minutes}분마다'**
  String gameRulesLocationShareLine2Zombie(int minutes);

  /// 좀비 모드용 — 게임 규칙 — 위치 공유 3줄
  ///
  /// In ko, this message translates to:
  /// **'공유되고, 상대는 내 시야에 들어와야 보여요'**
  String get gameRulesLocationShareLine3Zombie;

  /// 역할 배너 설명(좀비 모드). role은 팀 이름이며 강조색으로 보인다
  ///
  /// In ko, this message translates to:
  /// **'이번 판은 {role}예요'**
  String startRoleSentenceZombie(String role);

  /// 좀비 모드 — 좀비 역할 배너 제목. 줄바꿈 위치 그대로 두 줄로 보인다
  ///
  /// In ko, this message translates to:
  /// **'생존자를 찾아\n모두 감염시켜요!'**
  String get startTitlePoliceZombie;

  /// 좀비 모드 — 좀비 역할 배너 제목에서 강조색으로 보이는 부분
  ///
  /// In ko, this message translates to:
  /// **'감염시켜요!'**
  String get startTitlePoliceAccentZombie;

  /// 좀비 모드 — 생존자 역할 배너 제목. 줄바꿈 위치 그대로 두 줄로 보인다
  ///
  /// In ko, this message translates to:
  /// **'좀비를 피해\n끝까지 생존해요!'**
  String get startTitleRobberZombie;

  /// 좀비 모드 — 생존자 역할 배너 제목에서 강조색으로 보이는 부분
  ///
  /// In ko, this message translates to:
  /// **'생존해요!'**
  String get startTitleRobberAccentZombie;

  /// 좀비 모드 — 대기 장면 카운트다운 라벨
  ///
  /// In ko, this message translates to:
  /// **'좀비 출동까지'**
  String get startWaitCountdownLabelZombie;

  /// 좀비 모드 — 좀비 대기 장면 안내
  ///
  /// In ko, this message translates to:
  /// **'생존자가 달아나는 중이에요!'**
  String get startWaitPoliceTitleZombie;

  /// 좀비 모드 — 생존자 대기 장면 안내
  ///
  /// In ko, this message translates to:
  /// **'좀비에게서 멀리 도망가요!'**
  String get startWaitRobberTitleZombie;

  /// 좀비 모드 — 좀비 팀 미션 카드 라벨
  ///
  /// In ko, this message translates to:
  /// **'좀비 팀 미션'**
  String get startMissionPoliceLabelZombie;

  /// 좀비 모드 — 생존자 팀 미션 카드 라벨
  ///
  /// In ko, this message translates to:
  /// **'생존자 팀 미션'**
  String get startMissionRobberLabelZombie;

  /// 좀비 모드 — 좀비 팀 미션 본문
  ///
  /// In ko, this message translates to:
  /// **'생존자를 찾아 QR로 모두 감염시켜요'**
  String get startMissionPoliceZombie;

  /// 좀비 모드 — 생존자 팀 미션 본문
  ///
  /// In ko, this message translates to:
  /// **'게임이 끝날 때까지 좀비를 피해 살아남아요'**
  String get startMissionRobberZombie;

  /// 좀비 모드 — 규칙 — 좀비 QR 감염
  ///
  /// In ko, this message translates to:
  /// **'생존자의 QR을 스캔하면 감염시켜요'**
  String get startRuleQrArrestZombie;

  /// 좀비 모드 — 규칙(좀비 시점) — 위치 공개 주기와 시야
  ///
  /// In ko, this message translates to:
  /// **'위치는 {minutes}분마다 공개되고, 생존자는 내 시야에 들어와야 보여요'**
  String startRuleRobberRevealZombie(int minutes);

  /// 좀비 모드 — 규칙(생존자 시점) — QR 감염
  ///
  /// In ko, this message translates to:
  /// **'좀비가 내 QR을 스캔하면 감염돼요'**
  String get startRuleQrCaughtZombie;

  /// 좀비 모드 — 규칙(생존자 시점) — 위치 공개 주기와 시야
  ///
  /// In ko, this message translates to:
  /// **'위치는 {minutes}분마다 공개되고, 좀비는 내 시야에 들어와야 보여요'**
  String startRuleMyRevealZombie(int minutes);

  /// 좀비 모드 — 규칙 — 승리 조건
  ///
  /// In ko, this message translates to:
  /// **'좀비는 모든 생존자를 감염시키면, 생존자는 한 명이라도 끝까지 살아남으면 승리해요'**
  String get startRuleWinZombie;

  /// 좀비 모드 — 규칙 다시 보기 — 위치 공개 주기와 시야
  ///
  /// In ko, this message translates to:
  /// **'위치는 {minutes}분마다 공개되고, 상대는 내 시야에 들어와야 보여요'**
  String startRuleTeamRevealZombie(int minutes);

  /// 좀비 모드 — 좀비 시작까지 남은 시간 카운트다운 (mm:ss 포함)
  ///
  /// In ko, this message translates to:
  /// **'좀비 시작까지 {formatted}'**
  String gamePoliceStartCountdownZombie(String formatted);

  /// 좀비 모드 — 감염 공지 — @icon_police/@icon_robber 마커는 채팅 버블에서 SVG로 치환
  ///
  /// In ko, this message translates to:
  /// **'@icon_police [{policeNickname}]님이 @icon_robber [{robberNickname}]님을 감염시켰어요!'**
  String gameEventArrestNoticeZombie(
    String policeNickname,
    String robberNickname,
  );

  /// 좀비 모드 — 구역 밖에 오래 있어 감염된 공지 (#668)
  ///
  /// In ko, this message translates to:
  /// **'[{robberNickname}]님이 구역 밖에 오래 있어서 감염됐어요!'**
  String gameEventForcedArrestNoticeZombie(String robberNickname);

  /// 좀비 모드 — 좀비 출동 확정
  ///
  /// In ko, this message translates to:
  /// **'좀비가 움직여요! 생존자는 어서 도망가요!'**
  String get gameEventPoliceMoveZombie;

  /// 좀비 모드 — 잠금 화면 게임 현황 — Android 알림 본문의 남은 생존자 수 (감염자가 명단에서 빠져 전체 수는 보여 주지 않는다)
  ///
  /// In ko, this message translates to:
  /// **'남은 생존자 {count}명'**
  String lockScreenRemainingRobbersZombie(int count);

  /// 좀비 모드 — 게임 종료 결과 — 남은 생존자 라벨
  ///
  /// In ko, this message translates to:
  /// **'남은 생존자'**
  String get fieldRemainingRobbersZombie;

  /// 좀비 모드 — 감염 실패 — 좀비 대기 시간 중
  ///
  /// In ko, this message translates to:
  /// **'좀비가 출동한 뒤부터 생존자를 감염시킬 수 있어요'**
  String get errorCannotArrestDuringWaitZombie;

  /// 좀비 모드 — QR 스캐너 제목: 생존자 QR 스캔
  ///
  /// In ko, this message translates to:
  /// **'생존자의 QR을 스캔해요'**
  String get qrScannerWantedRobberTitleZombie;

  /// 좀비 모드 — 감염 확인 모달 제목
  ///
  /// In ko, this message translates to:
  /// **'이 플레이어를 감염시켰나요?'**
  String get dialogArrestConfirmTitleZombie;

  /// 좀비 모드 — 플로팅 메뉴 항목: 좀비의 QR 스캔
  ///
  /// In ko, this message translates to:
  /// **'감염'**
  String get gameMenuArrestZombie;

  /// 좀비 모드 — 내 QR 안내 문구
  ///
  /// In ko, this message translates to:
  /// **'좀비에게 QR을 보여줘요'**
  String get gameQrDisplayMessageZombie;

  /// 좀비 모드 — 위치 공개 안내 (양쪽 모두 공개)
  ///
  /// In ko, this message translates to:
  /// **'모두의 위치가 보여요!'**
  String get gameEventLocationRevealZombie;

  /// 좀비 모드 — 다음 위치 공개까지 남은 시간 카운트다운 (mm:ss 포함)
  ///
  /// In ko, this message translates to:
  /// **'다음 위치 공개까지 {formatted}'**
  String gameLocationRevealCountdownZombie(String formatted);

  /// No description provided for @radioSpeakerFallbackZombie.
  ///
  /// In ko, this message translates to:
  /// **'좀비'**
  String get radioSpeakerFallbackZombie;

  /// 좀비 모드 — 게임 종료 사유 — 생존자 전원 감염
  ///
  /// In ko, this message translates to:
  /// **'생존자가 모두 감염됐어요!'**
  String get gameOverReasonAllArrestedZombie;

  /// 좀비 모드 — 게임 종료 사유 — 좀비 전원 퇴장
  ///
  /// In ko, this message translates to:
  /// **'좀비가 모두 나갔어요!'**
  String get gameOverReasonPoliceForfeitedZombie;

  /// 좀비 모드 — 게임 종료 사유 — 마지막 생존자 퇴장
  ///
  /// In ko, this message translates to:
  /// **'마지막 생존자가 나갔어요!'**
  String get gameOverReasonRobberForfeitedZombie;

  /// 좀비 모드 — 게임 종료 결과 — 전체 탭 감염 횟수 라벨
  ///
  /// In ko, this message translates to:
  /// **'감염 횟수'**
  String get labelArrestCountZombie;

  /// 좀비 모드 — 게임 종료 결과 — 개인 탭 내가 감염시킨 횟수 라벨
  ///
  /// In ko, this message translates to:
  /// **'내가 감염시킨 횟수'**
  String get labelMyArrestCountZombie;

  /// 좀비 모드 — 게임 종료 결과 — 개인 탭 팀 감염 기여도 라벨
  ///
  /// In ko, this message translates to:
  /// **'팀 감염 기여도'**
  String get labelTeamArrestShareZombie;

  /// 좀비 모드 — MVP 공개 화면 — 좀비 팀 MVP 라벨
  ///
  /// In ko, this message translates to:
  /// **'좀비 팀 MVP'**
  String get labelPoliceTeamMvpZombie;

  /// 좀비 모드 — MVP 공개 화면 — 생존자 팀 MVP 라벨
  ///
  /// In ko, this message translates to:
  /// **'생존자 팀 MVP'**
  String get labelRobberTeamMvpZombie;

  /// 좀비 모드 — MVP 공개 화면 — 좀비 MVP 닉네임 아래 문구
  ///
  /// In ko, this message translates to:
  /// **'좀비 팀 최고의 활약'**
  String get mvpRevealPoliceSubtitleZombie;

  /// 좀비 모드 — MVP 공개 화면 — 생존자 MVP 닉네임 아래 문구
  ///
  /// In ko, this message translates to:
  /// **'생존자 팀 최고의 활약'**
  String get mvpRevealRobberSubtitleZombie;

  /// 좀비 모드 — 좀비로 뽑힌 사람의 역할 공개 — 경보 장면 위쪽 경고 띠에 반복되는 문구 (초안)
  ///
  /// In ko, this message translates to:
  /// **'감염자가 생겼어요'**
  String get startAlarmTapeTopZombie;

  /// 좀비 모드 — 좀비로 뽑힌 사람의 역할 공개 — 경보 장면 아래쪽 경고 띠에 반복되는 문구 (초안)
  ///
  /// In ko, this message translates to:
  /// **'모두 대피해요'**
  String get startAlarmTapeBottomZombie;

  /// No description provided for @radioPttLabel.
  ///
  /// In ko, this message translates to:
  /// **'무전'**
  String get radioPttLabel;

  /// 현상수배 설정 항목 — 판 수
  ///
  /// In ko, this message translates to:
  /// **'판 수'**
  String get wantedSettingRounds;

  /// 현상수배 설정 값 — 판 수 (4 이상)
  ///
  /// In ko, this message translates to:
  /// **'{count}판'**
  String wantedSettingRoundsValue(int count);

  /// 현상수배 설정 항목 — 한 판의 수배 시간 (도망 시간 제외)
  ///
  /// In ko, this message translates to:
  /// **'수배 시간'**
  String get wantedSettingRoundTime;

  /// 현상수배 설정 항목 — 보안관이 출동하기 전 시간
  ///
  /// In ko, this message translates to:
  /// **'도망 시간'**
  String get wantedSettingHeadStart;

  /// 현상수배 설정 항목 — 수배범 위치 공개 간격
  ///
  /// In ko, this message translates to:
  /// **'위치 공개'**
  String get wantedSettingRevealInterval;

  /// 현상수배 설정 값 — 1분 미만 시간
  ///
  /// In ko, this message translates to:
  /// **'{seconds}초'**
  String wantedDurationSeconds(int seconds);

  /// 현상수배 설정 값 — 분과 초
  ///
  /// In ko, this message translates to:
  /// **'{minutes}분 {seconds}초'**
  String wantedDurationMinutesSeconds(int minutes, int seconds);

  /// 현상수배 설정의 − 버튼 접근성 이름
  ///
  /// In ko, this message translates to:
  /// **'{label} 줄이기'**
  String wantedSettingDecrease(String label);

  /// 현상수배 설정의 + 버튼 접근성 이름
  ///
  /// In ko, this message translates to:
  /// **'{label} 늘리기'**
  String wantedSettingIncrease(String label);

  /// 현상수배 판 전환 장면 — 지금 판 번호와 전체 판 수 (임시 장면)
  ///
  /// In ko, this message translates to:
  /// **'{total}판 중 {current}번째 판'**
  String wantedSceneRound(int current, int total);

  /// 현상수배 판 전환 장면 — 내가 이번 판 수배범일 때 (임시 장면)
  ///
  /// In ko, this message translates to:
  /// **'이번 판은 수배범이에요'**
  String get wantedSceneYou;

  /// 현상수배 판 전환 장면 — 이번 판 수배범이 다른 사람일 때. name은 닉네임 (임시 장면)
  ///
  /// In ko, this message translates to:
  /// **'이번 판 수배범은\n{name}님이에요'**
  String wantedSceneOther(String name);

  /// 현상수배 판 전환 장면 — 지난 판에 name이 수배범을 잡았을 때 (임시 장면)
  ///
  /// In ko, this message translates to:
  /// **'{name}님이 잡았어요'**
  String wantedSceneCaught(String name);

  /// 현상수배 판 전환 장면 — 지난 판 수배범이 끝까지 잡히지 않았을 때 (임시 장면)
  ///
  /// In ko, this message translates to:
  /// **'수배범이 끝까지 버텼어요'**
  String get wantedSceneSurvived;

  /// 현상수배 판 전환 장면 — 지난 판이 승자 없이 끝나 현상금이 이번 판으로 넘어왔을 때 (임시 장면)
  ///
  /// In ko, this message translates to:
  /// **'현상금이 이번 판으로 넘어왔어요'**
  String get wantedSceneCarried;

  /// 현상수배 판 전환 장면 — 이번 판 현상금 (임시 장면)
  ///
  /// In ko, this message translates to:
  /// **'현상금 {amount}'**
  String wantedSceneBounty(int amount);

  /// 현상수배 — 판 시간이 끝난 뒤 10초 유예 안내 (게임 화면 위 배너)
  ///
  /// In ko, this message translates to:
  /// **'10초 안에 QR을 찍으면 검거돼요'**
  String get wantedGraceBanner;

  /// 현상수배 마지막 결과 화면 — 순위 목록 제목
  ///
  /// In ko, this message translates to:
  /// **'순위'**
  String get wantedResultRanking;

  /// 현상수배 마지막 결과 화면 — 순위 목록의 점수(모은 현상금) 열 제목
  ///
  /// In ko, this message translates to:
  /// **'현상금'**
  String get wantedResultBounty;

  /// 현상수배 마지막 결과 화면 — 판별 결과 목록 제목
  ///
  /// In ko, this message translates to:
  /// **'판별 결과'**
  String get wantedResultRounds;

  /// 현상수배 마지막 결과 화면 — 등수. 동점이면 같은 등수가 두 번 나온다
  ///
  /// In ko, this message translates to:
  /// **'{rank}위'**
  String wantedResultRank(int rank);

  /// 현상수배 마지막 결과 화면 — 판별 결과 한 줄의 머리글. 바로 아래 줄에 그 판 수배범 닉네임이 온다
  ///
  /// In ko, this message translates to:
  /// **'{round}번째 판 수배범'**
  String wantedResultRoundWanted(int round);

  /// 현상수배 마지막 결과 화면 — 그 판의 현상금을 아무도 받지 못했을 때
  ///
  /// In ko, this message translates to:
  /// **'현상금을 받은 사람이 없어요'**
  String get wantedResultNoWinner;

  /// 앱바 — 현상수배: 다음 수배범 위치 공개까지 남은 시간
  ///
  /// In ko, this message translates to:
  /// **'다음 수배범 위치 공개까지 {formatted}'**
  String gameLocationRevealCountdownWanted(String formatted);

  /// 현상수배: 보안관이 출발할 때까지 남은 시간
  ///
  /// In ko, this message translates to:
  /// **'보안관 시작까지 {formatted}'**
  String gamePoliceStartCountdownWanted(String formatted);

  /// 현상수배: 보안관 출동 채팅 안내
  ///
  /// In ko, this message translates to:
  /// **'보안관 출동!  수배범은 도망치세요!'**
  String get gameEventPoliceMoveWanted;

  /// 현상수배: 수배범 위치 공개 배너
  ///
  /// In ko, this message translates to:
  /// **'현재 수배범의 위치가 공개돼요!'**
  String get gameEventLocationRevealWanted;

  /// 현상수배: 도망 시간에 검거를 시도함
  ///
  /// In ko, this message translates to:
  /// **'도망 시간에는 검거할 수 없어요'**
  String get errorCannotArrestDuringWaitWanted;

  /// 현상수배: 보안관이 여는 QR 스캐너 제목
  ///
  /// In ko, this message translates to:
  /// **'수배범의 QR을 스캔하세요'**
  String get qrScannerWantedRobberTitleWanted;

  /// 현상수배: 이번 판에 이미 검거된 수배범
  ///
  /// In ko, this message translates to:
  /// **'이미 검거된 수배범이에요'**
  String get errorAlreadyArrestedWanted;

  /// 현상수배: 수배범이 여는 내 QR 화면 안내
  ///
  /// In ko, this message translates to:
  /// **'보안관에게 QR을 보여주세요'**
  String get gameQrDisplayMessageWanted;

  /// 현상수배: 출동 배너 제목(보안관)
  ///
  /// In ko, this message translates to:
  /// **'수배범을 찾아\n먼저 검거해요!'**
  String get startTitlePoliceWanted;

  /// startTitlePoliceWanted에서 색을 바꿔 강조할 부분 — 제목 안에 그대로 있어야 한다
  ///
  /// In ko, this message translates to:
  /// **'먼저 검거해요!'**
  String get startTitlePoliceAccentWanted;

  /// 현상수배: 출동 배너 제목(수배범)
  ///
  /// In ko, this message translates to:
  /// **'보안관을 피해\n끝까지 도망쳐요!'**
  String get startTitleRobberWanted;

  /// startTitleRobberWanted에서 색을 바꿔 강조할 부분 — 제목 안에 그대로 있어야 한다
  ///
  /// In ko, this message translates to:
  /// **'도망쳐요!'**
  String get startTitleRobberAccentWanted;

  /// 현상수배: 출발 전에는 무전을 못 쓴다
  ///
  /// In ko, this message translates to:
  /// **'보안관이 출동한 뒤에 쓸 수 있어요'**
  String get errorCodeRadioPoliceWaitingTimeWanted;

  /// 현상수배: 무전은 보안관 전용
  ///
  /// In ko, this message translates to:
  /// **'무전은 보안관만 쓸 수 있어요'**
  String get errorCodeOnlyPoliceCanUseRadioWanted;

  /// 현상수배: 말하는 사람의 닉네임을 모를 때 부르는 말
  ///
  /// In ko, this message translates to:
  /// **'보안관'**
  String get radioSpeakerFallbackWanted;

  /// 현상수배: 보안관의 발견 핑이 팀 채팅에 올라가는 말
  ///
  /// In ko, this message translates to:
  /// **'{cell}에서 수배범을 봤어요'**
  String pingChatFoundRobberWanted(String cell);

  /// 현상수배: 보안관의 의심 핑이 팀 채팅에 올라가는 말
  ///
  /// In ko, this message translates to:
  /// **'{cell}에 수배범이 있는 것 같아요'**
  String pingChatSuspectRobberWanted(String cell);

  /// 현상수배: 잠금 화면의 남은 수배범 수
  ///
  /// In ko, this message translates to:
  /// **'남은 수배범 {alive}/{total}'**
  String lockScreenRemainingRobbersWanted(int alive, int total);

  /// 현상수배: 잠금 화면의 수배범 수 라벨
  ///
  /// In ko, this message translates to:
  /// **'남은 수배범'**
  String get lockScreenRobbersLabelWanted;

  /// 현상수배: ONLY_POLICE_CAN_ARREST
  ///
  /// In ko, this message translates to:
  /// **'보안관만 검거할 수 있어요'**
  String get errorCodeOnlyPoliceCanArrestWanted;

  /// 현상수배: ONLY_ROBBER_CAN_BE_ARRESTED
  ///
  /// In ko, this message translates to:
  /// **'수배범만 검거될 수 있어요'**
  String get errorCodeOnlyRobberCanBeArrestedWanted;

  /// 현상수배: PARTICIPANT_GAME_MISMATCH
  ///
  /// In ko, this message translates to:
  /// **'보안관과 수배범이 서로 다른 게임에 참여하고 있어요'**
  String get errorCodeParticipantGameMismatchWanted;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'두 가지 역할'**
  String get wantedRulesRolesTitle;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'1명'**
  String get wantedRulesOne;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'나머지 모두'**
  String get wantedRulesEveryoneElse;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'먼저 도망가요\n끝까지 버티면\n현상금을 받아요'**
  String get wantedRulesFugitiveSummary;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'기다렸다 출발해요\nQR을 먼저 찍으면\n현상금을 받아요'**
  String get wantedRulesSheriffSummary;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'한 판은 이렇게 진행돼요'**
  String get wantedRulesFlowTitle;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'수배범이 먼저 도망가요'**
  String get wantedRulesStep1Title;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'보안관은 제자리에서 기다려 주세요'**
  String get wantedRulesStep1Body;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'보안관이 출발해요'**
  String get wantedRulesStep2Title;

  /// 현상수배 게임 규칙 화면 — *로 감싼 부분은 파란 강조
  ///
  /// In ko, this message translates to:
  /// **'정해진 간격마다\n*수배범 위치가 공개*돼요'**
  String get wantedRulesStep2Body;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'터치하고 QR을 찍어요'**
  String get wantedRulesStep3Title;

  /// 현상수배 게임 규칙 화면 — *로 감싼 부분은 파란 강조
  ///
  /// In ko, this message translates to:
  /// **'*가장 먼저 찍은 한 명*이 현상금을 받아요\n끝까지 버티면 수배범이 받아요\n시간이 끝나도 10초 동안은 찍을 수 있어요'**
  String get wantedRulesStep3Body;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'바로 다음 판이 시작돼요'**
  String get wantedRulesStep4Title;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'쉬는 시간 없이 이어져요'**
  String get wantedRulesStep4Body;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'현상금은 모든 판이 똑같고, 이월될 때만 더해져요'**
  String get wantedRulesScoreSubtitle;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'현상금'**
  String get wantedRulesBountyLabel;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'판마다 같아요'**
  String get wantedRulesBountyValue;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'모은 금액이 같으면'**
  String get wantedRulesTieLabel;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'공동 1등'**
  String get wantedRulesTieValue;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'구역'**
  String get wantedRulesZoneLabel;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'뒤 판으로 갈수록 좁아져요'**
  String get wantedRulesZoneValue;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'한 판을 하는 동안에는 구역이 줄지 않아요'**
  String get wantedRulesZoneNote;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'수배범은 이렇게 정해요'**
  String get wantedRulesPickTitle;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'다음 수배범은 판이 끝난 순간의 위치로 정해요'**
  String get wantedRulesPickSubtitle;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'첫 수배범'**
  String get wantedRulesFirstLabel;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'무작위'**
  String get wantedRulesFirstValue;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'다음 수배범'**
  String get wantedRulesNextLabel;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'가장 외딴 곳에 있던 사람'**
  String get wantedRulesNextValue;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'뽑지 않는 사람'**
  String get wantedRulesSkipLabel;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'이미 해 본 사람, 끊긴 사람'**
  String get wantedRulesSkipValue;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'뽑을 사람이 없으면 해 본 사람 중에서 다시 뽑아요'**
  String get wantedRulesPickNote;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'위치와 연락'**
  String get wantedRulesContactTitle;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'위치가 공개될 때는 수배범도 보안관 위치를 봐요'**
  String get wantedRulesContactSubtitle;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'상대편 위치'**
  String get wantedRulesOpponent;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'공개될 때만'**
  String get wantedRulesOnReveal;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'보안관끼리 위치'**
  String get wantedRulesSheriffLocations;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'항상'**
  String get wantedRulesAlways;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'채팅'**
  String get wantedRulesChat;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'안 돼요'**
  String get wantedRulesNotAllowed;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'꺼짐'**
  String get wantedRulesOff;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'켜짐'**
  String get wantedRulesOn;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'나가거나 연결이 끊기면'**
  String get wantedRulesLeaveTitle;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'게임에서 나가면'**
  String get wantedRulesLeaveGame;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'연결이 끊기면'**
  String get wantedRulesDisconnect;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'구역을 벗어나면'**
  String get wantedRulesOutOfZone;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'위치 공개를 놓치면'**
  String get wantedRulesMissReveal;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'마지막 판이라면'**
  String get wantedRulesLastRound;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'순위에서 빠지고, 현상금은\n다음 수배범에게 더해져요'**
  String get wantedRulesFugitiveLeaveBody;

  /// 현상수배 게임 규칙 화면 — *로 감싼 부분은 파란 강조
  ///
  /// In ko, this message translates to:
  /// **'한 판에 합쳐 30초까지는 괜찮아요\n넘거나 끊긴 채 판이 끝나면 *현상금이 이월*되고\n보안관으로 이어서 해요'**
  String get wantedRulesFugitiveDisconnectBody;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'다시 연결되자마자 공개돼요'**
  String get wantedRulesMissRevealBody;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'이월할 현상금은 가장 가까이 있던\n보안관이 받아요'**
  String get wantedRulesLastRoundBody;

  /// 현상수배 게임 규칙 화면 — *로 감싼 부분은 파란 강조
  ///
  /// In ko, this message translates to:
  /// **'*다시 들어올 수 없고* 순위에서 빠져요'**
  String get wantedRulesSheriffLeaveBody;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'벌은 없어요\n끊긴 동안에는 수배범으로 뽑히지 않아요'**
  String get wantedRulesSheriffDisconnectBody;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'모두'**
  String get wantedRulesEveryone;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'방장이 나가면'**
  String get wantedRulesHostLeaveTitle;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'다른 사람이 방장이 돼요'**
  String get wantedRulesHostLeaveBody;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'연결된 사람이 둘뿐이면'**
  String get wantedRulesTwoLeftTitle;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'그 판까지만 하고 게임이 끝나요'**
  String get wantedRulesTwoLeftBody;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'방장이 정할 수 있어요'**
  String get wantedRulesHostTitle;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'굵은 글씨는 처음 값이에요'**
  String get wantedRulesHostSubtitleDefault;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'굵은 글씨는 이 방의 값이에요'**
  String get wantedRulesHostSubtitleRoom;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'4~50명'**
  String get wantedRulesRangePeople;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'4판~참여 인원 수'**
  String get wantedRulesRangeRounds;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'2~10분, 30초씩'**
  String get wantedRulesRangeRoundTime;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'30초~수배 시간의 절반'**
  String get wantedRulesRangeHeadStart;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'30초~수배 시간의 3분의 1'**
  String get wantedRulesRangeReveal;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'구역 반지름'**
  String get wantedRulesRadiusLabel;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'100m~1km'**
  String get wantedRulesRangeRadius;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'원형 구역만'**
  String get wantedRulesRangeShrink;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'첫 판의 도망 시간은 적어도 1분이에요'**
  String get wantedRulesNoteFirstHeadStart;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'7명보다 적으면 판 수의 처음 값은 인원수예요'**
  String get wantedRulesNoteRounds;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'전체 플레이 시간은 60분을 넘길 수 없어요'**
  String get wantedRulesNoteTotal;

  /// 현상수배 게임 규칙 화면
  ///
  /// In ko, this message translates to:
  /// **'확인했어요'**
  String get wantedRulesConfirm;

  /// 현상수배 게임 규칙 화면 — *로 감싼 부분은 파란 강조
  ///
  /// In ko, this message translates to:
  /// **'{interval}마다 경고하고, 한 판에 합쳐 {time}이 되면 *검거*돼요\n현상금은 똑같이 이월돼요'**
  String wantedRulesFugitiveZoneBody(String interval, String time);

  /// 현상수배 세부 설정 화면·요약 카드 제목
  ///
  /// In ko, this message translates to:
  /// **'세부 설정'**
  String get wantedSettingsTitle;

  /// 추천값 그대로일 때의 칩
  ///
  /// In ko, this message translates to:
  /// **'추천'**
  String get wantedSettingRecommended;

  /// 추천값에서 바꿨을 때의 칩 — value는 이미 만든 문구
  ///
  /// In ko, this message translates to:
  /// **'추천 {value}'**
  String wantedSettingRecommendedValue(String value);

  /// 참여 인원 설명
  ///
  /// In ko, this message translates to:
  /// **'4명부터 50명까지'**
  String get wantedSettingParticipantsHint;

  /// 판 수 설명
  ///
  /// In ko, this message translates to:
  /// **'사람 수까지'**
  String get wantedSettingRoundsHint;

  /// 수배 시간 설명
  ///
  /// In ko, this message translates to:
  /// **'버티면 수배범 승리'**
  String get wantedSettingRoundTimeHint;

  /// 도망 시간 설명
  ///
  /// In ko, this message translates to:
  /// **'첫 판은 1분부터'**
  String get wantedSettingHeadStartHint;

  /// 위치 공개 설명
  ///
  /// In ko, this message translates to:
  /// **'서로 보이는 간격'**
  String get wantedSettingRevealHint;

  /// 세부 설정 화면 아래 안내
  ///
  /// In ko, this message translates to:
  /// **'숫자를 누르면 고를 수 있어요'**
  String get wantedSettingPickHint;

  /// 세부 설정 하단 예상 시간 앞말
  ///
  /// In ko, this message translates to:
  /// **'다 끝나면'**
  String get wantedSettingTotal;

  /// 예상 시간
  ///
  /// In ko, this message translates to:
  /// **'약 {minutes}분'**
  String wantedAboutMinutes(int minutes);

  /// 예상 시간 (게임 설정·대기방)
  ///
  /// In ko, this message translates to:
  /// **'약 {minutes}분 소요'**
  String wantedTakesAboutMinutes(int minutes);

  /// 게임 설정 예상 시간 상자 제목
  ///
  /// In ko, this message translates to:
  /// **'{rounds}판이 끝나면 순위가 나와요'**
  String wantedEstimateTitle(int rounds);

  /// 게임 설정 예상 시간 상자 설명
  ///
  /// In ko, this message translates to:
  /// **'빨리 잡으면 더 일찍 끝나요'**
  String get wantedEstimateHint;

  /// 현상금 카드 설명
  ///
  /// In ko, this message translates to:
  /// **'모든 판의 현상금이 같아요'**
  String get wantedBountyDesc;

  /// 현상금 카드 값
  ///
  /// In ko, this message translates to:
  /// **'판마다 같음'**
  String get wantedBountyValue;

  /// 위치 공개 간격 요약 값
  ///
  /// In ko, this message translates to:
  /// **'{time}마다'**
  String wantedRevealEvery(String time);

  /// 현상수배의 구역 축소 설명
  ///
  /// In ko, this message translates to:
  /// **'뒤 판으로 갈수록 구역이 좁아져요'**
  String get wantedShrinkDesc;

  /// 현상수배 대기방 안내 제목
  ///
  /// In ko, this message translates to:
  /// **'첫 수배범은 누구일까요?'**
  String get wantedLobbyTitle;

  /// 현상수배 대기방 안내 설명
  ///
  /// In ko, this message translates to:
  /// **'한 명은 수배범, 나머지는 보안관!'**
  String get wantedLobbySubtitle;

  /// 현상수배 대기방 승리 조건 카드 제목
  ///
  /// In ko, this message translates to:
  /// **'어떻게 이기나요?'**
  String get lobbyHowToWinTitle;

  /// 현상수배 대기방 승리 조건
  ///
  /// In ko, this message translates to:
  /// **'현상금을 가장 많이 모으면 이겨요'**
  String get wantedLobbyHowToWin;

  /// 현상수배 대기방 규칙 링크
  ///
  /// In ko, this message translates to:
  /// **'게임 규칙 보기'**
  String get lobbyRulesLink;

  /// 보안관이 출동 전에 움직였을 때 안내
  ///
  /// In ko, this message translates to:
  /// **'제자리에서 기다려 주세요'**
  String get wantedStayPut;

  /// No description provided for @errorCodeInvalidWantedTimeUnit.
  ///
  /// In ko, this message translates to:
  /// **'시간은 30초 단위로 정해 주세요'**
  String get errorCodeInvalidWantedTimeUnit;

  /// No description provided for @errorCodeInvalidWantedHeadStartTime.
  ///
  /// In ko, this message translates to:
  /// **'도망 시간은 수배 시간의 절반까지 정할 수 있어요'**
  String get errorCodeInvalidWantedHeadStartTime;

  /// No description provided for @errorCodeInvalidWantedRevealInterval.
  ///
  /// In ko, this message translates to:
  /// **'위치 공개 주기는 수배 시간의 3분의 1까지 정할 수 있어요'**
  String get errorCodeInvalidWantedRevealInterval;

  /// No description provided for @errorCodeWantedPlayTimeExceeded.
  ///
  /// In ko, this message translates to:
  /// **'전체 플레이 시간은 60분까지예요. 판 수나 시간을 줄여 주세요'**
  String get errorCodeWantedPlayTimeExceeded;

  /// No description provided for @errorCodeWantedMaxParticipantsTooSmall.
  ///
  /// In ko, this message translates to:
  /// **'현상수배는 최대 인원이 4명 이상이어야 해요'**
  String get errorCodeWantedMaxParticipantsTooSmall;

  /// No description provided for @errorCodeNotEnoughWantedParticipants.
  ///
  /// In ko, this message translates to:
  /// **'현상수배는 4명부터 시작할 수 있어요'**
  String get errorCodeNotEnoughWantedParticipants;

  /// 현상수배 결과 — 마지막 판의 이월 현상금을 받은 보안관
  ///
  /// In ko, this message translates to:
  /// **'가장 가까이 있던 {name}님이 받았어요'**
  String wantedResultCarriedTo(String name);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'ja', 'ko'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
