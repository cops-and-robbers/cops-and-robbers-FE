import 'dart:math' as math;
import 'dart:ui';

import 'tutorial_camera.dart';
import 'tutorial_stage.dart';

/// 방 입장 튜토리얼의 게임 모드.
enum TutorialMode { classic, tag, zombie }

/// 시간과 좌표는 #663 승인 시안의 값이다. 바꾸면 시안과 함께 봐야 한다.
enum TutorialScene {
  zoneIn,
  flat,
  chase,
  showQr,
  scan,
  jail,
  rescue,
  escape,
  out,
  shrink,
  radio,
  grid,
  community,
  pick,
  friends,
  guide,
  record,
  // 좀비 모드 전용. 기존 장면 번호가 밀리지 않게 끝에 둔다
  vision,
  infect,
  draw,
  sight,
  win,
}

List<TutorialScene> tutorialScenes(TutorialMode mode) => switch (mode) {
  TutorialMode.classic => const [
    TutorialScene.zoneIn,
    TutorialScene.flat,
    TutorialScene.chase,
    TutorialScene.showQr,
    TutorialScene.scan,
    TutorialScene.jail,
    TutorialScene.rescue,
    TutorialScene.escape,
    TutorialScene.shrink,
    TutorialScene.radio,
    TutorialScene.grid,
    TutorialScene.community,
  ],
  // 술래잡기도 QR 스캔으로 잡는다. 감옥만 없어 스캔 뒤 바로 탈락(out)으로 간다.
  TutorialMode.tag => const [
    TutorialScene.zoneIn,
    TutorialScene.flat,
    TutorialScene.chase,
    TutorialScene.showQr,
    TutorialScene.scan,
    TutorialScene.out,
    TutorialScene.shrink,
    TutorialScene.radio,
    TutorialScene.grid,
    TutorialScene.community,
  ],
  // 좀비 모드: 잡히면 감옥·탈락 없이 그 자리에서 좀비가 된다. 채팅이 없어 좌표 장면도 없다.
  TutorialMode.zombie => const [
    TutorialScene.zoneIn,
    TutorialScene.draw,
    TutorialScene.vision,
    TutorialScene.sight,
    TutorialScene.chase,
    TutorialScene.showQr,
    TutorialScene.scan,
    TutorialScene.infect,
    TutorialScene.win,
    TutorialScene.shrink,
    TutorialScene.radio,
    TutorialScene.community,
  ],
};

/// 몰라도 게임은 되는 추가 기능(무전·좌표)이 시작되는 장면 번호 (#719)
///
/// 처음 볼 때는 앞의 필수 규칙을 건너뛸 수 없고, 여기부터 건너뛸 수 있다.
int tutorialFirstExtraIndex(TutorialMode mode) =>
    tutorialScenes(mode).indexOf(TutorialScene.radio);

/// 첫 실행 온보딩. 로그인 전이라 모드와 역할을 모르므로 앱이 뭔지만 보여 준다.
const List<TutorialScene> onboardingScenes = [
  TutorialScene.zoneIn,
  TutorialScene.pick,
  TutorialScene.friends,
  TutorialScene.guide,
  TutorialScene.record,
  TutorialScene.community,
];

void playScene(TutorialScene scene, TutorialStage s) {
  switch (scene) {
    case TutorialScene.zoneIn:
      s.timeline.to(s.cam, TutorialCamera.wide3dValues, 1400);
    case TutorialScene.flat:
      _flat(s);
    case TutorialScene.chase:
      _chase(s);
    case TutorialScene.showQr:
      _showQr(s);
    case TutorialScene.scan:
      _scan(s);
    case TutorialScene.jail:
      _jail(s);
    case TutorialScene.rescue:
      _rescue(s);
    case TutorialScene.escape:
      _escape(s);
    case TutorialScene.out:
      _out(s);
    case TutorialScene.shrink:
      _shrink(s, hasJail: !_isTagRun(s));
    case TutorialScene.radio:
      _radio(s);
    case TutorialScene.grid:
      _grid(s);
    case TutorialScene.community:
      _community(s);
    case TutorialScene.pick:
      _pick(s);
    case TutorialScene.friends:
      _friends(s);
    case TutorialScene.guide:
      _guide(s);
    case TutorialScene.record:
      _record(s);
    case TutorialScene.vision:
      _vision(s);
    case TutorialScene.infect:
      _infect(s);
    case TutorialScene.draw:
      _draw(s);
    case TutorialScene.sight:
      _sight(s);
    case TutorialScene.win:
      _win(s);
  }
}

/// 감옥을 지난 판인지로 모드를 가른다. 술래잡기에는 감옥 장면이 없다.
bool _isTagRun(TutorialStage s) => s.view['jail'] == 0;

