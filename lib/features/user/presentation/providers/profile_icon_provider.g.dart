// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_icon_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 선택된 프로필 아이콘 상태
///
/// 정본은 서버(`GET /api/user/me`의 `profileIcon`)다. 로컬(SharedPreferences)은
/// 첫 프레임을 그리기 위한 캐시일 뿐이라, 서버 값이 오면 덮어쓴다 — 캐시를 없애면
/// 콜드 스타트마다 기본 아이콘이 한 번 번쩍인다.
///
/// 소비 측(`ref.watch(profileIconProvider)`)은 여전히 `int` 하나만 본다.
///
/// 사용 예:
/// ```dart
/// final iconId = ref.watch(profileIconProvider);
/// await ref.read(profileIconProvider.notifier).select(2);
/// ```

@ProviderFor(ProfileIcon)
final profileIconProvider = ProfileIconProvider._();

/// 선택된 프로필 아이콘 상태
///
/// 정본은 서버(`GET /api/user/me`의 `profileIcon`)다. 로컬(SharedPreferences)은
/// 첫 프레임을 그리기 위한 캐시일 뿐이라, 서버 값이 오면 덮어쓴다 — 캐시를 없애면
/// 콜드 스타트마다 기본 아이콘이 한 번 번쩍인다.
///
/// 소비 측(`ref.watch(profileIconProvider)`)은 여전히 `int` 하나만 본다.
///
/// 사용 예:
/// ```dart
/// final iconId = ref.watch(profileIconProvider);
/// await ref.read(profileIconProvider.notifier).select(2);
/// ```
final class ProfileIconProvider extends $NotifierProvider<ProfileIcon, int> {
  /// 선택된 프로필 아이콘 상태
  ///
  /// 정본은 서버(`GET /api/user/me`의 `profileIcon`)다. 로컬(SharedPreferences)은
  /// 첫 프레임을 그리기 위한 캐시일 뿐이라, 서버 값이 오면 덮어쓴다 — 캐시를 없애면
  /// 콜드 스타트마다 기본 아이콘이 한 번 번쩍인다.
  ///
  /// 소비 측(`ref.watch(profileIconProvider)`)은 여전히 `int` 하나만 본다.
  ///
  /// 사용 예:
  /// ```dart
  /// final iconId = ref.watch(profileIconProvider);
  /// await ref.read(profileIconProvider.notifier).select(2);
  /// ```
  ProfileIconProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'profileIconProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$profileIconHash();

  @$internal
  @override
  ProfileIcon create() => ProfileIcon();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$profileIconHash() => r'5405673ae5231540c2df3e162f26f6080c2f4e79';

/// 선택된 프로필 아이콘 상태
///
/// 정본은 서버(`GET /api/user/me`의 `profileIcon`)다. 로컬(SharedPreferences)은
/// 첫 프레임을 그리기 위한 캐시일 뿐이라, 서버 값이 오면 덮어쓴다 — 캐시를 없애면
/// 콜드 스타트마다 기본 아이콘이 한 번 번쩍인다.
///
/// 소비 측(`ref.watch(profileIconProvider)`)은 여전히 `int` 하나만 본다.
///
/// 사용 예:
/// ```dart
/// final iconId = ref.watch(profileIconProvider);
/// await ref.read(profileIconProvider.notifier).select(2);
/// ```

abstract class _$ProfileIcon extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
