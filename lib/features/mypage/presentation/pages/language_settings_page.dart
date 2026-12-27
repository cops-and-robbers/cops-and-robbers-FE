import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/spacing_and_radius.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../../core/i18n/locale_provider.dart';
import '../../../../core/services/app_icon/startup_app_icon.dart';
import '../../../../core/widgets/navigation/app_top_bar.dart';
import '../../../../core/widgets/dividers/solid_divider.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../user/domain/repositories/user_repository.dart';
import '../../../user/presentation/providers/user_provider.dart';

/// 언어 설정 페이지 (설정 내부)
///
/// 5개 옵션 (시스템 따름 / 한국어 / English / 日本語 / Español) 중 하나를 선택하면
/// 즉시 적용되고 [PreviousButton]으로 페이지를 나간다.
/// `AgreementSettingsPage`와 동일한 AppBar 스타일로 설정 UI 일관성을 유지한다.
///
/// **즉시 적용 패턴**: 저장 버튼 없이 옵션 탭 → `notifier.setLocale()` 호출
/// → `appLocaleProvider` 갱신 → `_LocalizedApp`(main.dart)이 watch 중이므로
/// `MaterialApp` 통째로 재구성되어 페이지 내 텍스트도 즉시 새 언어로 갱신된다.
class LanguageSettingsPage extends ConsumerWidget {
  const LanguageSettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final localeState = ref.watch(appLocaleProvider);
    final notifier = ref.read(appLocaleProvider.notifier);
    // 언어가 바뀌면 화면이 다시 만들어지므로, 비동기 작업 뒤에 ref 를 쓰지 않도록 미리 읽는다.
    final userRepository = ref.read(userRepositoryProvider);
    final isFollowingSystem = localeState.isFollowingSystem;
    final currentCode = localeState.locale.languageCode;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppTopBar(
        title: l10n.settingsLanguagePageTitle,
        onBack: () => Navigator.of(context).pop(),
      ),
      body: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _LanguageOptionTile(
              label: l10n.settingsLanguageOptionSystem,
              selected: isFollowingSystem,
              onTap: () => _followSystemAndApplyIcon(notifier, userRepository),
            ),
            _buildItemDivider(),
            _LanguageOptionTile(
              label: l10n.settingsLanguageOptionKorean,
              selected: !isFollowingSystem && currentCode == 'ko',
              onTap: () => _setLocaleAndApplyIcon(
                notifier,
                userRepository,
                const Locale('ko'),
              ),
            ),
            _buildItemDivider(),
            _LanguageOptionTile(
              label: l10n.settingsLanguageOptionEnglish,
              selected: !isFollowingSystem && currentCode == 'en',
              onTap: () => _setLocaleAndApplyIcon(
                notifier,
                userRepository,
                const Locale('en'),
              ),
            ),
            _buildItemDivider(),
            _LanguageOptionTile(
              label: l10n.settingsLanguageOptionJapanese,
              selected: !isFollowingSystem && currentCode == 'ja',
              onTap: () => _setLocaleAndApplyIcon(
                notifier,
                userRepository,
                const Locale('ja'),
              ),
            ),
            _buildItemDivider(),
            _LanguageOptionTile(
              label: l10n.settingsLanguageOptionSpanish,
              selected: !isFollowingSystem && currentCode == 'es',
              onTap: () => _setLocaleAndApplyIcon(
                notifier,
                userRepository,
                const Locale('es'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 옵션 간 구분선 — `settings_page._buildItemDivider`와 동일한 패턴
  /// (좌우 20px 패딩, h=1, black100) — 설정 화면 전반의 일관성 유지
  Widget _buildItemDivider() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.horizontal20),
      child: const SolidDivider(),
    );
  }
}

/// 서버는 요청의 Accept-Language 로 푸시 언어를 정한다. 언어를 바꾸고 바로 앱을 내려도
/// 새 언어로 오도록 부작용 없는 조회를 한 번 보낸다. 실패해도 다음 요청이 알려 주므로 무시한다.
void _tellServerLanguage(UserRepository userRepository) {
  userRepository.getGamePushAgreement().ignore();
}

void _setLocaleAndApplyIcon(
  AppLocale notifier,
  UserRepository userRepository,
  Locale locale,
) {
  unawaited(() async {
    await notifier.setLocale(locale);
    _tellServerLanguage(userRepository);
    // iOS만 즉시 적용(+시스템 알럿). Android는 백그라운드 진입/종료 시점에 reconcile.
    // Android의 아이콘 교체는 ActivityManager가 activity-alias를 토글하는 방식이라,
    // 포그라운드에서 호출하면 런처가 앱 태스크를 재시작/강제 종료시킬 수 있다.
    if (Platform.isIOS) {
      await applyLocaleIcon(locale);
    }
  }());
}

void _followSystemAndApplyIcon(
  AppLocale notifier,
  UserRepository userRepository,
) {
  unawaited(() async {
    await notifier.followSystem();
    _tellServerLanguage(userRepository);
    // 시스템 추종은 app_locale_code를 삭제 → reconcile 시 OS 로케일(지원 외 시 en=기본)에서 도출.
    // iOS만 즉시 적용. Android는 포그라운드 activity-alias 토글 시 런처 재시작 위험 때문에 지연.
    if (Platform.isIOS) {
      await applyStartupLocaleIcon();
    }
  }());
}

/// 언어 옵션 행 — 라벨 + 선택 시 우측 체크 아이콘
class _LanguageOptionTile extends StatelessWidget {
  const _LanguageOptionTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.horizontal24,
          vertical: AppSpacing.vertical16,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.label_16.copyWith(
                  color: selected ? AppColors.blue : AppColors.black,
                ),
              ),
            ),
            if (selected)
              Icon(Icons.check_rounded, size: 16.r, color: AppColors.blue),
          ],
        ),
      ),
    );
  }
}
