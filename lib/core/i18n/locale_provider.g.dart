// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'locale_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 앱 로캘 상태 관리
///
/// 우선순위:
/// 1. SharedPreferences에 저장된 사용자 선택 언어
/// 2. 시스템 로캘 (지원 목록 내)
/// 3. [kDefaultLocale] (en)
///
/// 첫 프레임은 시스템 로캘로 시작 → SharedPreferences 비동기 로드 후 갱신
///
/// 사용 예:
/// ```dart
/// final state = ref.watch(appLocaleProvider);
/// final locale = state.locale;
/// final isFollowingSystem = state.isFollowingSystem;
/// await ref.read(appLocaleProvider.notifier).setLocale(const Locale('en'));
/// await ref.read(appLocaleProvider.notifier).followSystem();
/// ```

@ProviderFor(AppLocale)
final appLocaleProvider = AppLocaleProvider._();

/// 앱 로캘 상태 관리
///
/// 우선순위:
/// 1. SharedPreferences에 저장된 사용자 선택 언어
/// 2. 시스템 로캘 (지원 목록 내)
/// 3. [kDefaultLocale] (en)
///
/// 첫 프레임은 시스템 로캘로 시작 → SharedPreferences 비동기 로드 후 갱신
///
/// 사용 예:
/// ```dart
/// final state = ref.watch(appLocaleProvider);
/// final locale = state.locale;
/// final isFollowingSystem = state.isFollowingSystem;
/// await ref.read(appLocaleProvider.notifier).setLocale(const Locale('en'));
/// await ref.read(appLocaleProvider.notifier).followSystem();
/// ```
final class AppLocaleProvider
    extends $NotifierProvider<AppLocale, AppLocaleState> {
  /// 앱 로캘 상태 관리
  ///
  /// 우선순위:
  /// 1. SharedPreferences에 저장된 사용자 선택 언어
  /// 2. 시스템 로캘 (지원 목록 내)
  /// 3. [kDefaultLocale] (en)
  ///
  /// 첫 프레임은 시스템 로캘로 시작 → SharedPreferences 비동기 로드 후 갱신
  ///
  /// 사용 예:
  /// ```dart
  /// final state = ref.watch(appLocaleProvider);
  /// final locale = state.locale;
  /// final isFollowingSystem = state.isFollowingSystem;
  /// await ref.read(appLocaleProvider.notifier).setLocale(const Locale('en'));
  /// await ref.read(appLocaleProvider.notifier).followSystem();
  /// ```
  AppLocaleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appLocaleProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appLocaleHash();

  @$internal
  @override
  AppLocale create() => AppLocale();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppLocaleState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppLocaleState>(value),
    );
  }
}

String _$appLocaleHash() => r'c275539744ef9fbdf938ba5ca87e97ba6488e10d';

/// 앱 로캘 상태 관리
///
/// 우선순위:
/// 1. SharedPreferences에 저장된 사용자 선택 언어
/// 2. 시스템 로캘 (지원 목록 내)
/// 3. [kDefaultLocale] (en)
///
/// 첫 프레임은 시스템 로캘로 시작 → SharedPreferences 비동기 로드 후 갱신
///
/// 사용 예:
/// ```dart
/// final state = ref.watch(appLocaleProvider);
/// final locale = state.locale;
/// final isFollowingSystem = state.isFollowingSystem;
/// await ref.read(appLocaleProvider.notifier).setLocale(const Locale('en'));
/// await ref.read(appLocaleProvider.notifier).followSystem();
/// ```

abstract class _$AppLocale extends $Notifier<AppLocaleState> {
  AppLocaleState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AppLocaleState, AppLocaleState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AppLocaleState, AppLocaleState>,
              AppLocaleState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
