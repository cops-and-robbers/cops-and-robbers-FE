// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pending_invite_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 미로그인 상태에서 들어온 딥링크 초대 코드를 임시 보존.
///
/// 로그인 완료 시점에 root widget 이 watch 하여 자동으로 join 흐름을 재진입.
/// 앱 세션 동안 유지되어야 하므로 keepAlive: true 사용.

@ProviderFor(PendingInvite)
final pendingInviteProvider = PendingInviteProvider._();

/// 미로그인 상태에서 들어온 딥링크 초대 코드를 임시 보존.
///
/// 로그인 완료 시점에 root widget 이 watch 하여 자동으로 join 흐름을 재진입.
/// 앱 세션 동안 유지되어야 하므로 keepAlive: true 사용.
final class PendingInviteProvider
    extends $AsyncNotifierProvider<PendingInvite, String?> {
  /// 미로그인 상태에서 들어온 딥링크 초대 코드를 임시 보존.
  ///
  /// 로그인 완료 시점에 root widget 이 watch 하여 자동으로 join 흐름을 재진입.
  /// 앱 세션 동안 유지되어야 하므로 keepAlive: true 사용.
  PendingInviteProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pendingInviteProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pendingInviteHash();

  @$internal
  @override
  PendingInvite create() => PendingInvite();
}

String _$pendingInviteHash() => r'a6a75646031a43bb8f029fa8e7ecf249ad575df8';

/// 미로그인 상태에서 들어온 딥링크 초대 코드를 임시 보존.
///
/// 로그인 완료 시점에 root widget 이 watch 하여 자동으로 join 흐름을 재진입.
/// 앱 세션 동안 유지되어야 하므로 keepAlive: true 사용.

abstract class _$PendingInvite extends $AsyncNotifier<String?> {
  FutureOr<String?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<String?>, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<String?>, String?>,
              AsyncValue<String?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
