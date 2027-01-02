import 'game_mode.dart';

/// 참가자 캐릭터 SVG 에셋 경로를 생성한다.
///
/// 반환 경로: `assets/characters/{team}/default/{state}.svg`
///
/// 에셋 폴더는 `assets/characters/{team}/{skinId}/{state}.svg` 규칙을 따르지만
/// 현재 스킨이 `default` 하나뿐이라 스킨 자리를 고정해 두었다. 스킨을 추가할 때는
/// `assets/characters/{team}/{skinId}/` 폴더를 만들어 `pubspec.yaml` 의
/// `flutter.assets:` 에 등록하고, 이 함수에 `skinId` 인자를 되살린다.
///
/// - [team]  팀 식별자. 예: `"police"`, `"robber"`
/// - [state] 상태 식별자. 기본값 `"default"` (예: `"jailed"`)
String characterAssetPath({required String team, String state = 'default'}) {
  return 'assets/characters/$team/default/$state.svg';
}

/// 잡힌 도망자(도둑 팀) 캐릭터. 술래잡기 전용 잡힘 그림이 아직 없어 두 모드 모두 철창 그림(jailed)을 쓴다.
///
/// ponytail: 잡힘 전용 에셋이 나오면 [usesJail]이 false인 쪽만 그 그림으로 바꾼다.
String caughtRobberAssetPath({required bool usesJail}) =>
    characterAssetPath(team: 'robber', state: 'jailed');

/// 게임 결과 화면 캐릭터 SVG 경로를 생성한다.
///
/// 반환 경로: `assets/characters/{team}/result/default/{result}_{part}.svg`
///
/// 폴더 규칙(`.../result/{skinId}/...`)과 스킨 추가 시 대응 방법은
/// [characterAssetPath] 문서를 따른다.
///
/// - [team]   `'police'` | `'robber'`
/// - [result] `'win'` | `'lose'`
/// - [part]   `'body'` | `'arm_left'` | `'arm_right'`
String resultCharacterAssetPath({
  required String team,
  required String result,
  required String part,
}) {
  return 'assets/characters/$team/result/default/${result}_$part.svg';
}

/// MVP 공개 화면 캐릭터 SVG 경로.
///
/// - [team] `'police'` | `'robber'`
String mvpCharacterAssetPath({required String team}) =>
    'assets/characters/$team/mvp/default/mvp.svg';

/// 게임 시작 화면(역할 배너·대기 장면) 캐릭터 SVG 경로.
///
/// 원본(`home.svg`·온보딩 그림)을 복사해 둔 시작 화면 전용 칸이다. 디자이너가
/// 시작 화면 그림만 바꿀 때 이 폴더의 파일만 갈아 끼우면 된다.
/// - [team] `'police'` | `'robber'`
String startRoleCharacterAssetPath({required String team}) =>
    'assets/characters/$team/start/default/role.svg';

/// 게임 시작 대기 장면의 달아나는 캐릭터 SVG 경로. 모드 선택 카드의 술래잡기 그림도 이것을 쓴다.
/// - [team] `'police'` | `'robber'`
String startChaseCharacterAssetPath({required String team}) =>
    'assets/characters/$team/start/default/chase.svg';

/// 대기·설명 장면 배경 PNG(393×852). 경찰은 낮, 도둑은 밤 그림.
String startWaitBackgroundAssetPath({required bool isNight}) =>
    'assets/backgrounds/start_wait/start_wait_${isNight ? 'night' : 'day'}.png';

/// MVP 공개 화면 캐릭터 뒤 원형 빛 무대 SVG 경로.
///
/// - [team] `'police'` | `'robber'`
String mvpGlowAssetPath({required String team}) =>
    'assets/backgrounds/mvp/glow_$team.svg';

/// 모드별 캐릭터 팀 식별자. 좀비 모드는 `zombie`·`survivor`, 그 외는 `police`·`robber`.
String characterTeamKey(GameMode mode, {required bool isPolice}) =>
    mode == GameMode.zombie
    ? (isPolice ? 'zombie' : 'survivor')
    : (isPolice ? 'police' : 'robber');

/// 모드에 맞는 참가자 캐릭터 경로. 좀비 모드는 그림이 시작 화면용 하나뿐이라 [state]를 무시한다.
String modeCharacterAssetPath(
  GameMode mode, {
  required bool isPolice,
  String state = 'ready',
}) {
  // 현상수배의 경찰 쪽은 모두 보안관이다
  if (mode == GameMode.wanted && isPolice) return wantedSheriffCardAssetPath;
  final team = characterTeamKey(mode, isPolice: isPolice);
  return mode == GameMode.zombie
      ? startRoleCharacterAssetPath(team: team)
      : characterAssetPath(team: team, state: state);
}

/// 현상수배 캐릭터 SVG — 규칙 화면의 수배범(두건)·보안관(돋보기), 대기방 위쪽 안내
const wantedFugitiveAssetPath =
    'assets/characters/robber/start/default/wanted_fugitive.svg';
const wantedSheriffAssetPath =
    'assets/characters/police/start/default/wanted_sheriff.svg';
/// 참가자 카드의 보안관 (돋보기·그림자 없음). 시안 화면에서 뜬 PNG를 담았다 — 원본 SVG를 받으면 덮어쓴다
const wantedSheriffCardAssetPath =
    'assets/characters/police/start/default/wanted_sheriff_card.svg';
const wantedLobbyAssetPath =
    'assets/characters/police/start/default/wanted_lobby.svg';
