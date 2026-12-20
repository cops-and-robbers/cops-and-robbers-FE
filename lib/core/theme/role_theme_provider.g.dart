// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'role_theme_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 역할 기반 다크/라이트 모드
///
/// - `true` = 다크 모드 (도둑으로 게임에 참가 중)
/// - `false` = 라이트 모드 (경찰이거나, 게임에 참가 중이 아님 — 기본값)
///
/// **참가 정보에서 파생한다.** 별도 플래그로 두고 대기방에서 손으로 맞추던 때는,
/// 퇴장 시 참가 정보만 `clear()`되고 플래그가 `true`로 남아 다음 게임 생성 화면이
/// 다크로 뜨는 버그가 있었다(#520). 플래그의 쓰기는 대기방 4곳뿐인데 참가 정보를
/// 비우는 곳은 9곳이라, 미러가 원본의 소멸을 따라가지 못했다.
///
/// 이제 팀이 바뀌거나 게임을 떠나면 여기가 자동으로 따라간다 — 되돌리는 코드를
/// 퇴장 경로마다 심을 필요가 없다.
///
/// ```dart
/// final isDark = ref.watch(roleThemeProvider);
/// ```

@ProviderFor(roleTheme)
final roleThemeProvider = RoleThemeProvider._();

/// 역할 기반 다크/라이트 모드
///
/// - `true` = 다크 모드 (도둑으로 게임에 참가 중)
/// - `false` = 라이트 모드 (경찰이거나, 게임에 참가 중이 아님 — 기본값)
///
/// **참가 정보에서 파생한다.** 별도 플래그로 두고 대기방에서 손으로 맞추던 때는,
/// 퇴장 시 참가 정보만 `clear()`되고 플래그가 `true`로 남아 다음 게임 생성 화면이
/// 다크로 뜨는 버그가 있었다(#520). 플래그의 쓰기는 대기방 4곳뿐인데 참가 정보를
/// 비우는 곳은 9곳이라, 미러가 원본의 소멸을 따라가지 못했다.
///
/// 이제 팀이 바뀌거나 게임을 떠나면 여기가 자동으로 따라간다 — 되돌리는 코드를
/// 퇴장 경로마다 심을 필요가 없다.
///
/// ```dart
/// final isDark = ref.watch(roleThemeProvider);
/// ```

final class RoleThemeProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// 역할 기반 다크/라이트 모드
  ///
  /// - `true` = 다크 모드 (도둑으로 게임에 참가 중)
  /// - `false` = 라이트 모드 (경찰이거나, 게임에 참가 중이 아님 — 기본값)
  ///
  /// **참가 정보에서 파생한다.** 별도 플래그로 두고 대기방에서 손으로 맞추던 때는,
  /// 퇴장 시 참가 정보만 `clear()`되고 플래그가 `true`로 남아 다음 게임 생성 화면이
  /// 다크로 뜨는 버그가 있었다(#520). 플래그의 쓰기는 대기방 4곳뿐인데 참가 정보를
  /// 비우는 곳은 9곳이라, 미러가 원본의 소멸을 따라가지 못했다.
  ///
  /// 이제 팀이 바뀌거나 게임을 떠나면 여기가 자동으로 따라간다 — 되돌리는 코드를
  /// 퇴장 경로마다 심을 필요가 없다.
  ///
  /// ```dart
  /// final isDark = ref.watch(roleThemeProvider);
  /// ```
  RoleThemeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'roleThemeProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$roleThemeHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return roleTheme(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$roleThemeHash() => r'14902395a8ddfd693084b52e33c81d9c1ddf7adc';