void _flat(TutorialStage s) {
  final t = s.timeline;
  t.to(s.q, {'hand': 0}, 200);
  t.to(s.view, {'dim': 1}, 500);
  t.to(s.jailed, {'op': 0}, 200);
  t.to(s.caught, {'op': 0}, 200);
  t.to(s.cam, TutorialCamera.flatValues, 1100);
  t.after(1100, () {
    t.to(s.cop, {'sc': .1, 'op': 0}, 450);
    t.to(s.rob, {'sc': .1, 'op': 0}, 450);
    s.dot['x'] = -60;
    s.dot['y'] = -30;
    s.paw['x'] = s.rob['x'];
    s.paw['y'] = s.rob['y'];
    s.dot['sc'] = 0;
    s.dot['op'] = 1;
    t.after(250, () => t.to(s.dot, {'sc': 1}, 250));
    t.after(500, s.startBlink);
  });
}

/// 화면 기준 오른쪽(right)·먼 쪽(away)으로 잰 거리를 지도 좌표로 바꾼다.
/// 지도가 tutorialHeading만큼 돌아 있어 화면에서 본 자리로 배치할 때 쓴다.
({double x, double y}) _ground(double right, double away) {
  final az = tutorialHeading * math.pi / 180;
  return (
    x: right * math.cos(az) + away * math.sin(az),
    y: -right * math.sin(az) + away * math.cos(az),
  );
}

/// 위에서 내려다보는 시점(지도 중심, 배율 [scale])에서 무대 좌표가 가리키는 지도 좌표.
({double x, double y}) _flatWorld(
  double stageX,
  double stageY, {
  double scale = .72,
}) => _ground(
  (stageX - tutorialStageWidth / 2) / scale,
  (tutorialStageHeight / 2 - stageY) / scale,
);

void _place(TutorialActor actor, ({double x, double y}) at, double scale) {
  actor['x'] = at.x;
  actor['y'] = at.y;
  actor['sc'] = scale;
}

/// 좀비 모드 장면이 남긴 사람들과 바닥 표시를 치운다.
void _clearZombieProps(TutorialStage s) {
  final t = s.timeline;
  for (final actor in [...s.survivors, ...s.zombies]) {
    t.to(actor, {'op': 0}, 200);
  }
  t.to(s.view, {'veil': 0, 'hl': 0, 'sa': 0, 'pg': 0}, 250);
}

/// 뽑기·승리 장면에서 사람들이 서는 자리 (화면 기준 오른쪽, 먼 쪽).
const List<(double, double)> _crowdSpots = [
  (-125, 35),
  (-60, -45),
  (5, 45),
  (70, -40),
  (130, 30),
];
const double _crowdScale = .6;
final Map<String, double> _crowdCamera = {
  ...TutorialCamera.wide3dValues,
  'scale': 1,
};

// 좀비 모드 뽑기: 구역 안에 선 생존자들을 빠르게 훑다가 한 명이 좀비로 바뀐다.
// 서버가 무작위로 뽑는다는 것만 보여 준다. 누가 뽑히는지는 연출용으로 고정했다.
void _draw(TutorialStage s) {
  assert(_crowdSpots.length == TutorialStage.crowdSize);
  final t = s.timeline;
  const chosen = 3;
  t.to(s.cam, _crowdCamera, 800);
  for (final (i, spot) in _crowdSpots.indexed) {
    t.after(400 + i * 130, () {
      _place(s.survivors[i], _ground(spot.$1, spot.$2), .2);
      t.to(s.survivors[i], {'op': 1, 'sc': _crowdScale}, 250);
    });
  }
  // 훑는 속도가 점점 느려지다 한 명에서 멈춘다
  const hops = [0, 2, 4, 1, 3, 0, 2, 4, 1, chosen];
  var at = 1500;
  for (final (i, index) in hops.indexed) {
    t.after(at, () {
      s.view['hx'] = s.survivors[index]['x'];
      s.view['hy'] = s.survivors[index]['y'];
      s.view['hl'] = 1;
    });
    at += 100 + i * i * 3;
  }
  t.after(at + 250, () {
    final spot = _crowdSpots[chosen];
    _place(s.zombies[0], _ground(spot.$1, spot.$2), .3);
    t.to(s.survivors[chosen], {'op': 0, 'sc': _crowdScale * 1.3}, 280);
    t.to(s.zombies[0], {'op': 1, 'sc': _crowdScale * 1.3}, 280);
    t.to(s.view, {'hl': 0}, 500);
  });
  t.after(at + 530, () => t.to(s.zombies[0], {'sc': _crowdScale}, 220));
}

/// 시야 장면의 지도 배율. 좁은 시야 원이 읽히도록 가까이 본다.
const double _visionZoom = 1.5;

