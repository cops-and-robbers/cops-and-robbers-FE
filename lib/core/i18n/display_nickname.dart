import '../../l10n/app_localizations.dart';

/// 서버가 탈퇴한 사용자에게 내려주는 닉네임 (BE `User.UNKNOWN_NICKNAME`).
/// 서버가 이 값을 바꾸면 번역이 조용히 멈추고 원문이 그대로 보인다.
const String _withdrawnNickname = '알수없음';

/// 화면에 그릴 닉네임. 탈퇴한 사용자만 앱 언어 문구로 바꾼다.
String displayNickname(AppLocalizations l10n, String nickname) =>
    nickname == _withdrawnNickname ? l10n.labelUnknownUser : nickname;
