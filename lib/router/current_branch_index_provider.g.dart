// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_branch_index_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 현재 선택된 바텀 네비 브랜치 인덱스.
///
/// `MainScaffold`가 브랜치 전환을 감지해 발행하고, 탭 화면이 "내가 다시 보이게
/// 됐다"를 판정하는 데 쓴다. 상세·검색처럼 셸 **위에** 뜨는 화면은 이 값을
/// 바꾸지 않으므로, 그런 이동에는 반응하지 않는다 — 글 하나를 오래 읽고 나와도
/// 목록이 초기화되지 않는 것이 이 신호를 고른 이유다.
///
/// 앱 셸이 살아 있는 동안 유지된다. 셸이 쓰고 탭 화면이 읽는 값이라 그 사이
/// 리스너가 잠깐 비어도 0으로 되돌아가면 안 된다.

@ProviderFor(CurrentBranchIndex)
final currentBranchIndexProvider = CurrentBranchIndexProvider._();

/// 현재 선택된 바텀 네비 브랜치 인덱스.
///
/// `MainScaffold`가 브랜치 전환을 감지해 발행하고, 탭 화면이 "내가 다시 보이게
/// 됐다"를 판정하는 데 쓴다. 상세·검색처럼 셸 **위에** 뜨는 화면은 이 값을
/// 바꾸지 않으므로, 그런 이동에는 반응하지 않는다 — 글 하나를 오래 읽고 나와도
/// 목록이 초기화되지 않는 것이 이 신호를 고른 이유다.
///
/// 앱 셸이 살아 있는 동안 유지된다. 셸이 쓰고 탭 화면이 읽는 값이라 그 사이
/// 리스너가 잠깐 비어도 0으로 되돌아가면 안 된다.
final class CurrentBranchIndexProvider
    extends $NotifierProvider<CurrentBranchIndex, int> {
  /// 현재 선택된 바텀 네비 브랜치 인덱스.
  ///
  /// `MainScaffold`가 브랜치 전환을 감지해 발행하고, 탭 화면이 "내가 다시 보이게
  /// 됐다"를 판정하는 데 쓴다. 상세·검색처럼 셸 **위에** 뜨는 화면은 이 값을
  /// 바꾸지 않으므로, 그런 이동에는 반응하지 않는다 — 글 하나를 오래 읽고 나와도
  /// 목록이 초기화되지 않는 것이 이 신호를 고른 이유다.
  ///
  /// 앱 셸이 살아 있는 동안 유지된다. 셸이 쓰고 탭 화면이 읽는 값이라 그 사이
  /// 리스너가 잠깐 비어도 0으로 되돌아가면 안 된다.
  CurrentBranchIndexProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentBranchIndexProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentBranchIndexHash();

  @$internal
  @override
  CurrentBranchIndex create() => CurrentBranchIndex();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$currentBranchIndexHash() =>
    r'94d1bab05b98646610bd120e50551a60f2109bd1';

/// 현재 선택된 바텀 네비 브랜치 인덱스.
///
/// `MainScaffold`가 브랜치 전환을 감지해 발행하고, 탭 화면이 "내가 다시 보이게
/// 됐다"를 판정하는 데 쓴다. 상세·검색처럼 셸 **위에** 뜨는 화면은 이 값을
/// 바꾸지 않으므로, 그런 이동에는 반응하지 않는다 — 글 하나를 오래 읽고 나와도
/// 목록이 초기화되지 않는 것이 이 신호를 고른 이유다.
///
/// 앱 셸이 살아 있는 동안 유지된다. 셸이 쓰고 탭 화면이 읽는 값이라 그 사이
/// 리스너가 잠깐 비어도 0으로 되돌아가면 안 된다.

abstract class _$CurrentBranchIndex extends $Notifier<int> {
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