/// 감염이 없을 때 생존자의 시야 반지름 — 구역 반지름의 20%.
const double _narrowSight = TutorialStage.playRadius * .2;
const double _visionActorScale = .5;

// 좀비 모드 시야(생존자 입장): 위치는 주기마다 한 번 찍히고, 그중 내 시야 원 안의 상대만 보인다.
// 같은 편은 원 밖에서도 보인다. 내가 움직이면 이미 받은 자리가 원 안에 들어와 보인다.
void _vision(TutorialStage s) {
  final t = s.timeline;
  ({double x, double y}) at(double x, double y) =>
      _flatWorld(x, y, scale: _visionZoom);
  final me = at(130, 260);
  final meLater = at(255, 320);
  final mate = s.survivors[0];
  final near = s.zombies[1];
  final far = s.zombies[2];
  _clearZombieProps(s);
  t.to(s.q, {'hand': 0}, 200);
  t.to(s.cam, {...TutorialCamera.flatValues, 'scale': _visionZoom}, 1000);
  t.after(900, () {
    s.dot['x'] = me.x;
    s.dot['y'] = me.y;
    s.dot['sc'] = 0;
    s.dot['op'] = 1;
    t.to(s.dot, {'sc': 1}, 250);
  });
  // 어둠이 바깥에서 조여 와 시야 원만 남는다. 구역 밖 어둠과 겹치지 않게 그쪽은 끈다
  t.after(1400, () {
    s.view['vr'] = 420;
    t.to(s.view, {'veil': 1, 'dim': 0}, 400);
    t.to(s.view, {'vr': _narrowSight}, 800);
  });
  // 위치가 한 번 찍힌다: 같은 편은 원 밖에서도, 좀비는 원 안에 있는 쪽만 나타난다
  t.after(2500, () {
    s.view['pg'] = 0;
    t.to(s.view, {'pg': 1}, 700);
  });
  t.after(2750, () {
    _place(mate, at(300, 130), .2);
    _place(near, at(170, 225), .2);
    t.to(mate, {'op': 1, 'sc': _visionActorScale}, 250);
    t.to(near, {'op': 1, 'sc': _visionActorScale}, 250);
  });
  // 좀비는 제자리다. 내가 움직여 시야 원이 닿으면 그때 보이고, 원을 벗어난 쪽은 사라진다
  t.after(3700, () => t.to(s.dot, {'x': meLater.x, 'y': meLater.y}, 1300));
  // 내 점이 움직여 이 좀비가 시야 원(반지름 _narrowSight)을 벗어나는 순간(약 4.4초)에 사라진다
  t.after(4400, () => t.to(near, {'op': 0}, 200));
  t.after(4640, () {
    _place(far, at(300, 350), .2);
    t.to(far, {'op': 1, 'sc': _visionActorScale}, 250);
  });
}

// 좀비 모드 시야 변화: 감염이 늘수록 좀비 쪽 원(초록)은 줄고 생존자 쪽 원(파랑)은 커진다.
// 감염 0명이면 좀비가 구역 전체를, 생존자는 20%를 본다. 절반이 감염되면 반대가 된다.
void _sight(TutorialStage s) {
  final t = s.timeline;
  const steps = 3;
  const wide = TutorialStage.playRadius;
  final zombieAt = _flatWorld(150, 268);
  final survivorAt = _flatWorld(245, 268);
  _clearZombieProps(s);
  t.to(s.dot, {'op': 0}, 200);
  t.to(s.view, {'dim': 1}, 400);
  t.to(s.cam, TutorialCamera.flatValues, 900);
  t.after(900, () {
    _place(s.zombies[0], zombieAt, .2);
    _place(s.survivors[0], survivorAt, .2);
    t.to(s.zombies[0], {'op': 1, 'sc': _visionActorScale}, 250);
    t.to(s.survivors[0], {'op': 1, 'sc': _visionActorScale}, 250);
    s.view['zx'] = zombieAt.x;
    s.view['zy'] = zombieAt.y;
    s.view['sx'] = survivorAt.x;
    s.view['sy'] = survivorAt.y;
    s.view['zr'] = wide;
    s.view['sr'] = _narrowSight;
    t.to(s.view, {'sa': 1}, 300);
  });
  // 감염된 사람이 하나씩 늘 때마다 두 원이 한 단계씩 바뀐다
  for (var i = 1; i <= steps; i++) {
    final f = i / steps;
    t.after(900 + i * 750, () {
      _place(s.zombies[i], _flatWorld(116.5 + i * 40, 58), .1);
      t.to(s.zombies[i], {'op': 1, 'sc': .34}, 250);
      t.to(s.view, {
        'zr': wide + (_narrowSight - wide) * f,
        'sr': _narrowSight + (wide - _narrowSight) * f,
      }, 550);
    });
  }
}

