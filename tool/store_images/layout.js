// 좌표는 피그마 「스토어 이미지」 섹션(node 5592:11537)의 픽셀 값이다. 디자인이 바뀌면 여기만 고친다.
const BLUE = '#4D63FF', DEEP = '#001CE3';
const glow = (edge) => `radial-gradient(closest-side, rgba(186,194,255,.4), ${edge})`;
const fade = `linear-gradient(180deg, ${BLUE}, ${DEEP})`;
const slant = `linear-gradient(215deg, ${BLUE} 42%, ${DEEP})`;

// ['box', x, y, w, h, 배경, 투명도] · ['img', 이름, x, y, 너비] · ['phones'] · ['hero'] · ['title'] · ['screen', 테두리, 배율]
// 장수 한도: Play 8장, App Store 10장. 그래서 android에는 lobby와 chat이 없다. 바꾸려면 frames의 줄을 옮긴다.
window.LAYOUT = {
  android: {
    size: [2160, 3840], gap: 128,
    hero: { x: 172, y: 245, size: 180, sub: 80, subGap: 59, max: 1838, maxH: 735 },
    pill: { y: 218, h: 103, size: 76, pad: 130 },
    title: { y: 384, size: 148.7, max: 1800, maxH: 485 },
    screen: { x: 271, y: 928, w: 1617, h: 3506, radius: 212, ring: 38.6 },
    phones: { splash: [1066, 995, 1300], map: [1841.8, 1725.3, 1471.9] },
    frames: [
      ['01', 'hero', [['box', 0, 1517, 2160, 2323, fade], ['img', 'hero-pin', 277, 1270, 1216], ['box', 769, 1920, 1463, 1787, glow('rgba(143,156,255,0)'), .5], ['hero'], ['phones'], ['img', 'hero-thief', -25, 2653, 1767]]],
      ['02', 'hero', [['box', 0, 407, 2160, 3433, slant], ['box', -176, 2951, 966, 966, glow('rgba(7,34,230,0)'), .7], ['box', -449, 1650, 1718, 1718, glow('rgba(143,156,255,0)')], ['img', 'hero-light', 697, 2904, 1144], ['img', 'hero-police', 813, 434, 1884], ['phones']]],
      ['03', 'modes', [['box', 0, 1517, 2160, 2323, fade], ['img', 'lobby-light', 1428, 1028, 1144], ['img', 'hero-thief', -900, 2500, 1767], ['title'], ['screen']]],
      ['04', 'rules', [['box', 0, 1517, 2160, 2323, fade], ['img', 'hero-pin', -600, 1468, 1216], ['img', 'hero-thief', 1297, 2587, 1767], ['title'], ['screen']]],
      ['05', 'radio', [['box', 0, 1517, 2160, 2323, fade], ['img', 'hero-police', 1236, 2376, 1657], ['title'], ['screen', 'light', .88]]],
      ['06', 'teamchat', [['box', 0, 1517, 2160, 2323, fade], ['img', 'hero-light', -450, 1108, 1144], ['title'], ['screen', 'dark']]],
      ['07', 'location', [['box', 0, 1517, 2160, 2323, fade], ['img', 'location-pin', 1656, 2440, 836], ['title'], ['screen', 'dark']]],
      ['08', 'qr', [['box', 0, 1517, 2160, 2323, fade], ['img', 'hero-thief', -636, 2248, 1767], ['title'], ['screen', 'dark']]],
    ],
  },
  ios: {
    size: [1320, 2868], gap: 40,
    // max를 좁혀 긴 제목이 1번과 2번 사이 틈에 걸리지 않게 한다
    hero: { x: 130, y: 145, size: 118, sub: 53, subGap: 39, max: 1140, maxH: 515 },
    pill: { y: 193, h: 77, size: 57, pad: 97 },
    title: { y: 306, size: 98, max: 1180, maxH: 330 },
    screen: { x: 114.4, y: 690, w: 1090.6, h: 2364.4, radius: 143, ring: 26 },
    phones: { splash: [572, 662, 963.6], map: [1147, 1203.3, 1091] },
    frames: [
      ['01', 'hero', [['box', 0, 1434, 1320, 1434, fade], ['img', 'hero-pin', 168, 769, 736], ['box', 475, 1224, 886, 1082, glow('rgba(143,156,255,0)'), .5], ['hero'], ['phones'], ['img', 'hero-thief', -10, 2038, 1172]]],
      ['02', 'hero', [['box', 0, 825, 1320, 2043, slant], ['box', -103, 1730, 567, 567, glow('rgba(7,34,230,0)'), .7], ['box', -103, 1056, 1008, 1008, glow('rgba(143,156,255,0)')], ['img', 'hero-light', 544, 2215, 593], ['img', 'hero-police', 446, 677, 1146], ['phones']]],
      ['03', 'modes', [['box', 0, 1132, 1320, 1736, fade], ['img', 'lobby-light', 1030, 857, 854], ['img', 'hero-thief', -640, 1880, 1319], ['title'], ['screen']]],
      ['04', 'rules', [['box', 0, 1132, 1320, 1736, fade], ['img', 'hero-pin', -449, 1095, 908], ['img', 'hero-thief', 805, 1906, 1319], ['title'], ['screen']]],
      ['05', 'lobby', [['box', 0, 1132, 1320, 1736, fade], ['img', 'lobby-light', 1030, 857, 854], ['screen'], ['title']]],
      ['06', 'radio', [['box', 0, 1132, 1320, 1736, fade], ['img', 'hero-police', 620, 1706, 1237], ['title'], ['screen']]],
      ['07', 'chat', [['box', 0, 1132, 1320, 1736, fade], ['img', 'hero-police', -520, 1706, 1237], ['title'], ['screen']]],
      ['08', 'teamchat', [['box', 0, 1132, 1320, 1736, fade], ['img', 'hero-light', -319, 892, 854], ['title'], ['screen', 'dark']]],
      ['09', 'location', [['box', 0, 1132, 1320, 1736, fade], ['img', 'location-pin', 944, 1498, 624], ['title'], ['screen', 'dark']]],
      ['10', 'qr', [['box', 0, 1132, 1320, 1736, fade], ['img', 'hero-thief', -473, 1677, 1319], ['title'], ['screen', 'dark']]],
    ],
  },
};
