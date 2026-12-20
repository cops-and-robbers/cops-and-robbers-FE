// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pending_community_post_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 미로그인 상태에서 들어온 모집글 딥링크의 글 id 를 임시 보존.
///
/// 진입 절차(약관 동의, 닉네임 설정)까지 끝난 시점에 root widget 이 읽어
/// 상세로 보낸다. 초대 코드 보존(pending_invite_provider)과 같은 자리이지만
/// 예외를 던지지 않는다 — 초대는 join 흐름이 실패를 사용자에게 안내해야
/// 하지만, 글 열람 링크는 저장이 실패하면 조용히 포기하고 홈으로 여는 편이
/// 안내 팝업보다 자연스럽다.

@ProviderFor(PendingCommunityPost)
final pendingCommunityPostProvider = PendingCommunityPostProvider._();

/// 미로그인 상태에서 들어온 모집글 딥링크의 글 id 를 임시 보존.
///
/// 진입 절차(약관 동의, 닉네임 설정)까지 끝난 시점에 root widget 이 읽어
/// 상세로 보낸다. 초대 코드 보존(pending_invite_provider)과 같은 자리이지만
/// 예외를 던지지 않는다 — 초대는 join 흐름이 실패를 사용자에게 안내해야
/// 하지만, 글 열람 링크는 저장이 실패하면 조용히 포기하고 홈으로 여는 편이
/// 안내 팝업보다 자연스럽다.
final class PendingCommunityPostProvider
    extends $AsyncNotifierProvider<PendingCommunityPost, int?> {
  /// 미로그인 상태에서 들어온 모집글 딥링크의 글 id 를 임시 보존.
  ///
  /// 진입 절차(약관 동의, 닉네임 설정)까지 끝난 시점에 root widget 이 읽어
  /// 상세로 보낸다. 초대 코드 보존(pending_invite_provider)과 같은 자리이지만
  /// 예외를 던지지 않는다 — 초대는 join 흐름이 실패를 사용자에게 안내해야
  /// 하지만, 글 열람 링크는 저장이 실패하면 조용히 포기하고 홈으로 여는 편이
  /// 안내 팝업보다 자연스럽다.
  PendingCommunityPostProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pendingCommunityPostProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pendingCommunityPostHash();

  @$internal
  @override
  PendingCommunityPost create() => PendingCommunityPost();
}

String _$pendingCommunityPostHash() =>
    r'647331ace4dfa18456c44b67e1e32f9ac5d3fad5';

/// 미로그인 상태에서 들어온 모집글 딥링크의 글 id 를 임시 보존.
///
/// 진입 절차(약관 동의, 닉네임 설정)까지 끝난 시점에 root widget 이 읽어
/// 상세로 보낸다. 초대 코드 보존(pending_invite_provider)과 같은 자리이지만
/// 예외를 던지지 않는다 — 초대는 join 흐름이 실패를 사용자에게 안내해야
/// 하지만, 글 열람 링크는 저장이 실패하면 조용히 포기하고 홈으로 여는 편이
/// 안내 팝업보다 자연스럽다.

abstract class _$PendingCommunityPost extends $AsyncNotifier<int?> {
  FutureOr<int?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<int?>, int?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<int?>, int?>,
              AsyncValue<int?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