// 좀비 모드 승패: 좀비 여럿 사이에 끝까지 남은 생존자 하나. 뽑기 장면과 같은 자리에 선다.
void _win(TutorialStage s) {
  final t = s.timeline;
  const last = 2;
  final survivor = s.survivors[0];
  _clearZombieProps(s);
  t.to(s.caught, {'op': 0}, 200);
  t.to(s.outed, {'op': 0}, 200);
  t.to(s.view, {'dim': 1}, 400);
  t.to(s.cam, _crowdCamera, 900);
  var zombie = 0;
  for (final (i, spot) in _crowdSpots.indexed) {
    final actor = i == last ? survivor : s.zombies[zombie++];
    t.after(500 + i * 150, () {
      _place(actor, _ground(spot.$1, spot.$2), .2);
      t.to(actor, {'op': 1, 'sc': _crowdScale}, 250);
    });
  }
  t.after(1500, () {
    s.view['hx'] = survivor['x'];
    s.view['hy'] = survivor['y'];
    t.to(s.view, {'hl': 1}, 300);
  });
  // 살아남은 생존자가 두 번 폴짝 뛴다
  for (final hop in const [1700, 2150]) {
    t.after(hop, () => t.to(survivor, {'sc': _crowdScale * 1.25}, 150));
    t.after(hop + 150, () => t.to(survivor, {'sc': _crowdScale}, 200));
  }
}

// 1인칭: 내가 쫓는 쪽이라 내 그림은 보이지 않고, 달아나는 쪽이 점점 가까워진다.
void _chase(TutorialStage s) {
  final t = s.timeline;
  s.stopBlink();
  t.to(s.paw, {'op': 0}, 200);
  t.to(s.dot, {'op': 0}, 200);
  // 좀비 모드: 앞 장면의 표시를 치우고, 쫓는 쪽(좀비) 차례라 화면을 어둡게 한다
  if (s.zombie) {
    _clearZombieProps(s);
    s.setTheme(true, 196, 240);
  }
  s.cop['op'] = 0;
  s.rob['x'] = -24;
  s.rob['y'] = 55;
  s.rob['sc'] = .3;
  t.to(s.rob, {'op': 1, 'sc': .85}, 500);
  t.to(s.view, {'dim': 0}, 800);
  s.q['hy'] = 240;
  s.q['hs'] = 1;
  t.to(s.q, {'hand': 1}, 300);
  t.to(s.q, {'hy': 0}, 1100);
  // 회전 없이 내려가기만 한다. 카메라 자리까지 구역(반경 250) 안이다.
  t.to(s.cam, {
    'tilt': 80,
    'az': tutorialHeading,
    'persp': 200,
    'scale': 2,
    'cx': 12,
    'cy': -27,
    'oy': .62,
  }, 850);
  t.after(850, () {
    t.to(s.run, {'v': 1}, 300);
    t.to(s.cam, {'cx': -84, 'cy': 190, 'persp': 170}, 1300);
    t.to(s.rob, {'x': -77, 'y': 174, 'sc': 2.3}, 1300);
  });
  t.after(2150, () {
    t.to(s.run, {'v': 0}, 150);
    s.run['sh'] = 1;
    t.to(s.run, {'sh': 0}, 300);
    t.to(s.rob, {'sc': 2.6}, 120);
    // 술래잡기·좀비 모드는 터치가 아니라 스캔(arrest)에서 잡히므로 터치 말풍선이 없다
    if (!s.tag && !s.zombie) s.say(TutorialCallout.touch, 650);
  });
  t.after(2270, () => t.to(s.rob, {'sc': 2.3}, 160));
}

