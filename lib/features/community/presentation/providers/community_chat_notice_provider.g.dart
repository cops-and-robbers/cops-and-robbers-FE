// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_chat_notice_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 채팅방 고정 공지 — 화면을 열 때마다 새로 받는다(autoDispose)
///
/// 방마다 하나뿐이고 이력이 없으므로(DEC-0054) 상태는 `있음(엔티티)` 또는
/// `없음(null)` 둘뿐이다. 서버가 없음을 200 + 필드 null로 주는 것을 저장소가
/// null로 접어 준다 — 여기서 404를 다룰 일은 없다.
///
/// 전용 소켓 채널(DEC-0055)이 "바뀌었다"만 알려 오면 내용을 다시 받는다. 그
/// payload에는 작성자 프로필 아이콘도 등록 시각도 없어 그대로 상태에 넣으면
/// 실시간 갱신 때만 아바타가 비기 때문이다.

@ProviderFor(CommunityChatNotice)
final communityChatNoticeProvider = CommunityChatNoticeFamily._();

/// 채팅방 고정 공지 — 화면을 열 때마다 새로 받는다(autoDispose)
///
/// 방마다 하나뿐이고 이력이 없으므로(DEC-0054) 상태는 `있음(엔티티)` 또는
/// `없음(null)` 둘뿐이다. 서버가 없음을 200 + 필드 null로 주는 것을 저장소가
/// null로 접어 준다 — 여기서 404를 다룰 일은 없다.
///
/// 전용 소켓 채널(DEC-0055)이 "바뀌었다"만 알려 오면 내용을 다시 받는다. 그
/// payload에는 작성자 프로필 아이콘도 등록 시각도 없어 그대로 상태에 넣으면
/// 실시간 갱신 때만 아바타가 비기 때문이다.
final class CommunityChatNoticeProvider
    extends
        $AsyncNotifierProvider<
          CommunityChatNotice,
          CommunityChatNoticeEntity?
        > {
  /// 채팅방 고정 공지 — 화면을 열 때마다 새로 받는다(autoDispose)
  ///
  /// 방마다 하나뿐이고 이력이 없으므로(DEC-0054) 상태는 `있음(엔티티)` 또는
  /// `없음(null)` 둘뿐이다. 서버가 없음을 200 + 필드 null로 주는 것을 저장소가
  /// null로 접어 준다 — 여기서 404를 다룰 일은 없다.
  ///
  /// 전용 소켓 채널(DEC-0055)이 "바뀌었다"만 알려 오면 내용을 다시 받는다. 그
  /// payload에는 작성자 프로필 아이콘도 등록 시각도 없어 그대로 상태에 넣으면
  /// 실시간 갱신 때만 아바타가 비기 때문이다.
  CommunityChatNoticeProvider._({
    required CommunityChatNoticeFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'communityChatNoticeProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$communityChatNoticeHash();

  @override
  String toString() {
    return r'communityChatNoticeProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CommunityChatNotice create() => CommunityChatNotice();

  @override
  bool operator ==(Object other) {
    return other is CommunityChatNoticeProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$communityChatNoticeHash() =>
    r'1fe11de7efbec27014e07c9627fec8acd2e4cef1';

/// 채팅방 고정 공지 — 화면을 열 때마다 새로 받는다(autoDispose)
///
/// 방마다 하나뿐이고 이력이 없으므로(DEC-0054) 상태는 `있음(엔티티)` 또는
/// `없음(null)` 둘뿐이다. 서버가 없음을 200 + 필드 null로 주는 것을 저장소가
/// null로 접어 준다 — 여기서 404를 다룰 일은 없다.
///
/// 전용 소켓 채널(DEC-0055)이 "바뀌었다"만 알려 오면 내용을 다시 받는다. 그
/// payload에는 작성자 프로필 아이콘도 등록 시각도 없어 그대로 상태에 넣으면
/// 실시간 갱신 때만 아바타가 비기 때문이다.

final class CommunityChatNoticeFamily extends $Family
    with
        $ClassFamilyOverride<
          CommunityChatNotice,
          AsyncValue<CommunityChatNoticeEntity?>,
          CommunityChatNoticeEntity?,
          FutureOr<CommunityChatNoticeEntity?>,
          int
        > {
  CommunityChatNoticeFamily._()
    : super(
        retry: null,
        name: r'communityChatNoticeProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 채팅방 고정 공지 — 화면을 열 때마다 새로 받는다(autoDispose)
  ///
  /// 방마다 하나뿐이고 이력이 없으므로(DEC-0054) 상태는 `있음(엔티티)` 또는
  /// `없음(null)` 둘뿐이다. 서버가 없음을 200 + 필드 null로 주는 것을 저장소가
  /// null로 접어 준다 — 여기서 404를 다룰 일은 없다.
  ///
  /// 전용 소켓 채널(DEC-0055)이 "바뀌었다"만 알려 오면 내용을 다시 받는다. 그
  /// payload에는 작성자 프로필 아이콘도 등록 시각도 없어 그대로 상태에 넣으면
  /// 실시간 갱신 때만 아바타가 비기 때문이다.

  CommunityChatNoticeProvider call(int postId) =>
      CommunityChatNoticeProvider._(argument: postId, from: this);

  @override
  String toString() => r'communityChatNoticeProvider';
}

/// 채팅방 고정 공지 — 화면을 열 때마다 새로 받는다(autoDispose)
///
/// 방마다 하나뿐이고 이력이 없으므로(DEC-0054) 상태는 `있음(엔티티)` 또는
/// `없음(null)` 둘뿐이다. 서버가 없음을 200 + 필드 null로 주는 것을 저장소가
/// null로 접어 준다 — 여기서 404를 다룰 일은 없다.
///
/// 전용 소켓 채널(DEC-0055)이 "바뀌었다"만 알려 오면 내용을 다시 받는다. 그
/// payload에는 작성자 프로필 아이콘도 등록 시각도 없어 그대로 상태에 넣으면
/// 실시간 갱신 때만 아바타가 비기 때문이다.

abstract class _$CommunityChatNotice
    extends $AsyncNotifier<CommunityChatNoticeEntity?> {
  late final _$args = ref.$arg as int;
  int get postId => _$args;

  FutureOr<CommunityChatNoticeEntity?> build(int postId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<CommunityChatNoticeEntity?>,
              CommunityChatNoticeEntity?
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<CommunityChatNoticeEntity?>,
                CommunityChatNoticeEntity?
              >,
              AsyncValue<CommunityChatNoticeEntity?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
