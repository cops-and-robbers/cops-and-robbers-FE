// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_chat_socket_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 커뮤니티 소켓의 수명 — 로그인~로그아웃
///
/// 방 화면이 아니라 여기가 소켓을 연다. 유저당 알림 채널(DEC-0045)은 목록 화면에
/// 있든 다른 탭에 있든 계속 받아야 하기 때문이다. 재연결 정책(1·2·4·8·10초, 5회,
/// 인증 에러면 REST 한 번으로 토큰 갱신)은 방 Notifier에서 그대로 옮겨 왔다 —
/// 방이 안 열려 있을 때도 재연결할 주체가 있어야 한다.
///
/// 메시지·연결 상태·에러는 [events]로 그대로 흘려보낸다. 방 Notifier는 제 방 것만,
/// 목록 Notifier는 전부 받는다.

@ProviderFor(CommunityChatSocket)
final communityChatSocketProvider = CommunityChatSocketProvider._();

/// 커뮤니티 소켓의 수명 — 로그인~로그아웃
///
/// 방 화면이 아니라 여기가 소켓을 연다. 유저당 알림 채널(DEC-0045)은 목록 화면에
/// 있든 다른 탭에 있든 계속 받아야 하기 때문이다. 재연결 정책(1·2·4·8·10초, 5회,
/// 인증 에러면 REST 한 번으로 토큰 갱신)은 방 Notifier에서 그대로 옮겨 왔다 —
/// 방이 안 열려 있을 때도 재연결할 주체가 있어야 한다.
///
/// 메시지·연결 상태·에러는 [events]로 그대로 흘려보낸다. 방 Notifier는 제 방 것만,
/// 목록 Notifier는 전부 받는다.
final class CommunityChatSocketProvider
    extends $NotifierProvider<CommunityChatSocket, CommunityChatSocketState> {
  /// 커뮤니티 소켓의 수명 — 로그인~로그아웃
  ///
  /// 방 화면이 아니라 여기가 소켓을 연다. 유저당 알림 채널(DEC-0045)은 목록 화면에
  /// 있든 다른 탭에 있든 계속 받아야 하기 때문이다. 재연결 정책(1·2·4·8·10초, 5회,
  /// 인증 에러면 REST 한 번으로 토큰 갱신)은 방 Notifier에서 그대로 옮겨 왔다 —
  /// 방이 안 열려 있을 때도 재연결할 주체가 있어야 한다.
  ///
  /// 메시지·연결 상태·에러는 [events]로 그대로 흘려보낸다. 방 Notifier는 제 방 것만,
  /// 목록 Notifier는 전부 받는다.
  CommunityChatSocketProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'communityChatSocketProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$communityChatSocketHash();

  @$internal
  @override
  CommunityChatSocket create() => CommunityChatSocket();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CommunityChatSocketState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CommunityChatSocketState>(value),
    );
  }
}

String _$communityChatSocketHash() =>
    r'df8fbae9e52d277b083260f471425ad66a0314aa';

/// 커뮤니티 소켓의 수명 — 로그인~로그아웃
///
/// 방 화면이 아니라 여기가 소켓을 연다. 유저당 알림 채널(DEC-0045)은 목록 화면에
/// 있든 다른 탭에 있든 계속 받아야 하기 때문이다. 재연결 정책(1·2·4·8·10초, 5회,
/// 인증 에러면 REST 한 번으로 토큰 갱신)은 방 Notifier에서 그대로 옮겨 왔다 —
/// 방이 안 열려 있을 때도 재연결할 주체가 있어야 한다.
///
/// 메시지·연결 상태·에러는 [events]로 그대로 흘려보낸다. 방 Notifier는 제 방 것만,
/// 목록 Notifier는 전부 받는다.

abstract class _$CommunityChatSocket
    extends $Notifier<CommunityChatSocketState> {
  CommunityChatSocketState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<CommunityChatSocketState, CommunityChatSocketState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CommunityChatSocketState, CommunityChatSocketState>,
              CommunityChatSocketState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