// 도둑 차례: 실제 플로팅 메뉴처럼 + → 내 QR을 눌러 QR을 꺼낸다.
void _showQr(TutorialStage s) {
  final t = s.timeline;
  final at = s.cameraFrame().project(s.rob['x'], s.rob['y']);
  s.scanned = false;
  s.targetCaught = false;
  s.holdSeconds = 0;
  s.qrGoalX = 196;
  s.qrX = 196;
  s.qrGoalY = 230;
  s.qrY = 230;
  t.to(s.q, {'hand': 0}, 200);
  // 내 QR을 보여 주는 쪽 차례. 좀비 모드는 생존자가 밝은 화면이다
  s.setTheme(!s.zombie, at.x, at.y - 40);
  t.to(s.cop, {'op': 0}, 200);
  t.to(s.rob, {'op': 0}, 300);
  t.to(s.cam, {
    'tilt': 76,
    'az': tutorialHeading,
    'persp': 260,
    'scale': 1.7,
    'cx': s.rob['x'],
    'cy': s.rob['y'],
    'oy': .62,
  }, 800);
  // 실제 메뉴처럼 + 버튼이 먼저 나오고, 눌리면 어두워지며 항목이 펼쳐지고 X로 돌아간다
  t.after(500, () => t.to(s.q, {'fab': 1}, 150));
  t.after(800, () => t.to(s.q, {'item': 1, 'bar': 1, 'fabOpen': 1}, 300));
  t.after(1400, () {
    t.to(s.q, {'myQrPress': 1}, 90);
    t.after(130, () => t.to(s.q, {'myQrPress': 0}, 170));
  });
  t.after(1650, () {
    t.to(s.q, {'item': 0, 'fab': 0}, 250);
    // 밝은 화면에서는 메뉴의 어두운 막이 남으면 지도가 탁해 보인다
    if (s.zombie) t.to(s.q, {'bar': 0}, 250);
    s.qrY = 380;
    s.qrGoalY = 380;
    s.qrX = 196;
    s.qrGoalX = 196;
    t.to(s.q, {'tg': 1}, 400);
    t.to(s.q, {'qy': 230}, 1000);
  });
}

// 경찰 차례: 들고 있던 폰이 올라와 카메라 틀이 되고, 폰을 움직여 QR을 찍는다.
void _scan(TutorialStage s) {
  final t = s.timeline;
  // 찍는 쪽 차례. 좀비 모드는 좀비가 어두운 화면이다
  s.setTheme(s.zombie, 60, 420);
  t.to(s.q, {'bar': 0}, 300);
  s.q['tg'] = 1;
  s.q['hs'] = 1;
  s.q['hand'] = 1;
  s.q['hy'] = 240;
  t.to(s.q, {'hy': 0}, 800);
  t.after(250, () {
    s.qrGoalX = 305;
    s.qrGoalY = 395;
  });
  t.after(900, () => t.to(s.q, {'hs': 3.4, 'hand': 0}, 700));
  t.after(1250, () => t.to(s.q, {'fr': 1, 'tilt': 1}, 350));
  t.after(1600, s.startScanning);
}

void _jail(TutorialStage s) {
  const jx = TutorialStage.jailX;
  const jy = TutorialStage.jailY;
  final t = s.timeline;
  t.to(s.q, {'hand': 0}, 200);
  t.to(s.view, {'dim': 1}, 500);
  t.to(s.caught, {'op': 0}, 200);
  s.jailed['x'] = jx;
  s.jailed['y'] = jy;
  s.stopBlink();
  t.to(s.paw, {'op': 0}, 200);
  t.to(s.dot, {'op': 0}, 200);
  t.to(s.cam, {
    'tilt': 0,
    'az': tutorialHeading,
    'persp': 1100,
    'scale': 2.1,
    'cx': jx,
    'cy': jy,
    'oy': .5,
  }, 900);
  t.to(s.view, {'jail': 1}, 700);
  t.to(s.dot, {'x': jx - 62, 'y': jy - 20}, 1100);
  t.to(s.rob, {'op': 0}, 150);
  // 감옥 밖에서 경찰이 달려와 붙잡고, 잡힌 도둑이 걸어 들어와 갇힌다
  t.after(500, () {
    s.rob['x'] = jx + 62;
    s.rob['y'] = jy - 62;
    s.rob['sc'] = .6;
    t.to(s.rob, {'op': 1, 'sc': 1}, 300);
    s.cop['x'] = jx - 50;
    s.cop['y'] = jy - 95;
    s.cop['sc'] = 1;
    t.to(s.cop, {'op': 1}, 200);
    t.to(s.cop, {'x': jx + 18, 'y': jy - 72}, 800);
  });
  t.after(1300, () => t.to(s.rob, {'sc': 1.15}, 120));
  t.after(1420, () => t.to(s.rob, {'sc': 1}, 160));
  t.after(1500, () {
    final at = s.cameraFrame().project(s.rob['x'], s.rob['y']);
    s.setTheme(true, at.x, at.y - 40);
    s.caught['x'] = s.rob['x'];
    s.caught['y'] = s.rob['y'];
    s.caught['sc'] = 1;
    t.to(s.rob, {'op': 0}, 120);
    t.to(s.caught, {'op': 1}, 120);
    t.to(s.caught, {'x': jx, 'y': jy}, 1100);
    s.view['trA'] = 1;
    s.view['tr'] = 0;
    t.to(s.view, {'tr': 1}, 1100);
  });
  t.after(2650, () {
    s.jailed['sc'] = .8;
    t.to(s.caught, {'op': 0}, 150);
    t.to(s.jailed, {'op': 1, 'sc': 1}, 300);
    s.view['pul'] = 1;
    t.to(s.view, {'pul': 0}, 450);
    t.to(s.view, {'trA': 0}, 350);
    t.to(s.cop, {'op': 0}, 300);
  });
}

