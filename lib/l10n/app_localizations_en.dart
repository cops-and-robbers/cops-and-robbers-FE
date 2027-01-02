// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get nativeAdLabel => 'Ad';

  @override
  String get appTitle => 'Cops and Robbers';

  @override
  String get dialogUpdateOptionalTitle => 'New version notice';

  @override
  String get dialogUpdateOptionalMessage =>
      'An improved new version is available\nWould you like to update?';

  @override
  String get dialogUpdateOptionalConfirm => 'Update';

  @override
  String get dialogUpdateOptionalCancel => 'Later';

  @override
  String get dialogUpdateMandatoryTitle => 'Update notice';

  @override
  String get dialogUpdateMandatoryMessage =>
      'A new version has been released\nWould you like to update?';

  @override
  String get dialogUpdateMandatoryConfirm => 'Update';

  @override
  String get dialogUpdateMandatoryCancel => 'Later';

  @override
  String get errorNetworkTimeout => 'Server connection timed out';

  @override
  String get errorNetworkOffline => 'Please check your network connection';

  @override
  String get errorServerInternal => 'An error occurred on the server';

  @override
  String get errorBadRequest => 'Invalid request';

  @override
  String get errorUnauthorized => 'Authentication failed';

  @override
  String get errorForbidden => 'Access denied';

  @override
  String get errorNotFound => 'The requested information could not be found';

  @override
  String get errorConflict =>
      'We couldn\'t process your request. Please try again in a moment';

  @override
  String get buttonConfirm => 'Confirm';

  @override
  String get buttonCancel => 'Close';

  @override
  String get dialogReconnectMessage =>
      'Connection lost. Reconnection is required';

  @override
  String get dialogReconnectButtonConnecting => 'Connecting...';

  @override
  String get dialogReconnectButtonRetry => 'Reconnect';

  @override
  String get pageForceUpdateTitle => 'Update required';

  @override
  String get pageForceUpdateMessage =>
      'A new version has been released\nPlease update before using the app!';

  @override
  String get pageForceUpdateButton => 'Update';

  @override
  String get pageMaintenanceTitle => 'Under maintenance';

  @override
  String get pageMaintenanceMessage =>
      'We are performing maintenance to provide better service\nPlease reconnect in a moment!';

  @override
  String get pageMaintenanceWritingTitle => 'Maintenance has started';

  @override
  String get pageMaintenanceWritingMessage =>
      'Please try again after maintenance ends.';

  @override
  String get pageServerErrorTitle => 'Something went wrong on the server';

  @override
  String get pageServerErrorMessage =>
      'We couldn\'t reach the server\nPlease try again in a moment!';

  @override
  String get buttonGoogleSignIn => 'Continue with Google';

  @override
  String get buttonAppleSignIn => 'Continue with Apple';

  @override
  String get zoneRadiusLabel => 'Radius';

  @override
  String zoneRadiusValue(String value) {
    return 'Radius $value';
  }

  @override
  String zoneAreaValue(String value) {
    return 'Area $value';
  }

  @override
  String get areaTypeSetByDistance => 'Set by distance';

  @override
  String get areaTypeSetByPin => 'Set by pins';

  @override
  String get setupPlaygroundPinDescription =>
      'Select the whole area where the game will take place';

  @override
  String get setupPrisonPinDescription =>
      'Select the jail area to hold the thieves';

  @override
  String get zoneAreaLabel => 'Area';

  @override
  String get zoneClearAllPins => 'Clear all';

  @override
  String get zoneDrawHint => 'Press and hold the map, then draw';

  @override
  String get zoneDrawCrossedMessage => 'Draw again without crossing the line';

  @override
  String get zoneVertexCrossedMessage =>
      'Move it to a spot where the lines don\'t cross';

  @override
  String get errorAuthLoginCancelled => 'Sign in was cancelled';

  @override
  String get settingsLanguageLabel => 'Language';

  @override
  String get settingsLanguagePageTitle => 'Select language';

  @override
  String get settingsLanguageOptionSystem => 'System';

  @override
  String get settingsLanguageOptionKorean => '한국어';

  @override
  String get settingsLanguageOptionEnglish => 'English';

  @override
  String get settingsLanguageOptionJapanese => '日本語';

  @override
  String get settingsLanguageOptionSpanish => 'Español';

  @override
  String get asset_loading_sub_joinRoom =>
      'If you close the app now, joining will be canceled. Please wait a moment';

  @override
  String get asset_loading_sub_createRoom =>
      'We\'re setting up the hideout. Please wait a moment';

  @override
  String get asset_loading_sub_changeTeam =>
      'We\'re issuing your new ID. Please wait a moment';

  @override
  String get asset_loading_sub_startGame =>
      'The operation is about to begin. Please don\'t close the app';

  @override
  String get asset_loading_sub_updateArea =>
      'We\'re saving the operation zone. Please wait a moment';

  @override
  String get asset_loading_sub_saveSettings =>
      'We\'re saving your settings. Please wait a moment';

  @override
  String get asset_loading_sub_loadProfile =>
      'We\'re loading your agent profile. Please wait a moment';

  @override
  String get asset_loading_sub_logout =>
      'We\'re pulling you out safely. Please wait a moment';

  @override
  String get asset_loading_sub_deleteAccount =>
      'We\'re erasing your records. Please don\'t close the app';

  @override
  String get asset_loading_sub_bugReport =>
      'We\'re filing your report. Please wait a moment';

  @override
  String get asset_loading_joinRoom => 'Preparing to infiltrate';

  @override
  String get asset_loading_joinRoomJoinOperation => 'Joining the operation';

  @override
  String get asset_loading_joinRoomEnterSecretPassage =>
      'Entering through the secret passage';

  @override
  String get asset_loading_joinRoomCheckDisguise => 'Checking the disguise';

  @override
  String get asset_loading_joinRoomCheckDeployment =>
      'Checking the operation deployment personnel';

  @override
  String get asset_loading_createRoom =>
      'Setting up the operation headquarters';

  @override
  String get asset_loading_createRoomPrepareHideout =>
      'Preparing the secret hideout';

  @override
  String get asset_loading_createRoomSecureArea => 'Securing the game area';

  @override
  String get asset_loading_createRoomUnfoldMap => 'Unfolding the secret map';

  @override
  String get asset_loading_createRoomTuneRadio =>
      'Tuning the walkie-talkie frequency';

  @override
  String get asset_loading_changeTeam => 'Disguising';

  @override
  String get asset_loading_changeTeamChangeCoverIdentity =>
      'Changing the cover identity';

  @override
  String get asset_loading_changeTeamLaunderIdentity =>
      'Laundering the identity';

  @override
  String get asset_loading_changeTeamSwitchToDoubleSpy =>
      'Switching to double spy';

  @override
  String get asset_loading_changeTeamIssueNewId => 'Issuing a new ID';

  @override
  String get asset_loading_startGame => 'Preparing to start the operation';

  @override
  String get asset_loading_startGamePrepareMoveOut => 'Preparing to move out';

  @override
  String get asset_loading_startGameCountdownStart => 'Starting countdown';

  @override
  String get asset_loading_startGameTurnOnRadio =>
      'Turning on the walkie-talkie';

  @override
  String get asset_loading_startGameDeployAgents => 'Deploying field agents';

  @override
  String get asset_loading_updateArea => 'Setting up the game area';

  @override
  String get asset_loading_updateAreaDesignateZone =>
      'Designating the jurisdiction zone';

  @override
  String get asset_loading_updateAreaPlotOnMap => 'Plotting points on the map';

  @override
  String get asset_loading_updateAreaAnalyzeSatellite =>
      'Analyzing satellite imagery';

  @override
  String get asset_loading_updateAreaCalculateRange =>
      'Calculating the operation radius';

  @override
  String get asset_loading_saveSettings => 'Editing operation guidelines';

  @override
  String get asset_loading_saveSettingsUpdateRules => 'Updating the rules';

  @override
  String get asset_loading_saveSettingsApplyNewRules => 'Applying new rules';

  @override
  String get asset_loading_saveSettingsChangePasscode =>
      'Changing the passcode';

  @override
  String get asset_loading_saveSettingsApplyOperationCode =>
      'Applying the new operation code';

  @override
  String get asset_loading_loadProfile => 'Verifying identity';

  @override
  String get asset_loading_loadProfileCheckWantedPoster =>
      'Checking the wanted poster';

  @override
  String get asset_loading_loadProfileInspectId => 'Inspecting the ID';

  @override
  String get asset_loading_loadProfileMatchFingerprints =>
      'Matching fingerprints';

  @override
  String get asset_loading_loadProfileAnalyzeSuspect =>
      'Analyzing the suspect profile';

  @override
  String get asset_loading_logout => 'Withdrawing';

  @override
  String get asset_loading_logoutGoIntoHiding => 'Going into hiding';

  @override
  String get asset_loading_logoutEraseTraces => 'Erasing traces';

  @override
  String get asset_loading_logoutDestroyEvidence => 'Destroying evidence';

  @override
  String get asset_loading_logoutEscapeViaPassage =>
      'Escaping through the secret passage';

  @override
  String get asset_loading_deleteAccount => 'Processing account deletion';

  @override
  String get asset_loading_deleteAccountObliterateRecords =>
      'Obliterating records';

  @override
  String get asset_loading_deleteAccountDeleteIdentity => 'Deleting identity';

  @override
  String get asset_loading_reconnect => 'Returning to the field';

  @override
  String get asset_loading_reconnectRejoinOperation =>
      'Rejoining the operation';

  @override
  String get asset_loading_reconnectPrepareReturn =>
      'Preparing to return to the field';

  @override
  String get asset_loading_reconnectRestoreRadio =>
      'Restoring the radio channel';

  @override
  String get asset_loading_reconnectRescanFrequency =>
      'Rescanning the secret frequency';

  @override
  String get asset_loading_bugReport => 'Writing the report';

  @override
  String get asset_loading_bugReportSubmitReport =>
      'Submitting the report to headquarters';

  @override
  String get asset_loading_bugReportAttachPhotos => 'Attaching field photos';

  @override
  String get asset_loading_bugReportAssignCaseNumber =>
      'Assigning a case number';

  @override
  String get asset_loading_bugReportHandToInvestigation =>
      'Handing over to the investigation team';

  @override
  String get asset_loading_easterEggCharacterRumor =>
      'Rumor has it the home character changes if you keep tapping it...';

  @override
  String get asset_loading_easterEggCharacterTap =>
      'They say a new look appears if you tap the character a bunch of times...?';

  @override
  String get asset_loading_easterEggCharacterSecret =>
      'Word is there\'s a hidden secret in the home character...';

  @override
  String get asset_loading_easterEggSettingsTap =>
      'I heard a secret opens if you keep pressing somewhere in settings';

  @override
  String get asset_loading_easterEggVersionTap =>
      'Something might appear if you keep tapping the app version...?';

  @override
  String get asset_loading_easterEggVersionSecret =>
      'Rumor has it that someone hid a secret in the version number';

  @override
  String get asset_locationpermission_serviceDisabledTitle =>
      'Location services are turned off';

  @override
  String get asset_locationpermission_serviceDisabledHome =>
      'Location information is used to share the Robber\'s location with the Cops team during the game and to detect if anyone leaves the area\nPlease turn on location services in your device settings';

  @override
  String get asset_locationpermission_serviceDisabledGame =>
      'Please turn on location services to return to the game\nAllow permission in settings and restart the app';

  @override
  String get asset_locationpermission_serviceDisabledWaitingRoom =>
      'Please turn on location services to join the game\nAllow permission in settings and restart the app';

  @override
  String get asset_locationpermission_permissionDeniedTitle =>
      'Location permission is required';

  @override
  String get asset_locationpermission_permissionDeniedHome =>
      'Location information is used to share the Robber\'s location with the Cops team during the game and to detect if anyone leaves the area\nLocation is shared only with game participants and will stop immediately when the game ends';

  @override
  String get asset_locationpermission_permissionDeniedGame =>
      'Please allow location permission to return to the game\nAllow permission in settings and restart the app';

  @override
  String get asset_locationpermission_permissionDeniedWaitingRoom =>
      'Please allow location permission to join the game\nAllow permission in settings and restart the app';

  @override
  String get errorGameRoomCreateUnexpected =>
      'An unexpected error occurred while creating the waiting room';

  @override
  String get errorGameModeUpdateUnexpected =>
      'An unexpected error occurred while changing the game mode';

  @override
  String get errorActiveGameFetchUnexpected =>
      'An unexpected error occurred while looking up the game in progress';

  @override
  String gameSettingMaxPlayers(String count) {
    return '$count players';
  }

  @override
  String gameSettingRoundMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String gameSettingLocationShareMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String gameSettingPoliceStartDelay(int minutes) {
    return '$minutes min after Robbers start';
  }

  @override
  String gameSettingPoliceStartDelayTag(int minutes) {
    return '$minutes min after Hiders start';
  }

  @override
  String get pageGameSettingsEditTitle => 'Edit settings';

  @override
  String get pageModeChangeTitle => 'Change mode';

  @override
  String get buttonSaving => 'Saving...';

  @override
  String get buttonSave => 'Save';

  @override
  String get pageGameSettingsTitle => 'Game settings';

  @override
  String get errorZoneInfoLoadFailed => 'Unable to load game area information';

  @override
  String get errorSettingsLoadFailed => 'Unable to load settings information';

  @override
  String get zonePlayground => 'Playground';

  @override
  String get zoneJail => 'Jail';

  @override
  String get mypageProfileIconLabel => 'Profile icon';

  @override
  String get bottomNavHome => 'Home';

  @override
  String get bottomNavCommunity => 'Community';

  @override
  String get pageCommunityDetailTitle => 'Post';

  @override
  String get communityDetailJoinChat => 'Join the chat';

  @override
  String get communityDetailShare => 'Share';

  @override
  String get communityChatRoomsEmpty => 'No chat rooms yet';

  @override
  String get communityChatRoomsLoginRequired => 'Log in to see your meetups';

  @override
  String communityChatSystemJoined(String nickname) {
    return '$nickname joined';
  }

  @override
  String communityChatSystemLeft(String nickname) {
    return '$nickname left';
  }

  @override
  String get communityChatPreviewJoined => 'A new member joined';

  @override
  String get communityChatPreviewLeft => 'A member left';

  @override
  String communityChatSystemKicked(String nickname) {
    return '$nickname was removed';
  }

  @override
  String get communityChatPreviewKicked => 'A member was removed';

  @override
  String communityChatSystemPinRegistered(String nickname) {
    return '$nickname posted a notice';
  }

  @override
  String communityChatSystemPinUpdated(String nickname) {
    return '$nickname edited the notice';
  }

  @override
  String communityChatSystemPinDeleted(String nickname) {
    return '$nickname deleted the notice';
  }

  @override
  String get communityChatPreviewPinRegistered => 'A notice was posted';

  @override
  String get communityChatPreviewPinUpdated => 'The notice was edited';

  @override
  String get communityChatPreviewPinDeleted => 'The notice was deleted';

  @override
  String get communityChatNoticeTitle => 'Notice';

  @override
  String get communityChatNoticeWriteTitle => 'Write a notice';

  @override
  String get communityChatNoticeLabelContent => 'Content';

  @override
  String get communityChatNoticeHint =>
      'Share the exact place, time, what to bring, and whether there\'s an after-party';

  @override
  String get communityChatNoticeEmpty => 'No notice yet';

  @override
  String get communityChatNoticeEmptyHost =>
      'Post a notice to keep everyone posted';

  @override
  String get communityChatNoticeDeleteConfirmTitle => 'Delete this notice?';

  @override
  String get communityChatPreviewInvite => 'Game invite';

  @override
  String get communityChatPreviewUnsupported => 'New message';

  @override
  String get communityChatInviteOpened => 'A game is open!';

  @override
  String communityChatInviteTitle(String nickname, String roomTitle) {
    return '$nickname invited you to [$roomTitle]';
  }

  @override
  String communityChatInviteCode(String inviteCode) {
    return 'Invite code $inviteCode';
  }

  @override
  String get communityChatInviteJoin => 'Join game';

  @override
  String get communityChatInputHint => 'Send a message';

  @override
  String get communityChatEnterRoom => 'Enter chat';

  @override
  String communityChatMeetingMembers(String current, int max) {
    return '$current/$max members';
  }

  @override
  String get communityChatViewLocation => 'View location';

  @override
  String get communityChatStartGame => 'Start game';

  @override
  String get communityChatInviteSendFailed =>
      'Couldn\'t send the invite to the chat';

  @override
  String get communityChatInviteDialogTitle => 'Game invitation';

  @override
  String communityChatInviteDialogBody(String nickname) {
    return '$nickname invited you\nto a game';
  }

  @override
  String get communityChatInviteDialogCodeLabel => 'Room code';

  @override
  String get communityChatInviteDialogDecline => 'Decline';

  @override
  String get communityChatInviteDialogEnter => 'Enter';

  @override
  String communityChatMemberCount(int count) {
    return '$count participants';
  }

  @override
  String get communityChatAuthorBadge => 'Host';

  @override
  String get communityChatViewPost => 'View post';

  @override
  String get communityChatLeave => 'Leave chat';

  @override
  String get communityChatLeaveConfirmTitle => 'Leave this chat?';

  @override
  String get communityChatLeaveConfirmMessage =>
      'You won\'t be able to see this conversation again';

  @override
  String get communityChatKickConfirmMessage =>
      'They leave the room right away\nNothing stops them from joining again';

  @override
  String get communityChatConnectionLost => 'Connection lost';

  @override
  String get communityChatReconnect => 'Reconnect';

  @override
  String get communityChatReconnecting => 'Connecting...';

  @override
  String get communityChatSendFailed => 'Failed · Tap to retry';

  @override
  String get communityChatEvicted => 'You\'re no longer a member of this chat';

  @override
  String get timePeriodAm => 'AM';

  @override
  String get timePeriodPm => 'PM';

  @override
  String communityChatTime(String period, String hour, String minute) {
    return '$hour:$minute $period';
  }

  @override
  String communityChatDateShort(String month, String day) {
    return '$month/$day';
  }

  @override
  String get buttonLogin => 'Log in';

  @override
  String get errorCodeInvalidMessageType => 'This message can\'t be sent';

  @override
  String get errorCodeEmptyMessage => 'Please enter a message';

  @override
  String get errorCodeMessageTooLong => 'Messages can be up to 500 characters';

  @override
  String get errorCodeInvalidGameInvite => 'The invite information is invalid';

  @override
  String get errorCodeInvalidMessageKey =>
      'Couldn\'t send the message. Please try again';

  @override
  String communityDetailCommentCount(int count) {
    return 'Comments $count';
  }

  @override
  String get communityCommentHint => 'Leave a comment';

  @override
  String get communityCommentReplyHint => 'Leave a reply';

  @override
  String get communityCommentDeleted => 'This comment was deleted';

  @override
  String get communityCommentEmpty => 'Be the first to comment';

  @override
  String get communityCommentJustNow => 'Just now';

  @override
  String communityCommentMinutesAgo(int minutes) {
    return '${minutes}m ago';
  }

  @override
  String communityCommentHoursAgo(int hours) {
    return '${hours}h ago';
  }

  @override
  String get communityDeleteConfirmTitle => 'Delete this post?';

  @override
  String get communityDeleteConfirmMessage => 'This can\'t be undone';

  @override
  String get communityLoginRequiredMessage => 'You need to log in for this';

  @override
  String get communityMenuEdit => 'Edit';

  @override
  String get communityMenuDelete => 'Delete';

  @override
  String get communityMenuMarkCompleted => 'Close recruiting';

  @override
  String get communityMenuMarkRecruiting => 'Reopen recruiting';

  @override
  String get communityMenuLoginRequired => 'Log in to continue';

  @override
  String get communityMenuNotificationOn => 'Turn on notifications';

  @override
  String get communityMenuNotificationOff => 'Turn off notifications';

  @override
  String get communityMenuReplyNotificationOn => 'Turn on reply notifications';

  @override
  String get communityMenuReplyNotificationOff =>
      'Turn off reply notifications';

  @override
  String get communityStatusRecruiting => 'Open';

  @override
  String get communityStatusCompleted => 'Closed';

  @override
  String get communityStatusEnded => 'Ended';

  @override
  String communityHeadcount(int current, int max) {
    return '$current/$max';
  }

  @override
  String communityHeadcountMaxOnly(int max) {
    return 'Max $max';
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
  String get pageCommunityTitle => 'Community';

  @override
  String get pageCommunityEmpty => 'No posts yet';

  @override
  String get pageCommunityScrapTitle => 'Scraps';

  @override
  String get communityScrapEmpty => 'No saved posts yet';

  @override
  String get pageCommunityNotificationTitle => 'Notifications';

  @override
  String get communityNotificationEmpty => 'No notifications yet';

  @override
  String communityNotificationNewComment(String content) {
    return 'New comment: $content';
  }

  @override
  String communityNotificationNewReply(String content) {
    return 'New reply: $content';
  }

  @override
  String get communityScopeAll => 'All';

  @override
  String get communityScopeNearby => 'Nearby';

  @override
  String get communityScopeMine => 'My meetups';

  @override
  String get communitySortLatest => 'Latest';

  @override
  String get communitySortPopular => 'Popular';

  @override
  String get communitySortDistance => 'Nearest';

  @override
  String get communitySortDeadline => 'Closing soon';

  @override
  String get communitySortNeedsLocation =>
      'Location access is needed to sort by distance';

  @override
  String get communitySortLocationDenied =>
      'Turn on location access in Settings';

  @override
  String get communitySearchHint => 'Search by title or place';

  @override
  String get communitySearchRecent => 'Recent searches';

  @override
  String get communitySearchClearAll => 'Clear all';

  @override
  String get communitySearchEmpty => 'No results found';

  @override
  String get communitySearchTooShort => 'Enter at least 2 characters';

  @override
  String get communityCreatePost => 'New post';

  @override
  String get communityEditPost => 'Edit post';

  @override
  String get communityBackToList => 'Back to list';

  @override
  String get communityCreateLabelTitle => 'Title';

  @override
  String get communityCreateHintTitle => 'After-work match! Beginners welcome';

  @override
  String get communityCreateLabelContent => 'Details';

  @override
  String get communityCreateHintContent =>
      'Add rules, what to bring, after-party plans';

  @override
  String get communityCreateLabelDate => 'Date';

  @override
  String get communityCreateHintDate => 'Pick a date for the meetup';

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
  String get communityDateSheetTitle => 'Meetup date & time';

  @override
  String get communityDateSheetRowTime => 'Time';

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
  String get communityCreateLabelLocation => 'Location';

  @override
  String get communityCreateHintLocation =>
      'Enter the exact spot, e.g. main gate';

  @override
  String get communityCreateHintAddress =>
      'Filled in when you pick a spot on the map';

  @override
  String get communityCreateHintPickLocation => 'Pick a spot on the map';

  @override
  String get communityLocationCopied => 'Location copied';

  @override
  String get communityLocationPickerTitle => 'Pick a location';

  @override
  String get communityLocationPickerConfirm => 'Use this location';

  @override
  String get communityLocationPickerLoading => 'Checking the address';

  @override
  String get communityLocationPickerHint =>
      'Tap the map to set your meeting spot';

  @override
  String get communityLocationPickerNotFound =>
      'No address here. Please pick another spot';

  @override
  String get communityCreateLoading => 'Posting your recruitment';

  @override
  String get communityCreateLoadingSub =>
      'We\'re publishing your post. Please wait a moment';

  @override
  String get communityEditLoading => 'Updating your recruitment';

  @override
  String get communityEditLoadingSub =>
      'We\'re saving your changes. Please wait a moment';

  @override
  String get communityCreateLabelHeadcount => 'Headcount';

  @override
  String communityHeadcountValue(int count) {
    return '$count';
  }

  @override
  String communityHeadcountQuickAdd(int count) {
    return '+ $count';
  }

  @override
  String get communityHeadcountDecrease => 'Decrease headcount';

  @override
  String get communityHeadcountIncrease => 'Increase headcount';

  @override
  String get weekdayMon => 'Mon';

  @override
  String get weekdayTue => 'Tue';

  @override
  String get weekdayWed => 'Wed';

  @override
  String get weekdayThu => 'Thu';

  @override
  String get weekdayFri => 'Fri';

  @override
  String get weekdaySat => 'Sat';

  @override
  String get weekdaySun => 'Sun';

  @override
  String get bottomNavMyPage => 'My Page';

  @override
  String get comingSoonMessage => 'Coming soon';

  @override
  String get homeBannerSemanticsLabel => 'Event banner';

  @override
  String get dialogSafetyWarningTitle =>
      'Please watch your surroundings while using the app';

  @override
  String get dialogSafetyWarningMessage =>
      'Looking only at the screen can be dangerous\nWatch the road and your surroundings';

  @override
  String get buttonAcknowledgedSurroundings => 'I understand!';

  @override
  String get homePageDontShowToday => 'Do not show again today';

  @override
  String get homeEventDontShowAgain => 'Do not show again';

  @override
  String get homeEventSemanticsLabel => 'Event notice';

  @override
  String get errorAlreadyInGame => 'You are already participating in a game';

  @override
  String get errorUnknownGameState => 'Unknown game status';

  @override
  String get buttonGoToSettings => 'Go to settings';

  @override
  String get errorJoinRetry => 'Failed to join. Please try again';

  @override
  String get dialogJoinRoomTitle => 'Join waiting room';

  @override
  String get fieldInviteCodeHint => 'Enter invite code';

  @override
  String get dialogScanInviteQrTitle => 'Scan the invite code QR';

  @override
  String get buttonJoin => 'Join';

  @override
  String get homePageWelcomeMessage => 'Who stole\nMy cheese!!!!🧀';

  @override
  String get buttonCreateRoom => 'Create room';

  @override
  String get buttonJoinRoom => 'Join game';

  @override
  String get errorCreateRoomFailed =>
      'Failed to create game room. Please try again';

  @override
  String get sessionCreationStepBasicTitle => 'Set up basic information';

  @override
  String get sessionCreationStepReviewTitle => 'Verify final settings';

  @override
  String get sessionCreationStepParticipantsHint =>
      'A minimum of 2 players is required to play the game';

  @override
  String get sessionCreationStepBasicHint =>
      'This information is essential for running the game';

  @override
  String get sessionCreationStepReviewHint =>
      'Recommended settings applied. Change anything you like';

  @override
  String get sessionCreateConfirmTitle => 'Create this room?';

  @override
  String get sessionCreateConfirmMessage =>
      'Did you check the mode and details?\nThe room will use the current settings';

  @override
  String get sessionCreateConfirmCreate => 'Create';

  @override
  String get modeSelectTitle => 'Which mode do you want to play?';

  @override
  String get modeSelectHint => 'Each mode has different rules';

  @override
  String get modeCardCopsAndRobbersDescription =>
      'Caught players are locked in jail';

  @override
  String get modeCardHideAndSeekDescription =>
      'No jail, getting caught ends it right away';

  @override
  String get confirmRowMode => 'Mode';

  @override
  String get buttonNext => 'Next';

  @override
  String get errorZoneNotConfigured =>
      'Please set up game area information first';

  @override
  String get setupPlaygroundDescription =>
      'Set up the size of the total game area where the game will take place';

  @override
  String get buttonDone => 'Done';

  @override
  String get setupPrisonDescription =>
      'Set up the location and size of the jail to hold the Robbers';

  @override
  String get errorPlaygroundFirst => 'Please set up the playground first';

  @override
  String get errorJailOutsidePlayground =>
      'The jail is out of the playground range';

  @override
  String get dummyNicknameBear => 'Cozy bear...';

  @override
  String get errorCannotJoinRoom => 'Unable to join the room';

  @override
  String get errorNotInGame =>
      'This user is not a participant in the corresponding game';

  @override
  String dialogKickConfirmTitle(String nickname) {
    return 'Remove $nickname?';
  }

  @override
  String get dialogKickConfirmMessage =>
      'Removed users will be kicked out of the room immediately\nThey must enter the invite code to rejoin the room';

  @override
  String get buttonKick => 'Remove';

  @override
  String get errorKickFailed =>
      'An error occurred while processing the removal';

  @override
  String get dialogKickedFromRoomTitle => 'You have been removed from the room';

  @override
  String get dialogKickedFromRoomMessage =>
      'You must enter the invite code to rejoin';

  @override
  String messageMemberKicked(String kickedNickname) {
    return '$kickedNickname has been removed';
  }

  @override
  String get dialogLeaveRoomTitle => 'Would you like to leave the room?';

  @override
  String get dialogLeaveRoomMessage =>
      'You will need to enter the invite code again to rejoin';

  @override
  String get buttonLeave => 'Leave';

  @override
  String get dialogInviteCodeCreatedTitle => 'Created an invite code';

  @override
  String get dialogInviteCodeShareMessage =>
      'Share the code with your friends and join the game!';

  @override
  String get messageCodeCopied => 'The code has been copied';

  @override
  String get buttonShare => 'Share';

  @override
  String get buttonStartGame => 'Game start';

  @override
  String get addSlotChangeRole => 'Switch team';

  @override
  String get dialogStartGameTitle => 'Start the game?';

  @override
  String dialogStartGamePoliceCount(int count) {
    return 'Cops: $count';
  }

  @override
  String dialogStartGamePoliceCountTag(int count) {
    return 'Seekers: $count';
  }

  @override
  String dialogStartGameRobberCount(int count) {
    return 'Robbers: $count';
  }

  @override
  String dialogStartGameRobberCountTag(int count) {
    return 'Hiders: $count';
  }

  @override
  String get pageZonePreviewTitle => 'Game area';

  @override
  String get zonePreviewSubtitle =>
      'This is the currently configured game area';

  @override
  String get titleGameRules => 'Game rules';

  @override
  String get gameRulesCopGoalPrefix =>
      'The Cops win by catching all Robbers and';

  @override
  String get gameRulesCopGoalPrefixTag =>
      'The Seekers win by finding all Hiders and';

  @override
  String get gameRulesCopGoalSuffix => 'arresting them,';

  @override
  String get gameRulesCopGoalSuffixTag => 'catching them,';

  @override
  String get gameRulesRobberGoalPrefix => '\nand the Robbers win by';

  @override
  String get gameRulesRobberGoalPrefixTag => '\nand the Hiders win by';

  @override
  String get gameRulesRobberGoalCondition =>
      'holding out until the time limit ends';

  @override
  String get gameRulesWinSuffix => '';

  @override
  String get gameRulesLocationShareLine1 => 'The Robbers\' locations are';

  @override
  String get gameRulesLocationShareLine1Tag => 'The Hiders\' locations are';

  @override
  String gameRulesLocationShareLine2(int minutes) {
    return 'shared with the Cops team every $minutes min';
  }

  @override
  String gameRulesLocationShareLine2Tag(int minutes) {
    return 'shared with the Seekers every $minutes min';
  }

  @override
  String get gameRulesLocationShareLine3 => '';

  @override
  String get gameRulesLocationShareLine3Tag => '';

  @override
  String get gameRulesZoneRuleLine1 =>
      'You must not leave the designated game area';

  @override
  String get gameRulesZoneRuleLine2 => '\n→ Screen locks if you leave the zone';

  @override
  String get gameRulesPingPrefix => '';

  @override
  String get gameRulesPingHighlight => 'Long-press the map';

  @override
  String get gameRulesPingSuffix => ' to drop a ping for your team';

  @override
  String get startRoleLabel => 'Your role';

  @override
  String get startTitlePolice => 'Find the Robbers,\narrest them all!';

  @override
  String get startTitlePoliceTag => 'Find the Hiders,\ncatch them all!';

  @override
  String get startTitleRobber => 'Dodge the Cops,\nrun until the end!';

  @override
  String get startTitleRobberAccentTag => 'hide until the end!';

  @override
  String get startTitleRobberTag => 'Dodge the Seekers,\nhide until the end!';

  @override
  String get startTitlePoliceAccent => 'arrest them all!';

  @override
  String get startTitlePoliceAccentTag => 'catch them all!';

  @override
  String get startTitleRobberAccent => 'run until the end!';

  @override
  String startRoleSentence(String role) {
    return 'You\'re a $role this round';
  }

  @override
  String get startWaitCountdownLabel => 'Cops move out in';

  @override
  String get startWaitCountdownLabelTag => 'Seekers move out in';

  @override
  String get startGameTimeLeftLabel => 'Game time left';

  @override
  String get startWaitPoliceTitle => 'The Robbers are getting away!';

  @override
  String get startWaitPoliceTitleTag => 'The Hiders are hiding!';

  @override
  String get startWaitRobberTitle => 'Get away from the Cops!';

  @override
  String get startWaitRobberTitleTag => 'Get away from the Seekers!';

  @override
  String get startMissionPoliceLabel => 'Cop team mission';

  @override
  String get startMissionPoliceLabelTag => 'Seeker team mission';

  @override
  String get startMissionRobberLabel => 'Robber team mission';

  @override
  String get startMissionRobberLabelTag => 'Hider team mission';

  @override
  String get startMissionPolice =>
      'Find the Robbers and arrest them all with QR';

  @override
  String get startMissionPoliceTag =>
      'Find the Hiders and catch them all with QR';

  @override
  String get startMissionRobber =>
      'Stay free and keep running until the game ends';

  @override
  String get startExplainerTapHint => 'Tap anywhere to go to the map';

  @override
  String get startGuideLabel => 'Game guide';

  @override
  String startRulesCounter(int current, int total) {
    return 'Game guide $current/$total';
  }

  @override
  String get startRuleQrArrest => 'Scan a Robber\'s QR to arrest them';

  @override
  String get startRuleQrArrestTag => 'Scan a Hider\'s QR to catch them';

  @override
  String get startRulePing => 'Long-press the map to drop a ping for your team';

  @override
  String startRuleRobberReveal(int minutes) {
    return 'Robber locations are revealed to the Cops every $minutes min';
  }

  @override
  String startRuleRobberRevealTag(int minutes) {
    return 'Hider locations are revealed to the Seekers every $minutes min';
  }

  @override
  String get startRuleZoneLock => 'Your screen locks if you leave the zone';

  @override
  String get startRuleQrCaught => 'You\'re caught when the Cops scan your QR';

  @override
  String get startRuleQrCaughtTag =>
      'You\'re caught when the Seekers scan your QR';

  @override
  String startRuleMyReveal(int minutes) {
    return 'Your location is revealed to the Cops every $minutes min';
  }

  @override
  String startRuleMyRevealTag(int minutes) {
    return 'Your location is revealed to the Seekers every $minutes min';
  }

  @override
  String get startRuleJailbreak =>
      'If caught, you go to Jail. Step outside for 3 seconds to escape';

  @override
  String get startRuleWin =>
      'Cops win by arresting every Robber, Robbers win by lasting until time runs out';

  @override
  String get startRuleWinTag =>
      'Seekers win by catching every Hider, Hiders win by lasting until time runs out';

  @override
  String startRuleTeamReveal(int minutes) {
    return 'Robber locations are shared with the Cops every $minutes min';
  }

  @override
  String startRuleTeamRevealTag(int minutes) {
    return 'Hider locations are shared with the Seekers every $minutes min';
  }

  @override
  String get startRuleZone =>
      'Stay inside the game zone. Your screen locks if you leave it';

  @override
  String get startRuleJailbreakReplay =>
      'Caught Robbers go to Jail and escape after 3 seconds outside it';

  @override
  String get dispatchCountdownGo => 'Let\'s go!';

  @override
  String get startRulesHint => 'Tap ⓘ at the top right to see the rules again';

  @override
  String get unitPerson => 'people';

  @override
  String get unitMinutes => 'min';

  @override
  String get gameSettingNoLocationShareWarning =>
      'The Robbers\' locations will not be shared!';

  @override
  String get gameSettingNoLocationShareWarningTag =>
      'The Hiders\' locations will not be shared!';

  @override
  String get gameSettingPoliceStartPrefix => 'After Robbers start,';

  @override
  String get gameSettingPoliceStartPrefixTag => 'After Hiders start,';

  @override
  String get gameSettingPoliceStartSuffix => 'later';

  @override
  String warnMaxReached(String max) {
    return 'You can set up to $max';
  }

  @override
  String warnRoundDurationRange(int min, int max) {
    return 'Game time must be between $min and $max minutes';
  }

  @override
  String get warnShorterThanRoundDuration =>
      'Set this shorter than the game time';

  @override
  String get warnPoliceWaitMin => 'Cop start time must be at least 1 minute';

  @override
  String get warnPoliceWaitMinTag =>
      'Seeker start time must be at least 1 minute';

  @override
  String get dialogQuitCreationTitle => 'Stop creating the room?';

  @override
  String get dialogQuitCreationMessage =>
      'The zone you\'re drawing will be lost';

  @override
  String get buttonKeepCreating => 'Keep creating';

  @override
  String get buttonQuitCreation => 'Stop';

  @override
  String get sectionTitleSettings => 'Settings';

  @override
  String get labelParticipantCount => 'Player count';

  @override
  String get fieldRoundTimeLimit => 'Game time';

  @override
  String get fieldLocationShareInterval => 'Robber location share interval';

  @override
  String get fieldLocationShareIntervalTag => 'Hider location share interval';

  @override
  String get fieldPoliceDispatchTime => 'Cop start time';

  @override
  String get fieldPoliceDispatchTimeTag => 'Seeker start time';

  @override
  String teamSectionCurrentCount(int count) {
    return 'Players: $count';
  }

  @override
  String get sectionTitleZone => 'Game area';

  @override
  String get errorLogoutGeneric => 'An error occurred during sign out';

  @override
  String get errorAuthUserNotFound =>
      'Unable to retrieve sign in information. Please try again';

  @override
  String get errorAuthTokenIssueFailed =>
      'Authentication failed. Please try again';

  @override
  String get errorAuthTokenValidationFailed =>
      'Your login session has expired. Please sign in again';

  @override
  String get errorAuthInvalidCredential => 'Invalid credentials';

  @override
  String get errorAuthAccountDisabled => 'Account has been disabled';

  @override
  String get errorAuthTooManyRequests =>
      'Too many requests. Please try again in a moment';

  @override
  String get errorAuthSignInMethodUnavailable =>
      'This sign in method is currently unavailable';

  @override
  String get errorAuthFirebaseConfig =>
      'A temporary error occurred. Please try again in a moment';

  @override
  String get errorAuthFirebaseInternal =>
      'A temporary error occurred. Please try again in a moment';

  @override
  String errorAuthProviderLoginFailed(String provider) {
    return 'Failed to sign in with $provider. Please try again';
  }

  @override
  String get errorAuthLoginFailed => 'Sign in failed. Please try again';

  @override
  String get linkMarketingConsent => 'Receive marketing information';

  @override
  String get agreementPageAgreeButton => 'Agree and get started';

  @override
  String get agreementPageTitle =>
      'Please agree to the terms\nto use the service';

  @override
  String get agreementPageRequiredNotice =>
      'You must agree to all required terms to use the service';

  @override
  String get errorNetworkNotConnected => 'Not connected to the network yet';

  @override
  String get errorRequiredAgreementsMissing =>
      'Please agree to all required terms';

  @override
  String get messageAccountDeleted => 'Account deletion is complete';

  @override
  String get dialogAge14ConfirmTitle => 'Are you 14 years of age or older?';

  @override
  String get dialogAge14ConfirmMessage =>
      'You must be 14 or older to sign up\nWe use this only to check your age';

  @override
  String get errorLoginGeneric => 'An error occurred during sign in';

  @override
  String get errorAppleLoginFailed => 'An error occurred during Apple sign in';

  @override
  String get errorAgeRestrictionUnder14 =>
      'Users under 14 cannot use the service';

  @override
  String get loginPageTagline => 'Real-Time GPS Offline Tag Race';

  @override
  String get loginPageAgreementPrefix => 'By signing in, you agree to the';

  @override
  String get linkPrivacyPolicy => 'Privacy policy';

  @override
  String get linkTermsOfService => 'Terms of service';

  @override
  String get linkLocationTerms => 'Location terms of service';

  @override
  String get loginPageAgreementSuffix => '';

  @override
  String get messageNicknameSaved => 'Nickname has been saved';

  @override
  String get nicknameSetupTitle => 'Set up your nickname';

  @override
  String get nicknameSetupSubtitle =>
      'This nickname will be used throughout the service\nIt can be 1 to 10 characters long';

  @override
  String get fieldNicknameHint => 'Enter nickname';

  @override
  String get buttonCheckNicknameDuplicate => 'Check duplication';

  @override
  String get errorNicknameTooShort =>
      'Nicknames shorter than 1 character cannot be used';

  @override
  String get errorNicknameDuplicated =>
      'This nickname is already taken. Please enter a different nickname';

  @override
  String get errorNicknameBannedWord =>
      'This nickname contains words that aren\'t allowed. Please enter a different nickname';

  @override
  String get nicknameAvailable => 'This nickname is available';

  @override
  String get splashReturningToScene => 'Returning to the field';

  @override
  String get dialogNetworkConnectionFailedTitle => 'Network connection failed';

  @override
  String get dialogSplashOfflineMessage =>
      'Please check your internet connection\nand try again';

  @override
  String get splashPleaseWait => 'Please wait a moment';

  @override
  String get splashCreditTag => 'by Innocare';

  @override
  String get splashOfflineTitle => 'Internet connection is required';

  @override
  String get splashOfflineMessage =>
      'Please check the connection status\nand try again';

  @override
  String get errorUnknown => 'An unknown error occurred';

  @override
  String get errorLogoutFailed => 'Failed to sign out';

  @override
  String get agreementAllCheckboxLabel => 'Agree to all';

  @override
  String get agreementItemRequiredTag => '[Required]';

  @override
  String get agreementItemOptionalTag => '[Optional]';

  @override
  String get gameOverBannerTitle => 'Game over!';

  @override
  String get gameOverReasonAllArrested => 'All Robbers have been arrested!';

  @override
  String get gameOverReasonAllArrestedTag => 'All Hiders have been caught!';

  @override
  String get gameOverReasonTimeUp => 'The time limit has expired!';

  @override
  String get gameOverReasonPoliceForfeited => 'All Cops have left the game!';

  @override
  String get gameOverReasonPoliceForfeitedTag =>
      'All Seekers have left the game!';

  @override
  String get gameOverReasonRobberForfeited => 'All Robbers have left the game!';

  @override
  String get gameOverReasonRobberForfeitedTag =>
      'All Hiders have left the game!';

  @override
  String get gameOverFallbackMessage => 'The game has ended';

  @override
  String get gameTeamCop => 'Cop team';

  @override
  String get gameTeamRobber => 'Robber team';

  @override
  String get gameTeamSeeker => 'Seeker team';

  @override
  String get gameTeamHider => 'Hider team';

  @override
  String get gameResultWin => 'Win';

  @override
  String get gameResultLose => 'Lose';

  @override
  String messageGameOverWinner(Object winnerTeamLabel) {
    return '$winnerTeamLabel wins!';
  }

  @override
  String get gameRoleCopLabel => 'Cop';

  @override
  String get gameRoleRobberLabel => 'Robber';

  @override
  String get gameRoleSeekerLabel => 'Seeker';

  @override
  String get gameRoleHiderLabel => 'Hider';

  @override
  String get gameModeCopsAndRobbers => 'Cops and Robbers';

  @override
  String get gameModeHideAndSeek => 'Hide and Seek';

  @override
  String get gameModeZombie => 'Zombie';

  @override
  String get gameTeamZombie => 'Zombie team';

  @override
  String get gameTeamSurvivor => 'Survivor team';

  @override
  String get gameRoleZombieLabel => 'Zombie';

  @override
  String get gameRoleSurvivorLabel => 'Survivor';

  @override
  String get gameModeWanted => 'Wanted';

  @override
  String get gameRoleSheriffLabel => 'Sheriff';

  @override
  String get gameRoleWantedLabel => 'Fugitive';

  @override
  String get errorCannotArrestDuringWait =>
      'Cannot arrest Robbers during the Cops waiting time';

  @override
  String get errorCannotArrestDuringWaitTag =>
      'Cannot catch Hiders during the Seekers\' waiting time';

  @override
  String get qrScannerWantedRobberTitle => 'Scan the Robber\'s wanted QR code';

  @override
  String get qrScannerWantedRobberTitleTag => 'Scan the Hider\'s QR code';

  @override
  String get errorExpiredQr =>
      'This QR code has expired. Please request a QR refresh';

  @override
  String get errorAlreadyArrested => 'This Robber has already been arrested';

  @override
  String get errorAlreadyArrestedTag => 'This Hider has already been caught';

  @override
  String get gameArrestOverlayTitle => 'You have been arrested!';

  @override
  String get gameArrestOverlayMessage =>
      'Enter the jail, then leave it to jailbreak automatically\nUse the button below if automatic jailbreak does not work';

  @override
  String get gameArrestOverlayTitleTag => 'You\'ve been caught';

  @override
  String get gameArrestOverlayMessageTag => 'You can watch until the game ends';

  @override
  String get gameArrestOverlayEscapeCompleteButton => 'Jailbreak';

  @override
  String get buttonEscape => 'Jailbreak';

  @override
  String get buttonNo => 'No';

  @override
  String get labelArrestCount => 'Arrest count';

  @override
  String get labelArrestCountTag => 'Catch count';

  @override
  String get fieldRemainingRobbers => 'Remaining Robbers';

  @override
  String get fieldRemainingRobbersTag => 'Remaining Hiders';

  @override
  String get fieldGamePlaytime => 'Game playtime';

  @override
  String get buttonGoHome => 'Go to home';

  @override
  String get buttonPlayAgain => 'One more time';

  @override
  String get messageSaveFailed => 'Failed to save';

  @override
  String get dialogImageActionTitle =>
      'What would you like to do with the image?';

  @override
  String get buttonSaveImage => 'Save image';

  @override
  String get messageImageSaved => 'Image saved';

  @override
  String get messageShareComplete => 'Shared';

  @override
  String get labelNoRoute => 'No movement recorded';

  @override
  String get tabResultTeam => 'All';

  @override
  String get tabResultMine => 'Mine';

  @override
  String get labelNickname => 'Nickname';

  @override
  String get labelUnknownUser => 'Unknown';

  @override
  String get labelMyArrestCount => 'My arrests';

  @override
  String get labelMyArrestCountTag => 'My catches';

  @override
  String get labelTeamArrestShare => 'Team arrest share';

  @override
  String get labelTeamArrestShareTag => 'Team catch contribution';

  @override
  String get labelMyArrestedCount => 'Times caught';

  @override
  String get labelFinalStatus => 'Final status';

  @override
  String get labelMvp => 'MVP';

  @override
  String get mvpRevealTease => 'Who\'s the MVP?!';

  @override
  String get labelPoliceTeamMvp => 'Cops team MVP';

  @override
  String get labelPoliceTeamMvpTag => 'Seeker team MVP';

  @override
  String get labelRobberTeamMvp => 'Robber team MVP';

  @override
  String get labelRobberTeamMvpTag => 'Hider team MVP';

  @override
  String get mvpRevealTapToContinue => 'Tap the screen to see the next result';

  @override
  String get mvpRevealTitle => 'Game results';

  @override
  String get mvpRevealPoliceSubtitle => 'Top player on the Cops team';

  @override
  String get mvpRevealPoliceSubtitleTag => 'Top player on the Seeker team';

  @override
  String get mvpRevealRobberSubtitle => 'Top player on the Robber team';

  @override
  String get mvpRevealRobberSubtitleTag => 'Top player on the Hider team';

  @override
  String get statusAlive => 'Alive';

  @override
  String get statusJailed => 'Jailed';

  @override
  String get statusJailedTag => 'Caught';

  @override
  String gameLocationRevealCountdown(String formatted) {
    return 'Until next Robber location reveal: $formatted';
  }

  @override
  String gameLocationRevealCountdownTag(String formatted) {
    return 'Until next Hider location reveal: $formatted';
  }

  @override
  String get lockScreenRemainingTime => 'Time left';

  @override
  String lockScreenRemainingRobbers(int alive, int total) {
    return 'Robbers left $alive/$total';
  }

  @override
  String lockScreenRemainingRobbersTag(int alive, int total) {
    return 'Hiders left $alive/$total';
  }

  @override
  String lockScreenRevealAt(String time) {
    return 'Location reveal at $time';
  }

  @override
  String get lockScreenLocationReveal => 'Reveal';

  @override
  String get lockScreenRobbersLabel => 'Robbers';

  @override
  String get lockScreenHidersLabel => 'Hiders';

  @override
  String get lockScreenSurvivorsLabel => 'Survivors';

  @override
  String get lockScreenShrink => 'Area shrink';

  @override
  String lockScreenShrinkAt(String time) {
    return 'Area shrink at $time';
  }

  @override
  String get lockScreenGameOver => 'Game over';

  @override
  String get dialogArrestConfirmTitle => 'Have you arrested this player?';

  @override
  String get dialogArrestConfirmTitleTag => 'Have you caught this player?';

  @override
  String get buttonYes => 'Yes';

  @override
  String get dialogEscapeAttemptMessage =>
      'Would you like to attempt a jailbreak?';

  @override
  String get gameParticipantOverlayCurrent => 'Currently';

  @override
  String gameParticipantOverlayCount(int count) {
    return '$count people';
  }

  @override
  String get gameRobberStatusEscaping => 'running away!';

  @override
  String gamePoliceStartCountdown(String formatted) {
    return 'Until Cops start: $formatted';
  }

  @override
  String gamePoliceStartCountdownTag(String formatted) {
    return 'Until Seekers start: $formatted';
  }

  @override
  String get gameQrDisplayTitle => 'Wanted QR code';

  @override
  String get gameQrDisplayMessage => 'Please show the QR code to the Cops';

  @override
  String get gameQrDisplayMessageTag => 'Please show the QR code to the Seeker';

  @override
  String get buttonClose => 'Close';

  @override
  String get dialogCameraPermissionTitle => 'Camera permission required';

  @override
  String get dialogCameraPermissionMessage =>
      'Camera permission is required to scan QR codes\nPlease allow camera permission in settings';

  @override
  String get errorCameraUnavailable => 'Camera is unavailable';

  @override
  String get gameZoneExitBanner => 'Left the playground';

  @override
  String get messageMessageCopied => 'Message has been copied';

  @override
  String get messageUserBlocked => 'This user has been blocked';

  @override
  String get fieldReportContentLabel => 'Report details';

  @override
  String get fieldReportReasonHint =>
      'Please write the reason for the report in detail\n(include the situation or conversation details)';

  @override
  String get buttonReport => 'Report';

  @override
  String get messageReportSubmitted => 'Report has been received';

  @override
  String get errorReportFailed => 'Failed to submit the report';

  @override
  String get buttonCopy => 'Copy';

  @override
  String get buttonBlock => 'Block';

  @override
  String get reportCategoryLabel => 'Report type';

  @override
  String chatInputBarUnreadAll(String all) {
    return 'All $all';
  }

  @override
  String chatInputBarUnreadTeam(String team) {
    return 'Team $team';
  }

  @override
  String chatInputBarUnreadHint(String body) {
    return 'Unread [$body]';
  }

  @override
  String get chatInputBarConnecting => 'Connecting...';

  @override
  String get chatInputBarHint => 'Enter chat message';

  @override
  String get chatMessageListEmpty => 'Start chatting';

  @override
  String get gameChatTitle => 'Chat';

  @override
  String get gameChatTeamInputHint => 'Message your team';

  @override
  String get gameChatAllInputHint => 'Message everyone';

  @override
  String get gameChatBackToMap => 'View map';

  @override
  String get gameChatTeamHint => 'Only your teammates can see these messages';

  @override
  String get gameChatAllHint => 'Both cops and robbers can see these messages';

  @override
  String get gameChatAllHintTag =>
      'Both Seekers and Hiders can see these messages';

  @override
  String get buttonGoToLatestMessage => 'Go to the latest message';

  @override
  String get chatWeekdayMon => 'Mon';

  @override
  String get chatWeekdayTue => 'Tue';

  @override
  String get chatWeekdayWed => 'Wed';

  @override
  String get chatWeekdayThu => 'Thu';

  @override
  String get chatWeekdayFri => 'Fri';

  @override
  String get chatWeekdaySat => 'Sat';

  @override
  String get chatWeekdaySun => 'Sun';

  @override
  String chatDateSeparator(
    String year,
    String month,
    String day,
    String weekday,
  ) {
    return '$year-$month-$day $weekday';
  }

  @override
  String get chatScopeAllTitle => 'Global chat';

  @override
  String get chatScopeTeamTitle => 'Team chat';

  @override
  String get gameChatPushUnavailable =>
      'You can\'t open this game\'s chat right now';

  @override
  String get communityPushUnavailableInGame =>
      'You can\'t open community notifications right now';

  @override
  String get chatPreviewTagNotice => 'Notice';

  @override
  String get chatPreviewTagTeam => 'Team';

  @override
  String get chatPreviewTagAll => 'All';

  @override
  String get messageChangesSaved => 'Changes have been saved';

  @override
  String get errorTemporaryRetry =>
      'A temporary error occurred. Please try again';

  @override
  String get pageAgreementSettingsTitle => 'Terms and policies';

  @override
  String get errorAgreementLoadFailed => 'Unable to load agreement status';

  @override
  String get buttonRetry => 'Retry';

  @override
  String get buttonSaveChanges => 'Save changes';

  @override
  String get errorLegalDocumentLoadFailed => 'Unable to load document';

  @override
  String get pageSettingsTitle => 'Settings';

  @override
  String get settingsSectionAccount => 'Account';

  @override
  String get settingsAccountChangeNickname => 'Change nickname';

  @override
  String get settingsAccountMyScraps => 'My scraps';

  @override
  String get settingsSectionAppPreferences => 'App settings';

  @override
  String get settingsAppGameNotification => 'Game notifications';

  @override
  String get settingsAppGameNotificationDescription =>
      'Configure notifications for events occurring during the game';

  @override
  String get settingsAppCommunityNotification => 'Community notifications';

  @override
  String get settingsAppCommunityNotificationDescription =>
      'Get push alerts for comments, replies, and chats. Your inbox keeps them even when this is off';

  @override
  String get settingsAppGeneralNotification => 'Notification';

  @override
  String get settingsAppGeneralNotificationHighlight => 'In-game notifications';

  @override
  String get settingsAppGeneralNotificationDetail =>
      'Configure all notifications sent by the app including';

  @override
  String get settingsAppLocationPermission => 'Manage location permissions';

  @override
  String get settingsAppLocationPermissionDescription =>
      'You can change location permissions in device settings';

  @override
  String get settingsSectionGuide => 'Guide';

  @override
  String get settingsGuideBugReport => 'Bug report';

  @override
  String get settingsGuideAgreements => 'Terms and policies';

  @override
  String get settingsGuideOpenSourceLicenses => 'Open source licenses';

  @override
  String get settingsSectionEtc => 'Others';

  @override
  String get settingsEtcDeleteAccount => 'Delete account';

  @override
  String get settingsAppVersionLabel => 'App version';

  @override
  String get settingsSnsPrompt => 'Curious about more updates? 👀';

  @override
  String get errorGameNotificationToggleFailed =>
      'Failed to change game notification settings';

  @override
  String get errorProfileIconUpdateFailed =>
      'Couldn\'t change your profile icon';

  @override
  String get titleBugReport => 'Bug report';

  @override
  String get fieldBugReportLabel => 'Bug details';

  @override
  String get fieldBugReportHint =>
      'What kind of problem occurred?\nPlease write down the details of the situation (including time and device info)';

  @override
  String get buttonSubmitReport => 'Report';

  @override
  String get messageBugReportSubmitted => 'Bug report has been received';

  @override
  String get dialogLogoutTitle => 'Sign out';

  @override
  String get dialogLogoutMessage => 'Are you sure you want to sign out?';

  @override
  String get snackbarLogoutFailed => 'Failed to sign out';

  @override
  String get snackbarLogoutSuccess => 'Signed out successfully';

  @override
  String get dialogDeleteAccountTitle => 'Delete account';

  @override
  String get dialogDeleteAccountMessage =>
      'Deleting your account will erase all data\nand cannot be undone\n\nTo continue, enter \"delete\"';

  @override
  String get fieldDeleteAccountHint => 'delete';

  @override
  String get buttonDeleteAccount => 'Delete';

  @override
  String get errorReportGeneric =>
      'An error occurred while processing the report';

  @override
  String get reportCategoryBait => 'Bait/Jump scares/Spam';

  @override
  String get reportCategoryAbuse => 'Profanity/Insults';

  @override
  String get reportCategoryImpersonation => 'Impersonation/Scam';

  @override
  String get reportCategorySpam => 'Advertising/Spam';

  @override
  String get reportCategoryExploit => 'Cheating/Exploiting bugs';

  @override
  String get reportCategoryTeamSabotage => 'Sabotage/Griefing';

  @override
  String get reportCategoryOther => 'Others (Write directly)';

  @override
  String get errorNicknameCheckUnexpected =>
      'An unexpected error occurred while checking nickname';

  @override
  String get errorNicknameUpdateUnexpected =>
      'An unexpected error occurred while changing nickname';

  @override
  String get errorUserInfoFetch =>
      'An error occurred while retrieving user profile';

  @override
  String get errorDeleteAccountUnexpected =>
      'An unexpected error occurred while deleting account';

  @override
  String get errorAppleTokenRevokeFailed =>
      'Couldn\'t disconnect your Apple account. Please try again';

  @override
  String get errorAgreementFetchUnexpected =>
      'An unexpected error occurred while retrieving agreement status';

  @override
  String get errorAgreementSaveUnexpected =>
      'An unexpected error occurred while saving terms agreement';

  @override
  String get errorGamePushFetchUnexpected =>
      'An unexpected error occurred while retrieving game push notification consent';

  @override
  String get errorGamePushUpdateUnexpected =>
      'An unexpected error occurred while updating game push notification consent';

  @override
  String get errorCommunityPushFetchUnexpected =>
      'An unexpected error occurred while loading community push notification consent';

  @override
  String get errorCommunityPushUpdateUnexpected =>
      'Couldn\'t update community notification settings';

  @override
  String get errorAuthTokenMissing =>
      'We couldn\'t verify your login. Please sign in again';

  @override
  String get errorServerUnreachable =>
      'Unable to connect to the server. Please try again in a moment';

  @override
  String get errorAuthExpired =>
      'Authentication has expired. Re-login is required';

  @override
  String get errorNoticesLoadGeneric =>
      'An error occurred while loading notices';

  @override
  String get errorCommunityPostsLoadGeneric =>
      'Something went wrong while loading posts';

  @override
  String get errorCommunityPostsLoadFailed => 'Couldn\'t load posts';

  @override
  String get errorCommunityPostUpdateGeneric =>
      'Something went wrong while updating the post';

  @override
  String get errorCommunityPostDeleteGeneric =>
      'Something went wrong while deleting the post';

  @override
  String get errorCommunityPostStatusGeneric =>
      'Something went wrong while changing the status';

  @override
  String get errorCommunityPostCreateGeneric =>
      'Something went wrong while posting';

  @override
  String get errorCommunityCommentsLoadGeneric =>
      'Something went wrong while loading comments';

  @override
  String get errorCommunityCommentCreateGeneric =>
      'Something went wrong while posting your comment';

  @override
  String get errorCommunityCommentDeleteGeneric =>
      'Something went wrong while deleting the comment';

  @override
  String get errorCommunityReactionGeneric =>
      'Couldn\'t complete that. Please try again shortly';

  @override
  String get errorCommunityScrapsLoadGeneric =>
      'Couldn\'t load your scraps. Please try again shortly';

  @override
  String get errorCommunityNotificationsLoadGeneric =>
      'Couldn\'t load notifications. Please try again shortly';

  @override
  String get errorCommunityNotificationUnreadCountLoadGeneric =>
      'Couldn\'t load your unread notification count';

  @override
  String get errorCommunityNotificationReadGeneric =>
      'Failed to mark notifications as read';

  @override
  String get errorCommunityPostNotificationUpdateGeneric =>
      'Couldn\'t update notifications for this post';

  @override
  String get errorCommunityCommentNotificationUpdateGeneric =>
      'Couldn\'t update reply notifications';

  @override
  String get errorCommunityAddressLoadGeneric =>
      'Something went wrong while loading the address';

  @override
  String get errorNoticeLoadFailed => 'Failed to load notices';

  @override
  String get pageNoticesTitle => 'Notices';

  @override
  String get pageNoticesEmpty => 'There are no notices registered';

  @override
  String get noticeCategoryAll => 'All';

  @override
  String get noticeCategoryNotice => 'Notice';

  @override
  String get noticeCategoryMaintenance => 'Maintenance';

  @override
  String get noticeCategoryEvent => 'Event';

  @override
  String get noticeCategoryUpdate => 'Update';

  @override
  String get noticeTranslationFallback =>
      'Translation is on the way — showing the original for now';

  @override
  String get errorAreaLoadFailed => 'Unable to load game area information';

  @override
  String get pageNotFoundTitle => 'Page not found';

  @override
  String get pageNotFoundMessage => 'The requested page does not exist';

  @override
  String pageNotFoundPath(String path) {
    return 'Path: $path';
  }

  @override
  String get buttonLogout => 'Sign out';

  @override
  String get errorBugReportFailed =>
      'An error occurred while processing the bug report';

  @override
  String gameEventStartTime(int minutes) {
    return 'The time limit is $minutes minutes';
  }

  @override
  String get gameEventStartReady =>
      'The game starts soon.  All players, get ready!';

  @override
  String get gameEventStartReportTip =>
      'Long-press a chat message during the game to report or block players';

  @override
  String get gameEventStartGo => 'Game start!  Good luck!';

  @override
  String get gameEventPoliceMove => 'Cops are on the move!  Robbers, run!';

  @override
  String get gameEventPoliceMoveTag =>
      'Seekers are on the move!  Hiders, hide!';

  @override
  String get gameEventLocationReveal => 'Robbers\' locations are now revealed!';

  @override
  String get gameEventLocationRevealTag =>
      'Hiders\' locations are now revealed!';

  @override
  String gameEventArrestNotice(String policeNickname, String robberNickname) {
    return '@icon_police [$policeNickname] arrested @icon_robber [$robberNickname]!';
  }

  @override
  String gameEventArrestNoticeTag(
    String policeNickname,
    String robberNickname,
  ) {
    return '@icon_police [$policeNickname] caught @icon_robber [$robberNickname]!';
  }

  @override
  String get gameEventEscapeNotice =>
      'A robber has escaped from jail! Arrest them now!';

  @override
  String gameEventPlayerLeftNotice(String nickname, String teamLabel) {
    return '[$nickname] ($teamLabel) has left the game';
  }

  @override
  String mapErrorLoadFailed(String mapName) {
    return 'Failed to load $mapName';
  }

  @override
  String get errorGameJoinUnexpected =>
      'An unexpected error occurred while joining the game';

  @override
  String get deeplinkAlreadyInRoom => 'You\'re already in a room';

  @override
  String get errorPendingInviteLoad => 'Failed to load the pending invite code';

  @override
  String get errorPendingInviteSave => 'Failed to save the invite code';

  @override
  String get errorPendingInviteClear => 'Failed to clear the invite code';

  @override
  String shareInviteMessage(String inviteCode) {
    return 'You\'ve been invited to a Cops and Robbers room! Code: $inviteCode';
  }

  @override
  String shareInviteMessageTag(String inviteCode) {
    return 'You\'ve been invited to a Hide and Seek room! Code: $inviteCode';
  }

  @override
  String get errorCodeMissingRequestPart =>
      'A required part of the request is missing';

  @override
  String get errorCodeInvalidRequestBody =>
      'The request body format is invalid';

  @override
  String get errorCodeInvalidQueryParameter =>
      'The query parameter format is invalid';

  @override
  String get errorCodeQueryParameterTypeMismatch =>
      'The request parameter type is invalid';

  @override
  String get errorCodeInvalidInputValue =>
      'The value you entered doesn\'t meet the requirements';

  @override
  String get errorCodeAddressNotFound =>
      'No address here. Please pick another spot';

  @override
  String get errorCodeInvalidDestination => 'Invalid connection path';

  @override
  String get errorCodeUnsupportedMediaType => 'Unsupported format';

  @override
  String get errorCodeMethodNotAllowed => 'This request is not allowed';

  @override
  String get errorCodeEndpointNotFound =>
      'The requested path could not be found';

  @override
  String get errorCodeInvalidSocketSession =>
      'Session not found. Please reconnect';

  @override
  String get errorCodeUnauthorizedSubscription =>
      'You don\'t have permission to subscribe to this team\'s channel';

  @override
  String get errorCodeInternalServerError =>
      'A temporary error occurred. Please try again later';

  @override
  String get errorCodeLockTimeout =>
      'Too many requests at once. Please try again later';

  @override
  String get errorCodeFirebaseInitError =>
      'A temporary error occurred. Please try again later';

  @override
  String get errorCodeFirebaseConfigNotFound =>
      'A temporary error occurred. Please try again later';

  @override
  String get errorCodeEncryptionFailed =>
      'A temporary error occurred. Please try again later';

  @override
  String get errorCodeDecryptionFailed =>
      'A temporary error occurred. Please try again later';

  @override
  String get errorCodeInvalidEncryptionKey =>
      'A temporary error occurred. Please try again later';

  @override
  String get errorCodeSocialLoginFailed => 'Social login failed';

  @override
  String get errorCodeAccessTokenExpired => 'Your session has expired';

  @override
  String get errorCodeRefreshTokenExpired =>
      'Your login has expired. Please sign in again';

  @override
  String get errorCodeInvalidToken =>
      'Invalid credentials. Please sign in again';

  @override
  String get errorCodeUnauthenticatedRequest => 'Please sign in to continue';

  @override
  String get errorCodeExpiredFirebaseToken =>
      'Your session has expired. Please try again';

  @override
  String get errorCodeInvalidFirebaseToken =>
      'Authentication failed. Please try again';

  @override
  String get errorCodeUnsupportedSocialType =>
      'This social login method is not supported';

  @override
  String get errorCodeForbiddenAdminOnly => 'Admin permission is required';

  @override
  String get errorCodeNicknameGenerationFailed =>
      'Sign-up failed. Please try again later';

  @override
  String get errorCodeFirebaseServerError =>
      'A temporary error occurred. Please try again later';

  @override
  String get errorCodeUserNotFound => 'User not found';

  @override
  String get errorCodeDuplicatedNickname =>
      'This nickname is already taken. Please choose another one';

  @override
  String get errorCodeCannotWithdraw =>
      'You can\'t delete your account while a game session is in progress';

  @override
  String get errorCodeRequiredTermsNotAgreed =>
      'You must agree to all required terms';

  @override
  String get errorCodeGameNotFound => 'The requested game does not exist';

  @override
  String get errorCodeGameNotInProgress => 'The game is not in progress';

  @override
  String get errorCodeRadioNotAllowedInEventGame =>
      'Radio isn\'t available in event games';

  @override
  String get errorCodeRadioDisabledInGame => 'Radio is off in this room';

  @override
  String get errorCodeOnlyPoliceCanUseRadio => 'Only cops can use the radio';

  @override
  String get errorCodeOnlyPoliceCanUseRadioTag =>
      'Only Seekers can use the radio';

  @override
  String get errorCodeRadioPoliceWaitingTime =>
      'Available after the cops move out';

  @override
  String get errorCodeRadioPoliceWaitingTimeTag =>
      'Available after the Seekers start moving';

  @override
  String get errorCodeRadioServerBusy =>
      'Radio is busy right now\nYou\'ll be connected automatically once it clears';

  @override
  String get errorCodeGameNotActive =>
      'Can only be viewed in a waiting or in-progress game';

  @override
  String get errorCodeGameNotWaiting =>
      'Settings can only be changed while the game is waiting';

  @override
  String get errorCodeInvalidLocationInterval =>
      'Location reveal interval must be shorter than the round time';

  @override
  String get errorCodeInvalidPoliceWaitTime =>
      'Police wait time must be shorter than the round time';

  @override
  String get errorCodeInvalidPoliceWaitTimeTag =>
      'Seeker wait time must be shorter than the round time';

  @override
  String get errorCodeInviteCodeGenerationFailed =>
      'Failed to generate invite code. Please try again later';

  @override
  String get errorCodeInvalidJailRadius =>
      'The jail radius cannot be greater than or equal to the playground radius';

  @override
  String get errorCodeJailOutsidePlayground =>
      'The jail must be completely inside the playground';

  @override
  String get errorCodeGameAreaNotFound => 'Game area not found';

  @override
  String get errorCodeAlreadyParticipating =>
      'You are already participating in this game';

  @override
  String get errorCodeGameAlreadyStarted =>
      'You can\'t join a game that has already started';

  @override
  String get errorCodeGameFull =>
      'The game has reached its maximum number of players';

  @override
  String get errorCodeInvalidInviteCode =>
      'The invite code you entered is invalid';

  @override
  String get errorCodeParticipantNotFound => 'This user is not in this game';

  @override
  String get errorCodeNotAParticipant =>
      'You are not a participant in this game';

  @override
  String get errorCodeCannotLeaveDuringGame =>
      'You can\'t leave the room after the game has started';

  @override
  String get errorCodeLobbyActionNotAllowed =>
      'Lobby changes are not allowed after the game has started';

  @override
  String get errorCodeNotHost => 'Only the host can do this';

  @override
  String get errorCodeInvalidTeamComposition =>
      'To start the game, the police and robber teams each need at least one player';

  @override
  String get errorCodeInvalidTeamCompositionTag =>
      'To start the game, the Seeker and Hider teams each need at least one player';

  @override
  String get errorCodeNotRobberTeam => 'Only the robber team can send location';

  @override
  String get errorCodeNotRobberTeamTag =>
      'Only the Hider team can send location';

  @override
  String get errorCodeParticipantGameMismatch =>
      'The police and robber are in different games';

  @override
  String get errorCodeParticipantGameMismatchTag =>
      'The Seeker and Hider are in different games';

  @override
  String get errorCodeOnlyPoliceCanArrest =>
      'Only the police team can arrest robbers';

  @override
  String get errorCodeOnlyPoliceCanArrestTag =>
      'Only the Seeker team can catch Hiders';

  @override
  String get errorCodeOnlyRobberCanBeArrested =>
      'Only the robber team can be arrested';

  @override
  String get errorCodeOnlyRobberCanBeArrestedTag =>
      'Only the Hider team can be caught';

  @override
  String get errorCodeOnlyRobberCanEscape => 'Only the robber team can escape';

  @override
  String get errorCodeAlreadyArrested => 'This robber is already jailed';

  @override
  String get errorCodeAlreadyArrestedTag => 'This Hider is already caught';

  @override
  String get errorCodeNotJailed => 'You can only escape from jail';

  @override
  String get errorCodeShrinkRequiresCircleArea =>
      'Shrinking area only works with circle areas';

  @override
  String get errorCodeInvalidShrinkFinalRadius =>
      'The shrinking radius doesn\'t fit. Please check the area again';

  @override
  String get errorCodeForceArrestNotAllowedInEventGame =>
      'Not available in event games';

  @override
  String get errorCodeEscapeNotAllowedInMode =>
      'Jailbreak isn\'t available in this game mode';

  @override
  String get errorCodeEventGameNotSupportedInMode =>
      'This game mode can\'t be used for event games';

  @override
  String get errorCodeJailAreaRequired => 'This game mode needs a jail area';

  @override
  String get errorCodeJailAreaNotAllowed => 'This game mode has no jail area';

  @override
  String get errorCodeWithdrawalUserNotFound =>
      'This account isn\'t registered';

  @override
  String get shrinkAutoOffSnackbar =>
      'The area got smaller, so shrinking area is off';

  @override
  String get shrinkTitle => 'Shrinking area';

  @override
  String get shrinkDescOff => 'The area shrinks over time';

  @override
  String shrinkDescOn(String start, String end) {
    return 'Shrinks $start → $end';
  }

  @override
  String get shrinkLockTooSmall => 'The area is too small';

  @override
  String get shrinkLockNotCircle => 'Circle areas only';

  @override
  String get shrinkPinHint =>
      'Shrinking area isn\'t available for areas drawn with pins';

  @override
  String get radioCardDesc => 'Hold the button to talk';

  @override
  String get radioBetaChip => 'Beta';

  @override
  String gameShrinkNotice(int stage) {
    return 'The area got smaller ($stage/4)';
  }

  @override
  String gameRevealShrinkCountdown(String reveal, String shrink) {
    return 'Reveal $reveal | Shrink $shrink';
  }

  @override
  String get gameShrinkFinalNotice =>
      'This is the final area. It won\'t shrink anymore';

  @override
  String get pingOutsideShrunkZone => 'You can\'t ping outside the shrunk area';

  @override
  String zoneWarnStatus(int count, int max, String formatted) {
    return 'Warning $count/$max · next in $formatted';
  }

  @override
  String gameEventForcedArrestNotice(String robberNickname) {
    return '[$robberNickname] was caught for staying outside the game area too long!';
  }

  @override
  String get errorCodePoliceWaitingTime =>
      'Police can\'t arrest robbers during the wait time';

  @override
  String get errorCodePoliceWaitingTimeTag =>
      'Seekers can\'t catch Hiders during the wait time';

  @override
  String get errorCodeCannotKickYourself => 'The host can\'t kick themselves';

  @override
  String get errorCodeNoticeNotFound => 'Notice not found';

  @override
  String get errorCodeNoticeTranslationInvalid =>
      'The notice translations are invalid';

  @override
  String get errorCodeGameResultNotFound => 'Game result not found';

  @override
  String get errorCodeEtcReasonRequired =>
      'A reason is required when the report type is Other';

  @override
  String get errorCodeSelfReport => 'You can\'t report yourself';

  @override
  String get errorCodeDuplicateReport =>
      'You\'ve already reported this user in this game';

  @override
  String get errorCodeReportNotFound => 'The report does not exist';

  @override
  String get errorCodeChatMessageNotFound => 'This message could not be found';

  @override
  String get errorCodeReportTargetNotFound =>
      'This participant does not exist in the game';

  @override
  String get errorCodeInvalidMeetingDate => 'Pick a meeting time in the future';

  @override
  String get errorCodeCommentNotFound => 'This comment was already deleted';

  @override
  String get errorCodeForbiddenNotCommentAuthor =>
      'You can only delete your own comments';

  @override
  String get errorCodeReplyTargetGone =>
      'The comment you\'re replying to is gone. Refresh and try again';

  @override
  String get errorCodeInvalidCommentDepth => 'You can\'t reply to a reply';

  @override
  String get errorCodePostNotFound => 'This post has been deleted';

  @override
  String get errorCodeForbiddenNotAuthor =>
      'Only the host can edit or delete this post';

  @override
  String get errorCodeCountryNotSpecified =>
      'We can\'t identify the country here. Please try from another spot';

  @override
  String get errorCodeAddressLookupFailed =>
      'Couldn\'t look up the address. Please try again later';

  @override
  String get errorCodeRecruitmentClosed =>
      'This recruitment post is already closed';

  @override
  String get errorCodeUnsupportedListScope =>
      'This list scope isn\'t supported';

  @override
  String get errorCodeUnsupportedListSort =>
      'This sort option isn\'t supported';

  @override
  String get errorCodeAlreadyJoined => 'You\'re already in this chat';

  @override
  String get errorCodeAuthorCannotLeave => 'The host can\'t leave this chat';

  @override
  String get errorCodeChatRoomFull => 'This chat is full';

  @override
  String get errorCodeJoinedChatRoomLimitExceeded =>
      'You\'ve joined too many chats. Leave one and try again';

  @override
  String get errorCodeNotAChatMember => 'You\'re not a member of this chat';

  @override
  String get errorCodeForbiddenNotChatHost =>
      'Only the host can remove members';

  @override
  String get errorCodeChatMemberNotFound => 'This member already left the chat';

  @override
  String get errorCodeForbiddenNotChatPinHost =>
      'Only the host can post or edit the notice';

  @override
  String get errorCodeChatPinNotFound => 'There is no notice to change';

  @override
  String get errorCommunityChatNoticeLoadGeneric =>
      'We couldn\'t load the notice. Please try again in a moment';

  @override
  String get errorCommunityChatNoticeSaveGeneric =>
      'We couldn\'t save the notice. Please try again in a moment';

  @override
  String get errorCommunityChatNoticeDeleteGeneric =>
      'We couldn\'t delete the notice. Please try again in a moment';

  @override
  String get errorCodeConflictingCountryFilter =>
      'These country filters can\'t be combined';

  @override
  String get errorCodeReactionAlreadyApplied => 'This is already up to date';

  @override
  String get pingFound => 'Found';

  @override
  String get pingSuspect => 'Suspect';

  @override
  String get pingCooldownNotice => 'Please try again shortly';

  @override
  String pingChatFoundRobber(String cell) {
    return 'Spotted a robber at $cell';
  }

  @override
  String pingChatFoundRobberTag(String cell) {
    return 'Spotted a Hider at $cell';
  }

  @override
  String pingChatSuspectRobber(String cell) {
    return 'A robber may be at $cell';
  }

  @override
  String pingChatSuspectRobberTag(String cell) {
    return 'A Hider may be at $cell';
  }

  @override
  String pingChatFoundCops(String cell) {
    return 'Spotted cops at $cell';
  }

  @override
  String pingChatFoundCopsTag(String cell) {
    return 'Spotted a Seeker at $cell';
  }

  @override
  String pingChatSuspectCops(String cell) {
    return 'Cops may be at $cell';
  }

  @override
  String pingChatSuspectCopsTag(String cell) {
    return 'A Seeker may be at $cell';
  }

  @override
  String get gameLeaveConfirmTitle => 'Leave the game?';

  @override
  String get gameLeaveConfirmMessage => 'You will leave the game in progress';

  @override
  String get gameLeaveFailedMessage =>
      'Couldn\'t leave the game. Please try again';

  @override
  String get gameEventArrestSuccessTitle => 'Staff Caught';

  @override
  String gameEventArrestSuccessMessage(String nickname) {
    return 'Caught $nickname';
  }

  @override
  String get gameEventArrestSuccessConfirm => 'OK';

  @override
  String get errorEventArrestRequestFailed =>
      'Failed to send arrest request. Please try again';

  @override
  String get errorEventArrestRequestFailedTag =>
      'Failed to send catch request. Please try again';

  @override
  String get gameEventResultTitle => 'Investigation Closed';

  @override
  String get gameEventProgressTitle => 'Catch Progress';

  @override
  String gameEventResultArrestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count staff caught',
      one: '1 staff member caught',
    );
    return '$_temp0';
  }

  @override
  String get onboardingCommunityTitle => 'Find people to play with';

  @override
  String get onboardingCommunityBody =>
      'Look for players nearby in the community. Check the place and time, then join right from the app';

  @override
  String get buttonSkip => 'Skip';

  @override
  String get settingsGuideAppIntro => 'See the intro again';

  @override
  String get onboardingStartButton => 'Get started';

  @override
  String get refreshLoadingLabel => 'Loading';

  @override
  String get gameMenuOpen => 'Open menu';

  @override
  String get gameMenuClose => 'Close menu';

  @override
  String get gameMenuGrid => 'Grid';

  @override
  String get gameMenuSatellite => 'Satellite';

  @override
  String get gameMenuParticipants => 'Players';

  @override
  String get gameMenuArrest => 'Arrest';

  @override
  String get gameMenuArrestTag => 'Catch';

  @override
  String get gameMenuMyQr => 'My QR';

  @override
  String get gameMenuEvidence => 'Evidence';

  @override
  String get tutorialZoneTitle => 'Your town is the Playground';

  @override
  String get tutorialZoneBody => 'Run for real inside the area';

  @override
  String get tutorialMapTitle => 'This is the map during a game';

  @override
  String get tutorialMapBodyClassic =>
      'Robbers\' real locations appear on a timer';

  @override
  String get tutorialMapBodyTag => 'Hiders\' real locations appear on a timer';

  @override
  String get tutorialChaseTitleClassic => 'Cops chase, Robbers run';

  @override
  String get tutorialChaseBodyClassic =>
      'Cops track Robbers down and tag them for real';

  @override
  String get tutorialChaseTitleTag => 'Seekers catch, Hiders hide';

  @override
  String get tutorialChaseBodyTag =>
      'Hiders are caught when a Seeker scans their QR';

  @override
  String get tutorialShowQrTitle => 'Tagged? Show your QR';

  @override
  String get tutorialShowQrTitleTag => 'Show your QR when a Seeker comes';

  @override
  String get tutorialShowQrBody => 'Robbers tap My QR in the menu';

  @override
  String get tutorialShowQrBodyTag => 'Hiders tap My QR in the menu';

  @override
  String get tutorialScanTitle => 'Scan the QR to arrest';

  @override
  String get tutorialScanTitleTag => 'Scan the QR to catch';

  @override
  String get tutorialScanBody =>
      'Robbers are arrested when a Cop scans their QR';

  @override
  String get tutorialScanBodyTag =>
      'A Hider is caught when a Seeker scans their QR';

  @override
  String get tutorialJailTitle => 'Caught? Off to Jail';

  @override
  String get tutorialJailBody => 'Caught Robbers must go to the Jail';

  @override
  String get tutorialRescueTitle => 'A teammate can free you';

  @override
  String get tutorialRescueBody =>
      'Caught Robbers need another Robber\'s touch to jailbreak';

  @override
  String get tutorialEscapeTitle => 'Leave the Jail to jailbreak';

  @override
  String get tutorialEscapeBody =>
      'Stay outside for 3 seconds to break out!\nIf that fails, tap the Jailbreak button';

  @override
  String get tutorialOutTitle => 'Caught means you\'re out';

  @override
  String get tutorialOutBody => 'No Jail. Seekers win by catching everyone';

  @override
  String get tutorialShrinkTitle => 'The game area can shrink';

  @override
  String get tutorialShrinkBodyClassic =>
      'The Host can choose this when creating a room\nStay outside: a warning, then auto-arrest';

  @override
  String get tutorialShrinkBodyTag =>
      'The Host can choose this when creating a room\nStay outside: a warning, then you\'re out';

  @override
  String get tutorialRadioTitle => 'Only cops can use the radio';

  @override
  String get tutorialRadioTitleTag => 'Only Seekers can use the radio';

  @override
  String get tutorialRadioBody =>
      'Hold the button to talk\nOnly one person can talk at a time';

  @override
  String get tutorialRadioSampleName => 'Euimin';

  @override
  String get tutorialGridTitle => 'Share spots with the grid';

  @override
  String get tutorialGridBody =>
      'Turn on Grid in the menu and long-press the map\nThe cell name goes to team chat too';

  @override
  String get tutorialFinishTitle => 'Ready to get started?';

  @override
  String get tutorialCalloutTouch => 'Tag!';

  @override
  String get tutorialCalloutArrest => 'Arrested!';

  @override
  String get tutorialCalloutArrestTag => 'Caught!';

  @override
  String get tutorialDrawTitle =>
      'We pick Zombies at random when the game starts';

  @override
  String get tutorialDrawBody => 'The Host only sets how many';

  @override
  String get tutorialSightTitle => 'Vision changes as\ninfection spreads';

  @override
  String get tutorialSightBody =>
      'At first, Zombies see far\nAs infection spreads, Survivors see far';

  @override
  String get tutorialWinTitle => 'Survivors win if\neven one survives';

  @override
  String get tutorialWinBody => 'Zombies win if everyone is infected';

  @override
  String get tutorialVisionTitle =>
      'Opponents appear once they\'re in your vision';

  @override
  String get tutorialVisionBody =>
      'Opponents show up on a timer\nTeammates are always visible';

  @override
  String get tutorialChaseTitleZombie => 'Zombies catch, Survivors run';

  @override
  String get tutorialChaseBodyZombie =>
      'Survivors are infected when a Zombie scans their QR';

  @override
  String get tutorialShowQrTitleZombie => 'Show your QR when a Zombie comes';

  @override
  String get tutorialShowQrBodyZombie => 'Survivors tap My QR in the menu';

  @override
  String get tutorialScanTitleZombie => 'Scan the QR to infect';

  @override
  String get tutorialScanBodyZombie =>
      'A Survivor is infected when a Zombie scans their QR';

  @override
  String get tutorialInfectTitle => 'Infected? You\'re a Zombie now';

  @override
  String get tutorialInfectBody =>
      'You skip Jail\nand chase the remaining Survivors right away';

  @override
  String get tutorialShrinkBodyZombie =>
      'The Host can turn this on when creating a room\nStay outside too long and you get a warning, then get infected';

  @override
  String get tutorialRadioTitleZombie => 'Only Zombies can use the radio';

  @override
  String get tutorialCalloutArrestZombie => 'Infected!';

  @override
  String get onboardingRunTitle => 'A real outdoor running game';

  @override
  String get onboardingRunBody => 'Your town becomes the Playground';

  @override
  String get onboardingPickTitle => 'Pick your own area';

  @override
  String get onboardingPickBody =>
      'Choose the game area on the map when creating a room';

  @override
  String get onboardingFriendsTitle => 'Invite friends with a code';

  @override
  String get onboardingFriendsBody =>
      'Share the code or QR so friends join your room';

  @override
  String get onboardingGuideTitle => 'The app runs the game';

  @override
  String get onboardingGuideBody =>
      'The app shows the time left and tells you when you leave the area';

  @override
  String get onboardingRecordTitle => 'Your run gets recorded';

  @override
  String get onboardingRecordBody =>
      'See your route and distance when the game ends';

  @override
  String radioSpeaking(String nickname) {
    return '$nickname on radio';
  }

  @override
  String get radioSpeakerFallback => 'A cop';

  @override
  String get radioSpeakerFallbackTag => 'A Seeker';

  @override
  String get dialogMicPermissionTitle => 'Microphone permission required';

  @override
  String get dialogMicPermissionMessage =>
      'Microphone permission is required to talk on the radio\nPlease allow microphone permission in settings';

  @override
  String get radioConnected => 'Radio connected';

  @override
  String get errorCodeInvalidStartChaserCount =>
      'Set starting Zombies from 1 up to fewer than the player count';

  @override
  String get errorCodeTooManyStartChasers =>
      'You need more players than starting zombies to start';

  @override
  String get errorCodeTeamChangeNotAllowedInMode =>
      'Teams are picked at random when this mode starts';

  @override
  String get errorCodeChatNotAllowedInMode =>
      'This mode is played without chat';

  @override
  String get errorCodeInvalidPoliceWaitTimeZombie =>
      'Set the Zombie wait time shorter than the round time';

  @override
  String get errorCodeInvalidTeamCompositionZombie =>
      'You need at least 2 players to start the game';

  @override
  String get errorCodeInvalidTeamCompositionWanted =>
      'You need at least 4 players to start the game';

  @override
  String get errorCodeParticipantGameMismatchZombie =>
      'The Zombie and Survivor are in different games';

  @override
  String get errorCodeOnlyPoliceCanArrestZombie =>
      'Only Zombies can infect Survivors';

  @override
  String get errorCodeOnlyRobberCanBeArrestedZombie =>
      'You can scan only Survivors\' QR codes';

  @override
  String get errorCodePoliceWaitingTimeZombie =>
      'Zombies can infect Survivors once they head out';

  @override
  String get errorCodeOnlyPoliceCanUseRadioZombie =>
      'Only Zombies can use the radio';

  @override
  String get errorCodeRadioPoliceWaitingTimeZombie =>
      'Available after the Zombies start moving';

  @override
  String get modeCardZombieDescription => 'Get caught and you join the Zombies';

  @override
  String get modeCardWantedDescription => 'Everyone hunts down one Fugitive';

  @override
  String get modeCardWinLabel => 'How to win';

  @override
  String get modeCardCopsAndRobbersWin =>
      'Robbers win if one lasts until time runs out';

  @override
  String get modeCardHideAndSeekWin =>
      'Hiders win if one lasts until time runs out';

  @override
  String get modeCardZombieWin =>
      'Survivors win if one lasts until time runs out';

  @override
  String get modeCardWantedWin => 'Collect the most bounty to take first place';

  @override
  String get fieldStartZombieCount => 'Starting zombies';

  @override
  String warnStartZombieRange(int max) {
    return 'Starting zombies can be set from 1 to $max';
  }

  @override
  String get fieldLocationShareIntervalZombie => 'Location share interval';

  @override
  String get fieldPoliceDispatchTimeZombie => 'Zombie start time';

  @override
  String gameSettingPoliceStartDelayZombie(int minutes) {
    return '$minutes min after survivors';
  }

  @override
  String get gameSettingPoliceStartPrefixZombie => 'After Survivors start,';

  @override
  String get gameSettingNoLocationShareWarningZombie =>
      'Locations will not be shared!';

  @override
  String get warnPoliceWaitMinZombie =>
      'Zombie start time must be at least 1 minute';

  @override
  String get lobbyZombieTitle => 'Zombies';

  @override
  String lobbyZombieRandomCount(int count) {
    return '$count picked at random at start';
  }

  @override
  String get lobbyZombieWhoLabel => 'Who will it be?';

  @override
  String get lobbyParticipantsTitle => 'Players';

  @override
  String dialogStartGamePoliceCountZombie(int count) {
    return 'Zombies: $count';
  }

  @override
  String dialogStartGamePoliceCountWanted(int count) {
    return 'Sheriffs: $count';
  }

  @override
  String dialogStartGameRobberCountZombie(int count) {
    return 'Survivors: $count';
  }

  @override
  String dialogStartGameRobberCountWanted(int count) {
    return 'Fugitive: $count';
  }

  @override
  String shareInviteMessageZombie(String inviteCode) {
    return 'You\'ve been invited to a Zombie room! Code: $inviteCode';
  }

  @override
  String shareInviteMessageWanted(String inviteCode) {
    return 'You\'ve been invited to a Wanted room! Code: $inviteCode';
  }

  @override
  String get gameRulesCopGoalPrefixZombie =>
      'The Zombies win by finding all Survivors and';

  @override
  String get gameRulesCopGoalSuffixZombie => 'infecting them,';

  @override
  String get gameRulesRobberGoalPrefixZombie => '\nand the Survivors win by';

  @override
  String get gameRulesLocationShareLine1Zombie =>
      'Both teams\' locations are shared';

  @override
  String gameRulesLocationShareLine2Zombie(int minutes) {
    return 'every $minutes min';
  }

  @override
  String get gameRulesLocationShareLine3Zombie =>
      ', and opponents appear once they\'re in your vision';

  @override
  String startRoleSentenceZombie(String role) {
    return 'You\'re a $role this round';
  }

  @override
  String get startTitlePoliceZombie => 'Find the Survivors,\ninfect them all!';

  @override
  String get startTitlePoliceAccentZombie => 'infect them all!';

  @override
  String get startTitleRobberZombie =>
      'Dodge the Zombies,\nsurvive until the end!';

  @override
  String get startTitleRobberAccentZombie => 'survive until the end!';

  @override
  String get startWaitCountdownLabelZombie => 'Zombies move out in';

  @override
  String get startWaitPoliceTitleZombie => 'The Survivors are getting away!';

  @override
  String get startWaitRobberTitleZombie => 'Get away from the Zombies!';

  @override
  String get startMissionPoliceLabelZombie => 'Zombie team mission';

  @override
  String get startMissionRobberLabelZombie => 'Survivor team mission';

  @override
  String get startMissionPoliceZombie =>
      'Find the Survivors and infect them all with QR';

  @override
  String get startMissionRobberZombie =>
      'Dodge the Zombies and survive until the game ends';

  @override
  String get startRuleQrArrestZombie => 'Scan a Survivor\'s QR to infect them';

  @override
  String startRuleRobberRevealZombie(int minutes) {
    return 'Locations are revealed every $minutes min, and Survivors appear once they\'re in your vision';
  }

  @override
  String get startRuleQrCaughtZombie =>
      'You\'re infected when a Zombie scans your QR';

  @override
  String startRuleMyRevealZombie(int minutes) {
    return 'Locations are revealed every $minutes min, and Zombies appear once they\'re in your vision';
  }

  @override
  String get startRuleWinZombie =>
      'Zombies win by infecting every Survivor, Survivors win if even one lasts until time runs out';

  @override
  String startRuleTeamRevealZombie(int minutes) {
    return 'Locations are revealed every $minutes min, and opponents appear once they\'re in your vision';
  }

  @override
  String gamePoliceStartCountdownZombie(String formatted) {
    return 'Until Zombies start: $formatted';
  }

  @override
  String gameEventArrestNoticeZombie(
    String policeNickname,
    String robberNickname,
  ) {
    return '@icon_police [$policeNickname] infected @icon_robber [$robberNickname]!';
  }

  @override
  String gameEventForcedArrestNoticeZombie(String robberNickname) {
    return '[$robberNickname] was infected for staying outside the game area too long!';
  }

  @override
  String get gameEventPoliceMoveZombie =>
      'Zombies are on the move! Survivors, run!';

  @override
  String lockScreenRemainingRobbersZombie(int count) {
    return 'Survivors left $count';
  }

  @override
  String get fieldRemainingRobbersZombie => 'Remaining Survivors';

  @override
  String get errorCannotArrestDuringWaitZombie =>
      'Zombies can infect Survivors once they head out';

  @override
  String get qrScannerWantedRobberTitleZombie => 'Scan the Survivor\'s QR code';

  @override
  String get dialogArrestConfirmTitleZombie => 'Have you infected this player?';

  @override
  String get gameMenuArrestZombie => 'Infect';

  @override
  String get gameQrDisplayMessageZombie => 'Show your QR code to the Zombie';

  @override
  String get gameEventLocationRevealZombie =>
      'Everyone\'s location is showing!';

  @override
  String gameLocationRevealCountdownZombie(String formatted) {
    return 'Until next location reveal: $formatted';
  }

  @override
  String get radioSpeakerFallbackZombie => 'A Zombie';

  @override
  String get gameOverReasonAllArrestedZombie =>
      'All Survivors have been infected!';

  @override
  String get gameOverReasonPoliceForfeitedZombie =>
      'All Zombies have left the game!';

  @override
  String get gameOverReasonRobberForfeitedZombie =>
      'The last Survivor has left the game!';

  @override
  String get labelArrestCountZombie => 'Infection count';

  @override
  String get labelMyArrestCountZombie => 'My infections';

  @override
  String get labelTeamArrestShareZombie => 'Team infection contribution';

  @override
  String get labelPoliceTeamMvpZombie => 'Zombie team MVP';

  @override
  String get labelRobberTeamMvpZombie => 'Survivor team MVP';

  @override
  String get mvpRevealPoliceSubtitleZombie => 'Top player on the Zombie team';

  @override
  String get mvpRevealRobberSubtitleZombie => 'Top player on the Survivor team';

  @override
  String get startAlarmTapeTopZombie => 'Someone\'s infected';

  @override
  String get startAlarmTapeBottomZombie => 'Everyone, take cover';

  @override
  String get radioPttLabel => 'Radio';

  @override
  String get wantedSettingRounds => 'Rounds';

  @override
  String wantedSettingRoundsValue(int count) {
    return '$count rounds';
  }

  @override
  String get wantedSettingRoundTime => 'Wanted time';

  @override
  String get wantedSettingHeadStart => 'Head start';

  @override
  String get wantedSettingRevealInterval => 'Location reveal';

  @override
  String wantedDurationSeconds(int seconds) {
    return '$seconds sec';
  }

  @override
  String wantedDurationMinutesSeconds(int minutes, int seconds) {
    return '$minutes min $seconds sec';
  }

  @override
  String wantedSettingDecrease(String label) {
    return 'Decrease $label';
  }

  @override
  String wantedSettingIncrease(String label) {
    return 'Increase $label';
  }

  @override
  String wantedSceneRound(int current, int total) {
    return 'Round $current of $total';
  }

  @override
  String get wantedSceneYou => 'You\'re the fugitive this round';

  @override
  String wantedSceneOther(String name) {
    return 'This round\'s fugitive is\n$name';
  }

  @override
  String wantedSceneCaught(String name) {
    return '$name caught the fugitive';
  }

  @override
  String get wantedSceneSurvived => 'The fugitive survived the round';

  @override
  String get wantedSceneCarried => 'The bounty carries over to this round';

  @override
  String wantedSceneBounty(int amount) {
    return 'Bounty $amount';
  }

  @override
  String get wantedGraceBanner =>
      'Scan the QR within 10 seconds to make the arrest';

  @override
  String get wantedResultRanking => 'Ranking';

  @override
  String get wantedResultBounty => 'Bounty';

  @override
  String get wantedResultRounds => 'Round results';

  @override
  String wantedResultRank(int rank) {
    return '#$rank';
  }

  @override
  String wantedResultRoundWanted(int round) {
    return 'Round $round fugitive';
  }

  @override
  String get wantedResultNoWinner => 'No one got the bounty';

  @override
  String gameLocationRevealCountdownWanted(String formatted) {
    return 'Until next Fugitive location reveal: $formatted';
  }

  @override
  String gamePoliceStartCountdownWanted(String formatted) {
    return 'Until Sheriffs start: $formatted';
  }

  @override
  String get gameEventPoliceMoveWanted =>
      'Sheriffs are on the move!  Fugitive, run!';

  @override
  String get gameEventLocationRevealWanted =>
      'The Fugitive\'s location is now revealed!';

  @override
  String get errorCannotArrestDuringWaitWanted =>
      'You can\'t arrest during the head start';

  @override
  String get qrScannerWantedRobberTitleWanted => 'Scan the Fugitive\'s QR code';

  @override
  String get errorAlreadyArrestedWanted =>
      'This Fugitive has already been arrested';

  @override
  String get gameQrDisplayMessageWanted =>
      'Please show the QR code to the Sheriff';

  @override
  String get startTitlePoliceWanted => 'Find the Fugitive,\narrest them first!';

  @override
  String get startTitlePoliceAccentWanted => 'arrest them first!';

  @override
  String get startTitleRobberWanted =>
      'Dodge the Sheriffs,\nrun until the end!';

  @override
  String get startTitleRobberAccentWanted => 'run until the end!';

  @override
  String get errorCodeRadioPoliceWaitingTimeWanted =>
      'Available after the Sheriffs move out';

  @override
  String get errorCodeOnlyPoliceCanUseRadioWanted =>
      'Only Sheriffs can use the radio';

  @override
  String get radioSpeakerFallbackWanted => 'A Sheriff';

  @override
  String pingChatFoundRobberWanted(String cell) {
    return 'Spotted the Fugitive at $cell';
  }

  @override
  String pingChatSuspectRobberWanted(String cell) {
    return 'The Fugitive may be at $cell';
  }

  @override
  String lockScreenRemainingRobbersWanted(int alive, int total) {
    return 'Fugitives left $alive/$total';
  }

  @override
  String get lockScreenRobbersLabelWanted => 'Fugitive';

  @override
  String get errorCodeOnlyPoliceCanArrestWanted => 'Only Sheriffs can arrest';

  @override
  String get errorCodeOnlyRobberCanBeArrestedWanted =>
      'Only the Fugitive can be arrested';

  @override
  String get errorCodeParticipantGameMismatchWanted =>
      'The Sheriff and Fugitive are in different games';

  @override
  String get wantedRulesRolesTitle => 'Two roles';

  @override
  String get wantedRulesOne => '1 player';

  @override
  String get wantedRulesEveryoneElse => 'Everyone else';

  @override
  String get wantedRulesFugitiveSummary =>
      'Runs first\nLasts to the end\nand keeps the bounty';

  @override
  String get wantedRulesSheriffSummary =>
      'Waits, then sets off\nScans the QR first\nand takes the bounty';

  @override
  String get wantedRulesFlowTitle => 'How a round goes';

  @override
  String get wantedRulesStep1Title => 'The Fugitive runs first';

  @override
  String get wantedRulesStep1Body => 'Sheriffs, please wait where you are';

  @override
  String get wantedRulesStep2Title => 'The Sheriffs set off';

  @override
  String get wantedRulesStep2Body =>
      'At set intervals\n*the Fugitive’s location is revealed*';

  @override
  String get wantedRulesStep3Title => 'Tag, then scan the QR';

  @override
  String get wantedRulesStep3Body =>
      '*The first one to scan* takes the bounty\nIf the Fugitive lasts, they keep it\nYou can still scan for 10 seconds after time is up';

  @override
  String get wantedRulesStep4Title => 'The next round starts right away';

  @override
  String get wantedRulesStep4Body => 'No breaks in between';

  @override
  String get wantedRulesScoreSubtitle =>
      'Every round has the same bounty unless one carries over';

  @override
  String get wantedRulesBountyLabel => 'Bounty';

  @override
  String get wantedRulesBountyValue => 'Same every round';

  @override
  String get wantedRulesTieLabel => 'On a tie';

  @override
  String get wantedRulesTieValue => 'Shared 1st place';

  @override
  String get wantedRulesZoneLabel => 'Game area';

  @override
  String get wantedRulesZoneValue => 'Shrinks in later rounds';

  @override
  String get wantedRulesZoneNote => 'The area never shrinks during a round';

  @override
  String get wantedRulesPickTitle => 'How the Fugitive is chosen';

  @override
  String get wantedRulesPickSubtitle =>
      'The next Fugitive is picked by where everyone is when the round ends';

  @override
  String get wantedRulesFirstLabel => 'First Fugitive';

  @override
  String get wantedRulesFirstValue => 'Random';

  @override
  String get wantedRulesNextLabel => 'Next Fugitive';

  @override
  String get wantedRulesNextValue => 'The most isolated player';

  @override
  String get wantedRulesSkipLabel => 'Not picked';

  @override
  String get wantedRulesSkipValue => 'Past Fugitives, disconnected players';

  @override
  String get wantedRulesPickNote =>
      'If no one is left, a past Fugitive is picked again';

  @override
  String get wantedRulesContactTitle => 'Locations and contact';

  @override
  String get wantedRulesContactSubtitle =>
      'At each reveal, the Fugitive also sees the Sheriffs';

  @override
  String get wantedRulesOpponent => 'Other side’s location';

  @override
  String get wantedRulesOnReveal => 'At reveals only';

  @override
  String get wantedRulesSheriffLocations => 'Sheriffs’ locations';

  @override
  String get wantedRulesAlways => 'Always';

  @override
  String get wantedRulesChat => 'Chat';

  @override
  String get wantedRulesNotAllowed => 'Off';

  @override
  String get wantedRulesOff => 'Off';

  @override
  String get wantedRulesOn => 'On';

  @override
  String get wantedRulesLeaveTitle => 'Leaving or disconnecting';

  @override
  String get wantedRulesLeaveGame => 'Leaving the game';

  @override
  String get wantedRulesDisconnect => 'Losing connection';

  @override
  String get wantedRulesOutOfZone => 'Leaving the area';

  @override
  String get wantedRulesMissReveal => 'Missing a reveal';

  @override
  String get wantedRulesLastRound => 'In the last round';

  @override
  String get wantedRulesFugitiveLeaveBody =>
      'Removed from the ranking, and the bounty\nis added to the next Fugitive’s';

  @override
  String get wantedRulesFugitiveDisconnectBody =>
      'Up to 30 seconds per round is fine\nBeyond that, or still offline at the end,\n*the bounty carries over* and they play on as a Sheriff';

  @override
  String get wantedRulesMissRevealBody =>
      'It happens as soon as they reconnect';

  @override
  String get wantedRulesLastRoundBody =>
      'The bounty that would carry over\ngoes to the nearest Sheriff';

  @override
  String get wantedRulesSheriffLeaveBody =>
      '*No rejoining*, and removed from the ranking';

  @override
  String get wantedRulesSheriffDisconnectBody =>
      'No penalty\nNot picked as Fugitive while offline';

  @override
  String get wantedRulesEveryone => 'Everyone';

  @override
  String get wantedRulesHostLeaveTitle => 'If the host leaves';

  @override
  String get wantedRulesHostLeaveBody => 'Someone else becomes host';

  @override
  String get wantedRulesTwoLeftTitle => 'If only two are connected';

  @override
  String get wantedRulesTwoLeftBody => 'The game ends after that round';

  @override
  String get wantedRulesHostTitle => 'What the host can set';

  @override
  String get wantedRulesHostSubtitleDefault => 'Bold values are the defaults';

  @override
  String get wantedRulesHostSubtitleRoom =>
      'Bold values are this room’s settings';

  @override
  String get wantedRulesRangePeople => '4–50 players';

  @override
  String get wantedRulesRangeRounds => '4 up to the player count';

  @override
  String get wantedRulesRangeRoundTime => '2–10 min, in 30 s steps';

  @override
  String get wantedRulesRangeHeadStart => '30 s to half the wanted time';

  @override
  String get wantedRulesRangeReveal => '30 s to a third of the wanted time';

  @override
  String get wantedRulesRadiusLabel => 'Area radius';

  @override
  String get wantedRulesRangeRadius => '100 m–1 km';

  @override
  String get wantedRulesRangeShrink => 'Circular areas only';

  @override
  String get wantedRulesNoteFirstHeadStart =>
      'The first round’s head start is at least 1 minute';

  @override
  String get wantedRulesNoteRounds =>
      'With fewer than 7 players, the default rounds equal the player count';

  @override
  String get wantedRulesNoteTotal => 'Total play time can’t exceed 60 minutes';

  @override
  String get wantedRulesConfirm => 'Got it';

  @override
  String wantedRulesFugitiveZoneBody(String interval, String time) {
    return 'A warning every $interval; $time in total in one round means *arrest*\nThe bounty carries over the same way';
  }

  @override
  String get wantedSettingsTitle => 'Details';

  @override
  String get wantedSettingRecommended => 'Recommended';

  @override
  String wantedSettingRecommendedValue(String value) {
    return 'Recommended: $value';
  }

  @override
  String get wantedSettingParticipantsHint => '4 to 50 players';

  @override
  String get wantedSettingRoundsHint => 'Up to the number of players';

  @override
  String get wantedSettingRoundTimeHint => 'Survive and the Fugitive wins';

  @override
  String get wantedSettingHeadStartHint => 'At least 1 min in round 1';

  @override
  String get wantedSettingRevealHint => 'How often you see each other';

  @override
  String get wantedSettingPickHint => 'Tap a number to choose a value';

  @override
  String get wantedSettingTotal => 'All done in';

  @override
  String wantedAboutMinutes(int minutes) {
    return 'About $minutes min';
  }

  @override
  String wantedTakesAboutMinutes(int minutes) {
    return 'Takes about $minutes min';
  }

  @override
  String wantedEstimateTitle(int rounds) {
    return 'Rankings come after $rounds rounds';
  }

  @override
  String get wantedEstimateHint => 'Catch fast and it ends sooner';

  @override
  String get wantedBountyDesc => 'Every round has the same bounty';

  @override
  String get wantedBountyValue => 'Same each round';

  @override
  String wantedRevealEvery(String time) {
    return 'Every $time';
  }

  @override
  String get wantedShrinkDesc => 'The area gets smaller in later rounds';

  @override
  String get wantedLobbyTitle => 'Who will be the first Fugitive?';

  @override
  String get wantedLobbySubtitle => 'One Fugitive, everyone else is a Sheriff!';

  @override
  String get lobbyHowToWinTitle => 'How do you win?';

  @override
  String get wantedLobbyHowToWin => 'Collect the most bounty to win';

  @override
  String get lobbyRulesLink => 'View game rules';

  @override
  String get wantedStayPut => 'Please wait where you are';

  @override
  String get errorCodeInvalidWantedTimeUnit => 'Set times in 30-second steps';

  @override
  String get errorCodeInvalidWantedHeadStartTime =>
      'The head start can be up to half of the wanted time';

  @override
  String get errorCodeInvalidWantedRevealInterval =>
      'The location reveal interval can be up to a third of the wanted time';

  @override
  String get errorCodeWantedPlayTimeExceeded =>
      'A game can last up to 60 minutes. Lower the rounds or the times';

  @override
  String get errorCodeWantedMaxParticipantsTooSmall =>
      'Wanted mode needs a player limit of at least 4';

  @override
  String get errorCodeNotEnoughWantedParticipants =>
      'Wanted mode needs at least 4 players to start';

  @override
  String wantedResultCarriedTo(String name) {
    return '$name was closest and got the bounty';
  }
}
