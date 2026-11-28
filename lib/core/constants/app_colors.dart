import 'package:flutter/material.dart';

/// 앱 전역 색상 팔레트
/// App Global Color Palette
///
/// 사용법:
/// - Container(color: AppColors.white)
class AppColors {
  // Private 생성자 - 인스턴스화 방지
  // Private constructor to prevent instantiation
  AppColors._();

  // ============================================
  // 기본 색상 (Base Colors)
  // ============================================

  /// 흰색
  /// White color
  static const Color white = Color(0xFFFFFFFF);

  /// 흰색, 15% 투명도 — MVP 공개 화면 하단 안내 바(도둑, 시안 9085:21588)
  /// White with 15% opacity
  static const Color whiteAlpha15 = Color(0x26FFFFFF);

  /// 검정색
  /// Black color
  static const Color black = Color(0xFF080A0C);

  /// 순흑 #000000 — 도둑 역할 배너 띠 (시안 값, [black]은 #080A0C로 다르다)
  static const Color pureBlack = Color(0xFF000000);

  /// 완전 투명
  /// Transparent color
  static const Color transparent = Color(0x00000000);

  /// 배경 (연한 하늘색)
  /// Background color (pale sky blue)
  static const Color background = Color(0xFFF4FAFF);

  // ============================================
  // 흑백 계열 (Black Scale)
  // ============================================

  /// 검정 900
  /// Black 900
  static const Color black900 = Color(0xFF1E232A);

  /// 검정 800
  /// Black 800
  static const Color black800 = Color(0xFF333D48);

  /// 검정 700
  /// Black 700
  static const Color black700 = Color(0xFF485665);

  /// 검정 600
  /// Black 600
  static const Color black600 = Color(0xFF5D6F83);

  /// 검정 500
  /// Black 500
  static const Color black500 = Color(0xFF76899E);

  /// 검정 400
  /// Black 400
  static const Color black400 = Color(0xFF93A2B3);

  /// 검정 300
  /// Black 300
  static const Color black300 = Color(0xFFB1BCC8);

  /// 검정 300, 15% 투명도 — MVP 공개 화면 하단 안내 바(경찰, 시안 9085:21641)
  /// Black 300 with 15% opacity
  static const Color black300Alpha15 = Color(0x26B1BCC8);

  /// 검정 200
  /// Black 200
  static const Color black200 = Color(0xFFCFD6DD);

  /// 검정 100
  /// Black 100
  static const Color black100 = Color(0xFFEDF0F2);

  // ============================================
  // 슬레이트 계열 (Slate Scale)
  // 웹 디자인 레퍼런스와 동일 톤 — black 계열과 미묘하게 달라 별도 유지
  // ============================================

  /// 슬레이트 500 — SNS 글리프 색
  /// Slate 500
  static const Color slate500 = Color(0xFF64748B);

  /// 슬레이트 100 — SNS 칩 원형 배경
  /// Slate 100
  static const Color slate100 = Color(0xFFF1F5F9);

  // ============================================
  // 초록 계열 (Green Scale)
  // ============================================

  /// 초록
  /// Green color
  static const Color green = Color(0xFF38F55B);

  /// 초록 800
  /// Green 800
  static const Color green800 = Color(0xFF7AF391);

  /// 초록 500
  /// Green 500
  static const Color green500 = Color(0xFFACF8BA);

  /// 초록 100
  /// Green 100
  static const Color green100 = Color(0xFFEFFEF2);

  // ============================================
  // 파랑 계열 (Blue Scale)
  // ============================================

  /// 로고 색상
  /// Logo color
  static const Color logo = Color(0xFF4D63FF);

  /// 파랑 ver2 - 진한
  /// Blue ver2 - rich
  static const Color blueVer2Rich = Color(0xFF69B6FF);

  /// 파랑 ver2 - 기본
  /// Blue ver2 - basic
  static const Color blueVer2Basic = Color(0xFF339DFF);

  /// 파랑 ver2 - 연한
  /// Blue ver2 - vague
  static const Color blueVer2Vague = Color(0xFFC4E3FF);

  /// 파랑 ver2 - 강조
  /// Blue ver2 - strong
  static const Color blueVer2Strong = Color(0xFF2264FF);

  /// 파랑 ver2 - 50
  /// Blue ver2 - 50
  static const Color blueVer2_50 = Color(0xFFE7F4FF);

  /// 파랑 ver2 - 70
  /// Blue ver2 - 70
  static const Color blueVer2_70 = Color(0xFFD3EAFF);

  /// 파랑
  /// Blue color
  static const Color blue = Color(0xFF0088FF);

  /// 파랑 800
  /// Blue 800
  static const Color blue800 = Color(0xFF6582E1);

  /// 파랑 500
  /// Blue 500
  static const Color blue500 = Color(0xFF9FB1EC);

  /// 파랑 500, 20% 투명도
  /// Blue 500 with 20% opacity
  static const Color blue500Alpha20 = Color(0x339FB1EC);

  /// 파랑 100
  /// Blue 100
  static const Color blue100 = Color(0xFFECF0FC);

  /// 좀비 모드 좀비팀 색
  /// Zombie team color (zombie mode)
  static const Color zombie = Color(0xFF73C9A6);

  // ============================================
  // 빨강 계열 (Red Scale)
  // ============================================

  /// 빨강
  /// Red color
  static const Color red = Color(0xFFFF383C);

  /// 빨강 900
  /// Red 900
  static const Color red900 = Color(0xFFF64C4F);

  /// 빨강 800
  /// Red 800
  static const Color red800 = Color(0xFFE76062);

  /// 빨강 500
  /// Red 500
  static const Color red500 = Color(0xFFFA9C9E);

  /// 빨강 500, 20% 투명도
  /// Red 500 with 20% opacity
  static const Color red500Alpha20 = Color(0x33FA9C9E);

  /// 빨강 30% — 구역 축소로 잃은 땅 (#668). 다크 지도에서도 빨강으로 읽히는 값. 디자이너 확인 대기
  static const Color redAlpha30 = Color(0x4DFF383C);

  /// 빨강 100
  /// Red 100
  static const Color red100 = Color(0xFFFEECEC);

  // ============================================
  // 노랑 계열 (Yellow Scale)
  // ============================================

  /// 노랑
  /// Yellow color
  static const Color yellow = Color(0xFFFFCC00);
  static const Color yellowAlpha20 = Color(0x33FFCC00);

  /// 창살 오버레이 상하 암부 그라데이션 양 끝 — black 60% → 0%
  static const Color blackAlpha60 = Color(0x99080A0C);
  static const Color blackAlpha0 = Color(0x00080A0C);

  /// 노랑 900
  /// Yellow 900
  static const Color yellow900 = Color(0xFFF7F260);

  // ============================================
  // 진한 초록 계열 (Deep Green Scale)
  // ============================================

  /// 진한 초록
  /// Deep green color
  static const Color deepGreen = Color(0xFF00CE75);

  /// 진한 초록 900
  /// Deep green 900
  static const Color deepGreen900 = Color(0xFF33D890);
}