// 동료의 터치는 현장 규칙이다. 앱이 판정하지 않는다(LSN-0096).
void _rescue(TutorialStage s) {
  const jx = TutorialStage.jailX;
  const jy = TutorialStage.jailY;
  final t = s.timeline;
  s.ally['x'] = jx - 95;
  s.ally['y'] = jy - 60;
  s.ally['sc'] = 1;
  t.to(s.ally, {'op': 1}, 250);
  t.to(s.cop, {'op': 0}, 150);
  t.after(150, () => t.to(s.ally, {'x': jx - 38, 'y': jy - 14}, 900));
  t.after(1050, () {
    final at = s.cameraFrame().project(jx - 14, jy - 14);
    s.q['rx'] = at.x - 28;
    s.q['ry'] = at.y - 28;
    s.q['rip'] = .9;
    t.to(s.q, {'rip': 0}, 450);
    s.view['pul'] = 1;
    t.to(s.view, {'pul': 0}, 450);
    t.to(s.jailed, {'sc': 1.12}, 120);
  });
  t.after(1170, () => t.to(s.jailed, {'sc': 1}, 140));
  t.after(1500, () {
    t.to(s.jailed, {'op': 0}, 200);
    s.rob['x'] = jx;
    s.rob['y'] = jy;
    s.rob['sc'] = .8;
    t.to(s.rob, {'op': 1, 'sc': 1}, 250);
  });
}

void _escape(TutorialStage s) {
  final t = s.timeline;
  t.to(s.ally, {'op': 0}, 300);
  t.to(s.cop, {'op': 0}, 200);
  t.to(s.view, {'dim': 1}, 500);
  t.to(s.cam, {
    ...TutorialCamera.flatValues,
    'scale': 1.7,
    'cx': TutorialStage.jailX,
    'cy': TutorialStage.jailY,
  }, 900);
  t.to(s.dot, {'op': 1}, 300);
  s.escaping = true;
  s.escape['p'] = 0;
  t.after(200, () => t.to(s.escape, {'p': 1}, 1500));
}

// 술래잡기: 잡는 장면은 스캔(scan)에서 이미 끝났다. 여기서는 감옥 없이 그 자리에서
// 탈락(관전)으로 바뀌는 결과만 보여 주고, 다시 잡는 연출은 하지 않는다.
void _out(TutorialStage s) {
  final t = s.timeline;
  _focusCaught(s);
  t.after(1700, () {
    s.outed['x'] = s.caught['x'];
    s.outed['y'] = s.caught['y'];
    s.outed['sc'] = 1;
    t.to(s.caught, {'op': 0}, 300);
    t.to(s.outed, {'op': 1}, 300);
  });
  t.after(2050, () => t.to(s.outed, {'sc': .82}, 450));
}

// 좀비 모드: 잡힌 생존자가 감옥·탈락 없이 그 자리에서 좀비로 바뀐다.
// 좀비 그림은 탈락 그림 자리(outed)를 빌려 쓴다. 좀비 모드에는 탈락이 없다.
void _infect(TutorialStage s) {
  final t = s.timeline;
  _focusCaught(s);
  t.after(1700, () {
    s.outed['x'] = s.caught['x'];
    s.outed['y'] = s.caught['y'];
    s.outed['sc'] = .5;
    // 생존자가 부풀며 사라지고 그 안에서 좀비가 튀어나온다
    t.to(s.caught, {'op': 0, 'sc': 1.3}, 280);
    t.to(s.outed, {'op': 1, 'sc': 1.25}, 280);
  });
  t.after(1980, () => t.to(s.outed, {'sc': 1}, 220));
}

/// 잡힌 사람 자리로 카메라를 옮기고 화면을 다크로 바꾼다. 탈락·감염 장면이 함께 쓴다.
void _focusCaught(TutorialStage s) {
  final t = s.timeline;
  final x = s.rob['x'];
  final y = s.rob['y'];
  t.to(s.q, {'hand': 0}, 200);
  t.to(s.view, {'dim': 1}, 500);
  t.to(s.rob, {'op': 0}, 150);
  t.to(s.cop, {'op': 0}, 200);
  s.stopBlink();
  t.to(s.paw, {'op': 0}, 200);
  t.to(s.dot, {'op': 0}, 200);
  // 스캔을 건너뛴 경우에도 잡힌 모습이 보이도록 도망자 자리에 둔다
  s.caught['x'] = x;
  s.caught['y'] = y;
  s.caught['sc'] = 1;
  t.to(s.caught, {'op': 1}, 200);
  t.to(s.cam, {
    'tilt': 0,
    'az': tutorialHeading,
    'persp': 1100,
    'scale': 2.1,
    'cx': x,
    'cy': y,
    'oy': .5,
  }, 900);
  t.after(950, () {
    final at = s.cameraFrame().project(x, y);
    s.setTheme(true, at.x, at.y - 40);
  });
}

