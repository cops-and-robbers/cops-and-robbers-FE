import 'dart:io';

import 'package:cops_and_robbers/core/constants/text_styles.dart';
import 'package:cops_and_robbers/core/i18n/locale_brand_assets.dart';
import 'package:cops_and_robbers/core/i18n/locale_provider.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // 로고 그림이 없는 언어를 지원 목록에만 넣으면 로그인·홈 로고가 빈칸으로 뜬다
  test('brand_image_exists_when_any_supported_language_is_used', () {
    for (final locale in kSupportedLocales) {
      for (final path in [
        localizedAppLogo(locale),
        localizedAppSplash(locale),
        localizedAppLogoLockup(locale, isDarkMode: true),
        localizedAppLogoLockup(locale, isDarkMode: false),
      ]) {
        expect(File(path).existsSync(), isTrue, reason: '$locale $path');
      }
    }
  });

  // 도둑 화면 "Ladrón"의 ó만 다른 글꼴로 섞여 보이지 않아야 한다
  testWidgets(
    'robber_and_banner_text_use_pretendard_when_language_is_spanish',
    (tester) async {
      await tester.pumpWidget(
        ScreenUtilInit(
          designSize: const Size(393, 852),
          builder: (_, _) => const SizedBox.shrink(),
        ),
      );
      addTearDown(() => AppTextStyles.applyLanguage('ko'));
      List<String?> fonts() => [
        AppTextStyles.robberHeading.fontFamily,
        AppTextStyles.scoreDreamExtrabold_45.fontFamily,
      ];

      AppTextStyles.applyLanguage('es');
      expect(fonts(), ['Pretendard-SemiBold', 'Pretendard-Bold']);

      AppTextStyles.applyLanguage('ja');
      expect(fonts(), ['Moneygraphy', 'SCDream-ExtraBold']);
    },
  );
}
