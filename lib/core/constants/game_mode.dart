import '../widgets/tutorial/tutorial_script.dart';

/// 게임 모드 (서버 값: COPS_AND_ROBBERS / TAG / ZOMBIE)
enum GameMode {
  copsAndRobbers,
  hideAndSeek,
  zombie,

  /// 이 앱이 모르는 모드 — 강제 업데이트 안내용. 서버로 보내지 않는다.
  unknown;

  /// 모드 필드가 없는 구버전 서버 응답은 경찰과 도둑으로 본다.
  static GameMode fromJson(String? value) => switch (value) {
    null || 'COPS_AND_ROBBERS' => copsAndRobbers,
    'TAG' => hideAndSeek,
    'ZOMBIE' => zombie,
    _ => unknown,
  };

  String toJson() {
    assert(this != unknown, 'unknown 모드는 서버로 보내지 않는다');
    return switch (this) {
      copsAndRobbers || unknown => 'COPS_AND_ROBBERS',
      hideAndSeek => 'TAG',
      zombie => 'ZOMBIE',
    };
  }

  bool get usesJail => this == copsAndRobbers;

  /// 시작 시 서버가 팀을 정해 내려준다(좀비 모드는 방장이 정하지 않는다).
  bool get assignsTeamsAtStart => this == zombie;

  bool get allowsChat => this != zombie;

  /// 쫓는 쪽·쫓기는 쪽이 서로의 위치를 모두 본다.
  bool get revealsBothTeams => this == zombie;

  /// 쫓는 쪽(좀비)이 어두운 판을 쓴다. 다른 모드는 쫓기는 쪽(도둑)이 어둡다.
  bool get chaserIsDark => this == zombie;

  /// 잡히면 잡은 쪽으로 넘어간다(감염).
  bool get infectsOnCatch => this == zombie;

  bool isDarkFor({required bool isPolice}) => chaserIsDark == isPolice;

  /// 쫓는 쪽은 서로 위치가 드러나는 모드에서만 위치를 올린다.
  bool uploadsLocationFor({required bool isPolice}) =>
      revealsBothTeams || !isPolice;

  bool get isSupported => this != unknown;

  TutorialMode get tutorialMode => switch (this) {
    hideAndSeek => TutorialMode.tag,
    zombie => TutorialMode.zombie,
    _ => TutorialMode.classic,
  };
}