void _shrink(TutorialStage s, {required bool hasJail}) {
  final t = s.timeline;
  t.to(s.caught, {'op': 0}, 200);
  // 좀비 모드는 감염된 뒤(좀비 입장)라 어두운 화면을 이어 간다
  s.setTheme(s.zombie, 196, 240);
  if (s.zombie) _clearZombieProps(s);
  s.stopBlink();
  t.to(s.paw, {'op': 0}, 200);
  t.to(s.dot, {'op': 0}, 200);
  t.to(s.rob, {'op': 0}, 200);
  t.to(s.outed, {'op': 0}, 200);
  t.to(s.view, {'dim': 1, 'jail': hasJail ? 1 : 0}, 400);
  t.to(s.cam, TutorialCamera.wide3dValues, 900);
  final endPlay = hasJail ? 120.0 : 140.0;
  final endX = hasJail ? TutorialStage.jailX : 0.0;
  final endY = hasJail ? TutorialStage.jailY : 0.0;
  t.after(250, () {
    s.rob['x'] = 215;
    s.rob['y'] = -120;
    s.rob['sc'] = .8;
    t.to(s.rob, {'op': 1}, 300);
  });
  // 구역 축소(#668)의 4단계: 다음 경계를 점선으로 보여 준 뒤 그 자리로 줄어든다
  for (var i = 1; i <= 4; i++) {
    final f = i / 4;
    final play =
        TutorialStage.playRadius + (endPlay - TutorialStage.playRadius) * f;
    final px = endX * f;
    final py = endY * f;
    final begin = 650 + (i - 1) * 430;
    t.after(begin, () {
      s.view['nr'] = play;
      s.view['nx'] = px;
      s.view['ny'] = py;
      t.to(s.view, {'na': 1}, 120);
    });
    t.after(begin + 260, () {
      t.to(s.view, {'play': play, 'px': px, 'py': py}, 140);
      if (i == 4) t.to(s.view, {'na': 0}, 140);
    });
  }
  for (final warnAt in const [2500, 2950]) {
    t.after(warnAt, () {
      s.view['wa'] = 1;
      t.to(s.view, {'wa': 0}, 520);
    });
  }
  t.after(3400, () {
    // 좀비 모드는 구역 밖 생존자가 잡힌 자세 대신 좀비로 바뀐다
    final turned = s.zombie ? s.outed : s.caught;
    turned['x'] = s.rob['x'];
    turned['y'] = s.rob['y'];
    turned['sc'] = .8;
    t.to(s.rob, {'op': 0}, 150);
    t.to(turned, {'op': 1}, 150);
  });
}

// 경찰 무전: 축소된 구역을 위에서 내려다보며, 무전 버튼을 누르는 동안 말하고
// 동료가 먼저 말하면 "OO 무전 중"이 뜨고 내 버튼이 잠긴다. 게임 화면의 무전과 같은 모습이다.
void _radio(TutorialStage s) {
  final t = s.timeline;
  final px = s.view['px'];
  final py = s.view['py'];
  s.setTheme(s.zombie, 196, 240);
  t.to(s.caught, {'op': 0}, 200);
  t.to(s.rob, {'op': 0}, 200);
  t.to(s.outed, {'op': 0}, 200);
  // 감옥 원이 구역 한가운데를 가려 좌표 칸이 안 보인다. 이 두 장면에서는 뺀다
  t.to(s.view, {'jail': 0, 'dim': 1}, 400);
  t.to(s.cam, {
    ...TutorialCamera.flatValues,
    'cx': px,
    'cy': py,
    // 줄어든 구역이 무대 폭의 절반쯤 되도록 키운다
    'scale': 100 / s.view['play'],
  }, 900);
  s.dot['x'] = px - s.view['play'] * .45;
  s.dot['y'] = py;
  s.dot['sc'] = 1;
  t.to(s.dot, {'op': 1}, 300);
  t.after(900, () => t.to(s.q, {'radio': 1}, 250));
  t.after(1300, () => t.to(s.q, {'ptt': 1}, 90));
  t.after(2500, () => t.to(s.q, {'ptt': 0}, 150));
  t.after(2900, () => t.to(s.q, {'pill': 1, 'lock': 1}, 250));
}

