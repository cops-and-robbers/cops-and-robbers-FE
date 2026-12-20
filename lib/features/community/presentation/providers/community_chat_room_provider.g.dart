// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_chat_room_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 채팅방 하나의 상태 — 방 구독·타임라인·인원수·읽음·나가기
///
/// 소켓은 여기서 열지 않는다. 로그인 수명의 `CommunityChatSocket`이 열어 두고,
/// 이 Notifier는 제 방을 **구독**만 한다 — dispose면 구독만 풀린다("보고 있는
/// 방만 구독", DEC-0026 계약 02·03). 재연결·재연결 소진·인증 에러는 소켓
/// Notifier의 일이고, 여기서는 그 결과(연결 상태 전이)만 받아 띠·전송 가드·
/// 끊긴 동안의 공백 메우기를 한다.

@ProviderFor(CommunityChatRoomNotifier)
final communityChatRoomProvider = CommunityChatRoomNotifierFamily._();

/// 채팅방 하나의 상태 — 방 구독·타임라인·인원수·읽음·나가기
///
/// 소켓은 여기서 열지 않는다. 로그인 수명의 `CommunityChatSocket`이 열어 두고,
/// 이 Notifier는 제 방을 **구독**만 한다 — dispose면 구독만 풀린다("보고 있는
/// 방만 구독", DEC-0026 계약 02·03). 재연결·재연결 소진·인증 에러는 소켓
/// Notifier의 일이고, 여기서는 그 결과(연결 상태 전이)만 받아 띠·전송 가드·
/// 끊긴 동안의 공백 메우기를 한다.
final class CommunityChatRoomNotifierProvider
    extends
        $AsyncNotifierProvider<
          CommunityChatRoomNotifier,
          CommunityChatRoomState
        > {
  /// 채팅방 하나의 상태 — 방 구독·타임라인·인원수·읽음·나가기
  ///
  /// 소켓은 여기서 열지 않는다. 로그인 수명의 `CommunityChatSocket`이 열어 두고,
  /// 이 Notifier는 제 방을 **구독**만 한다 — dispose면 구독만 풀린다("보고 있는
  /// 방만 구독", DEC-0026 계약 02·03). 재연결·재연결 소진·인증 에러는 소켓
  /// Notifier의 일이고, 여기서는 그 결과(연결 상태 전이)만 받아 띠·전송 가드·
  /// 끊긴 동안의 공백 메우기를 한다.
  CommunityChatRoomNotifierProvider._({
    required CommunityChatRoomNotifierFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'communityChatRoomProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$communityChatRoomNotifierHash();

  @override
  String toString() {
    return r'communityChatRoomProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CommunityChatRoomNotifier create() => CommunityChatRoomNotifier();

  @override
  bool operator ==(Object other) {
    return other is CommunityChatRoomNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$communityChatRoomNotifierHash() =>
    r'd99fc0d2fa4b8e979fb63610efac395ad6cef5bf';

/// 채팅방 하나의 상태 — 방 구독·타임라인·인원수·읽음·나가기
///
/// 소켓은 여기서 열지 않는다. 로그인 수명의 `CommunityChatSocket`이 열어 두고,
/// 이 Notifier는 제 방을 **구독**만 한다 — dispose면 구독만 풀린다("보고 있는
/// 방만 구독", DEC-0026 계약 02·03). 재연결·재연결 소진·인증 에러는 소켓
/// Notifier의 일이고, 여기서는 그 결과(연결 상태 전이)만 받아 띠·전송 가드·
/// 끊긴 동안의 공백 메우기를 한다.

final class CommunityChatRoomNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          CommunityChatRoomNotifier,
          AsyncValue<CommunityChatRoomState>,
          CommunityChatRoomState,
          FutureOr<CommunityChatRoomState>,
          int
        > {
  CommunityChatRoomNotifierFamily._()
    : super(
        retry: null,
        name: r'communityChatRoomProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 채팅방 하나의 상태 — 방 구독·타임라인·인원수·읽음·나가기
  ///
  /// 소켓은 여기서 열지 않는다. 로그인 수명의 `CommunityChatSocket`이 열어 두고,
  /// 이 Notifier는 제 방을 **구독**만 한다 — dispose면 구독만 풀린다("보고 있는
  /// 방만 구독", DEC-0026 계약 02·03). 재연결·재연결 소진·인증 에러는 소켓
  /// Notifier의 일이고, 여기서는 그 결과(연결 상태 전이)만 받아 띠·전송 가드·
  /// 끊긴 동안의 공백 메우기를 한다.

  CommunityChatRoomNotifierProvider call(int postId) =>
      CommunityChatRoomNotifierProvider._(argument: postId, from: this);

  @override
  String toString() => r'communityChatRoomProvider';
}

/// 채팅방 하나의 상태 — 방 구독·타임라인·인원수·읽음·나가기
///
/// 소켓은 여기서 열지 않는다. 로그인 수명의 `CommunityChatSocket`이 열어 두고,
/// 이 Notifier는 제 방을 **구독**만 한다 — dispose면 구독만 풀린다("보고 있는
/// 방만 구독", DEC-0026 계약 02·03). 재연결·재연결 소진·인증 에러는 소켓
/// Notifier의 일이고, 여기서는 그 결과(연결 상태 전이)만 받아 띠·전송 가드·
/// 끊긴 동안의 공백 메우기를 한다.

abstract class _$CommunityChatRoomNotifier
    extends $AsyncNotifier<CommunityChatRoomState> {
  late final _$args = ref.$arg as int;
  int get postId => _$args;

  FutureOr<CommunityChatRoomState> build(int postId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<CommunityChatRoomState>, CommunityChatRoomState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<CommunityChatRoomState>,
                CommunityChatRoomState
              >,
              AsyncValue<CommunityChatRoomState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