// 좌표: QR 체포 장면처럼 + 메뉴를 열어 좌표를 켜고, 칸을 길게 눌러 발견 핑을 찍으면
// 칸 이름이 팀 채팅으로도 간다(DEC-0100).
void _grid(TutorialStage s) {
  final t = s.timeline;
  t.to(s.q, {'fab': 1}, 150);
  t.after(400, () => t.to(s.q, {'gmenu': 1, 'bar': 1, 'fabOpen': 1}, 300));
  t.after(1000, () {
    t.to(s.q, {'gpress': 1}, 90);
    t.after(130, () => t.to(s.q, {'gpress': 0}, 170));
  });
  t.after(1300, () {
    t.to(s.q, {'gmenu': 0, 'bar': 0, 'fabOpen': 0}, 250);
    t.to(s.view, {'grid': 1}, 400);
  });
  // 길게 누른 자리에 물결이 퍼지고 핑 카드가 뜬다
  t.after(2000, () {
    final at = tutorialPingPoint(s);
    s.q['rx'] = at.dx - 28;
    s.q['ry'] = at.dy - 28;
    s.q['rip'] = .9;
    t.to(s.q, {'rip': 0}, 500);
  });
  t.after(2400, () => t.to(s.q, {'pcard': 1}, 200));
  t.after(3300, () {
    t.to(s.q, {'pcard': 0}, 150);
    t.to(s.q, {'ping': 1}, 200);
    t.to(s.q, {'chat': 1}, 250);
  });
}

/// 좌표 장면에서 길게 누르는 자리 — 가운데 칸(C3)의 아래쪽이라 칸 이름을 가리지 않는다.
Offset tutorialPingPoint(TutorialStage s) {
  final c = s.cameraFrame().project(s.view['px'], s.view['py']);
  return Offset(c.x, c.y + 14);
}

// 구역 원을 그대로 이어 쓴다: 원 안이 희게 차며 화면 밖까지 커지고 그 위로 그림이 올라온다.
// 문구는 그림이 다 올라온 뒤에 보여 준다.
void _community(TutorialStage s) {
  final t = s.timeline;
  s.view['copy'] = 0;
  // 마지막 그림은 밝은 화면용이다
  if (s.zombie) s.setTheme(false, 196, 240);
  t.after(1400, () => t.to(s.view, {'copy': 1}, 250));
  t.to(s.view, {'ra': 0}, 200);
  t.to(s.caught, {'op': 0}, 200);
  t.to(s.dot, {'op': 0}, 200);
  t.to(s.rob, {'op': 0}, 200);
  t.to(s.outed, {'op': 0}, 200);
  t.to(s.view, {'jail': 0}, 200);
  t.to(s.view, {'white': 1}, 250);
  // 지도는 그대로 두고 원만 키운다. 커질수록 먼 쪽 선이 지평선에 붙으므로 넉넉히 키운다
  t.after(150, () => t.to(s.view, {'play': 1700}, 1100));
  t.after(950, () {
    s.art['sc'] = .8;
    t.to(s.art, {'op': 1, 'sc': 1}, 450);
  });
}

void _pick(TutorialStage s) {
  final t = s.timeline;
  t.to(s.cam, TutorialCamera.flatValues, 1000);
  t.to(s.view, {'play': 50}, 900);
  t.after(1000, () => t.to(s.view, {'play': TutorialStage.playRadius}, 1300));
}

// 실제 초대코드 창을 띄우고 프로필이 하나씩 들어온다.
void _friends(TutorialStage s) {
  final t = s.timeline;
  t.to(s.q, {'bar': 1}, 300);
  t.after(200, () => t.to(s.q, {'inv': 1}, 300));
  t.after(900, () => t.to(s.q, {'a1': 1}, 250));
  t.after(1250, () => t.to(s.q, {'a2': 1}, 250));
  t.after(1600, () => t.to(s.q, {'a3': 1}, 250));
}

// 실제 게임처럼 시간이 흐르고, 구역을 벗어나면 이탈 배너가 뜬다.
void _guide(TutorialStage s) {
  final t = s.timeline;
  s.dot['x'] = -30;
  s.dot['y'] = 40;
  s.dot['sc'] = 0;
  s.dot['op'] = 1;
  t.to(s.dot, {'sc': 1}, 250);
  s.q['sec'] = 1500;
  t.to(s.q, {'tm': 1}, 300);
  t.to(s.q, {'sec': 1496}, 4000);
  t.after(300, () => t.to(s.dot, {'x': 264, 'y': -101}, 1500));
  t.after(1450, () => t.to(s.q, {'zb': 1}, 200));
  t.after(2600, () => t.to(s.dot, {'x': 85, 'y': 30}, 1300));
  t.after(3300, () => t.to(s.q, {'zb': 0}, 250));
}

void _record(TutorialStage s) {
  final t = s.timeline;
  t.to(s.q, {'tm': 0, 'zb': 0}, 200);
  s.view['ra'] = 1;
  s.view['rt'] = 0;
  t.to(s.view, {'rt': 1}, 2600);
}
