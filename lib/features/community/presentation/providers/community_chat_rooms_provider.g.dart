// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_chat_rooms_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 채팅 저장소 Provider — REST(Retrofit) + STOMP를 합친 실서버 구현
///
/// 소켓은 이 provider의 수명을 따른다. 방을 오갈 때마다 새로 만들지 않는 이유는
/// 계약 01 — 소켓은 앱당 하나다(DEC-0026).

@ProviderFor(communityChatRepository)
final communityChatRepositoryProvider = CommunityChatRepositoryProvider._();

/// 채팅 저장소 Provider — REST(Retrofit) + STOMP를 합친 실서버 구현
///
/// 소켓은 이 provider의 수명을 따른다. 방을 오갈 때마다 새로 만들지 않는 이유는
/// 계약 01 — 소켓은 앱당 하나다(DEC-0026).

final class CommunityChatRepositoryProvider
    extends
        $FunctionalProvider<
          CommunityChatRepository,
          CommunityChatRepository,
          CommunityChatRepository
        >
    with $Provider<CommunityChatRepository> {
  /// 채팅 저장소 Provider — REST(Retrofit) + STOMP를 합친 실서버 구현
  ///
  /// 소켓은 이 provider의 수명을 따른다. 방을 오갈 때마다 새로 만들지 않는 이유는
  /// 계약 01 — 소켓은 앱당 하나다(DEC-0026).
  CommunityChatRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'communityChatRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$communityChatRepositoryHash();

  @$internal
  @override
  $ProviderElement<CommunityChatRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CommunityChatRepository create(Ref ref) {
    return communityChatRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CommunityChatRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CommunityChatRepository>(value),
    );
  }
}

String _$communityChatRepositoryHash() =>
    r'af9491ce99359b03fe704c5a5b545e1d9fc3e13a';

/// 내가 참여 중인 채팅방 목록 (`GET /chat/rooms`)
///
/// `keepAlive`: 내 모임 탭을 오갈 때마다 다시 받지 않는다. 갱신은 소켓이 한다 —
/// 유저당 알림 채널(DEC-0045)로 모든 방의 새 메시지가 이리로 오고, 연결이 (다시)
/// 성립될 때마다 서버 기준선(`unreadCount`)을 한 번 다시 받는다. 사용자 동작은
/// 당겨서 새로고침과 에러 재시도뿐이다.

@ProviderFor(CommunityChatRooms)
final communityChatRoomsProvider = CommunityChatRoomsProvider._();

/// 내가 참여 중인 채팅방 목록 (`GET /chat/rooms`)
///
/// `keepAlive`: 내 모임 탭을 오갈 때마다 다시 받지 않는다. 갱신은 소켓이 한다 —
/// 유저당 알림 채널(DEC-0045)로 모든 방의 새 메시지가 이리로 오고, 연결이 (다시)
/// 성립될 때마다 서버 기준선(`unreadCount`)을 한 번 다시 받는다. 사용자 동작은
/// 당겨서 새로고침과 에러 재시도뿐이다.
final class CommunityChatRoomsProvider
    extends
        $AsyncNotifierProvider<
          CommunityChatRooms,
          List<CommunityChatRoomEntity>
        > {
  /// 내가 참여 중인 채팅방 목록 (`GET /chat/rooms`)
  ///
  /// `keepAlive`: 내 모임 탭을 오갈 때마다 다시 받지 않는다. 갱신은 소켓이 한다 —
  /// 유저당 알림 채널(DEC-0045)로 모든 방의 새 메시지가 이리로 오고, 연결이 (다시)
  /// 성립될 때마다 서버 기준선(`unreadCount`)을 한 번 다시 받는다. 사용자 동작은
  /// 당겨서 새로고침과 에러 재시도뿐이다.
  CommunityChatRoomsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'communityChatRoomsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$communityChatRoomsHash();

  @$internal
  @override
  CommunityChatRooms create() => CommunityChatRooms();
}

String _$communityChatRoomsHash() =>
    r'99ceb0a10c285f60a1bfb66c8b9a18a2650c6570';

/// 내가 참여 중인 채팅방 목록 (`GET /chat/rooms`)
///
/// `keepAlive`: 내 모임 탭을 오갈 때마다 다시 받지 않는다. 갱신은 소켓이 한다 —
/// 유저당 알림 채널(DEC-0045)로 모든 방의 새 메시지가 이리로 오고, 연결이 (다시)
/// 성립될 때마다 서버 기준선(`unreadCount`)을 한 번 다시 받는다. 사용자 동작은
/// 당겨서 새로고침과 에러 재시도뿐이다.

abstract class _$CommunityChatRooms
    extends $AsyncNotifier<List<CommunityChatRoomEntity>> {
  FutureOr<List<CommunityChatRoomEntity>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<CommunityChatRoomEntity>>,
              List<CommunityChatRoomEntity>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<CommunityChatRoomEntity>>,
                List<CommunityChatRoomEntity>
              >,
              AsyncValue<List<CommunityChatRoomEntity>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// 채팅방 멤버 목록 + 내 알림 수신 여부 — 사이드바를 열 때마다 새로 받는다(autoDispose)
///
/// 종 아이콘 토글은 낙관적이다: 먼저 뒤집고 서버에 저장하며, 실패하면 되돌리고
/// 화면이 알린다. 서버 값은 멤버 목록 응답 최상위 `notificationEnabled`로 온다.

@ProviderFor(CommunityChatMembersNotifier)
final communityChatMembersProvider = CommunityChatMembersNotifierFamily._();

/// 채팅방 멤버 목록 + 내 알림 수신 여부 — 사이드바를 열 때마다 새로 받는다(autoDispose)
///
/// 종 아이콘 토글은 낙관적이다: 먼저 뒤집고 서버에 저장하며, 실패하면 되돌리고
/// 화면이 알린다. 서버 값은 멤버 목록 응답 최상위 `notificationEnabled`로 온다.
final class CommunityChatMembersNotifierProvider
    extends
        $AsyncNotifierProvider<
          CommunityChatMembersNotifier,
          CommunityChatMembersEntity
        > {
  /// 채팅방 멤버 목록 + 내 알림 수신 여부 — 사이드바를 열 때마다 새로 받는다(autoDispose)
  ///
  /// 종 아이콘 토글은 낙관적이다: 먼저 뒤집고 서버에 저장하며, 실패하면 되돌리고
  /// 화면이 알린다. 서버 값은 멤버 목록 응답 최상위 `notificationEnabled`로 온다.
  CommunityChatMembersNotifierProvider._({
    required CommunityChatMembersNotifierFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'communityChatMembersProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$communityChatMembersNotifierHash();

  @override
  String toString() {
    return r'communityChatMembersProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CommunityChatMembersNotifier create() => CommunityChatMembersNotifier();

  @override
  bool operator ==(Object other) {
    return other is CommunityChatMembersNotifierProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$communityChatMembersNotifierHash() =>
    r'245e59428a087eb29f039c0913a1921096c090e5';

/// 채팅방 멤버 목록 + 내 알림 수신 여부 — 사이드바를 열 때마다 새로 받는다(autoDispose)
///
/// 종 아이콘 토글은 낙관적이다: 먼저 뒤집고 서버에 저장하며, 실패하면 되돌리고
/// 화면이 알린다. 서버 값은 멤버 목록 응답 최상위 `notificationEnabled`로 온다.

final class CommunityChatMembersNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          CommunityChatMembersNotifier,
          AsyncValue<CommunityChatMembersEntity>,
          CommunityChatMembersEntity,
          FutureOr<CommunityChatMembersEntity>,
          int
        > {
  CommunityChatMembersNotifierFamily._()
    : super(
        retry: null,
        name: r'communityChatMembersProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 채팅방 멤버 목록 + 내 알림 수신 여부 — 사이드바를 열 때마다 새로 받는다(autoDispose)
  ///
  /// 종 아이콘 토글은 낙관적이다: 먼저 뒤집고 서버에 저장하며, 실패하면 되돌리고
  /// 화면이 알린다. 서버 값은 멤버 목록 응답 최상위 `notificationEnabled`로 온다.

  CommunityChatMembersNotifierProvider call(int postId) =>
      CommunityChatMembersNotifierProvider._(argument: postId, from: this);

  @override
  String toString() => r'communityChatMembersProvider';
}

/// 채팅방 멤버 목록 + 내 알림 수신 여부 — 사이드바를 열 때마다 새로 받는다(autoDispose)
///
/// 종 아이콘 토글은 낙관적이다: 먼저 뒤집고 서버에 저장하며, 실패하면 되돌리고
/// 화면이 알린다. 서버 값은 멤버 목록 응답 최상위 `notificationEnabled`로 온다.

abstract class _$CommunityChatMembersNotifier
    extends $AsyncNotifier<CommunityChatMembersEntity> {
  late final _$args = ref.$arg as int;
  int get postId => _$args;

  FutureOr<CommunityChatMembersEntity> build(int postId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<CommunityChatMembersEntity>,
              CommunityChatMembersEntity
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<CommunityChatMembersEntity>,
                CommunityChatMembersEntity
              >,
              AsyncValue<CommunityChatMembersEntity>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

/// 채팅방이 보는 모집글 — 상단 모임 카드와 모임 정보 화면이 쓴다
///
/// 상세 화면의 provider를 같이 쓰지 않는 이유: 그쪽은 글·좋아요·댓글 셋을
/// 한 번에 받아 하나라도 실패하면 전부 에러가 된다. 채팅방에 필요한 건 글
/// 하나뿐인데 댓글 조회가 실패했다고 모임 카드가 사라지면 안 된다.

@ProviderFor(communityChatPost)
final communityChatPostProvider = CommunityChatPostFamily._();

/// 채팅방이 보는 모집글 — 상단 모임 카드와 모임 정보 화면이 쓴다
///
/// 상세 화면의 provider를 같이 쓰지 않는 이유: 그쪽은 글·좋아요·댓글 셋을
/// 한 번에 받아 하나라도 실패하면 전부 에러가 된다. 채팅방에 필요한 건 글
/// 하나뿐인데 댓글 조회가 실패했다고 모임 카드가 사라지면 안 된다.

final class CommunityChatPostProvider
    extends
        $FunctionalProvider<
          AsyncValue<CommunityPostEntity>,
          CommunityPostEntity,
          FutureOr<CommunityPostEntity>
        >
    with
        $FutureModifier<CommunityPostEntity>,
        $FutureProvider<CommunityPostEntity> {
  /// 채팅방이 보는 모집글 — 상단 모임 카드와 모임 정보 화면이 쓴다
  ///
  /// 상세 화면의 provider를 같이 쓰지 않는 이유: 그쪽은 글·좋아요·댓글 셋을
  /// 한 번에 받아 하나라도 실패하면 전부 에러가 된다. 채팅방에 필요한 건 글
  /// 하나뿐인데 댓글 조회가 실패했다고 모임 카드가 사라지면 안 된다.
  CommunityChatPostProvider._({
    required CommunityChatPostFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'communityChatPostProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$communityChatPostHash();

  @override
  String toString() {
    return r'communityChatPostProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<CommunityPostEntity> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<CommunityPostEntity> create(Ref ref) {
    final argument = this.argument as int;
    return communityChatPost(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CommunityChatPostProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$communityChatPostHash() => r'e514fda22ff2e0b5cb253f572b06c2822082741b';

/// 채팅방이 보는 모집글 — 상단 모임 카드와 모임 정보 화면이 쓴다
///
/// 상세 화면의 provider를 같이 쓰지 않는 이유: 그쪽은 글·좋아요·댓글 셋을
/// 한 번에 받아 하나라도 실패하면 전부 에러가 된다. 채팅방에 필요한 건 글
/// 하나뿐인데 댓글 조회가 실패했다고 모임 카드가 사라지면 안 된다.

final class CommunityChatPostFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<CommunityPostEntity>, int> {
  CommunityChatPostFamily._()
    : super(
        retry: null,
        name: r'communityChatPostProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 채팅방이 보는 모집글 — 상단 모임 카드와 모임 정보 화면이 쓴다
  ///
  /// 상세 화면의 provider를 같이 쓰지 않는 이유: 그쪽은 글·좋아요·댓글 셋을
  /// 한 번에 받아 하나라도 실패하면 전부 에러가 된다. 채팅방에 필요한 건 글
  /// 하나뿐인데 댓글 조회가 실패했다고 모임 카드가 사라지면 안 된다.

  CommunityChatPostProvider call(int postId) =>
      CommunityChatPostProvider._(argument: postId, from: this);

  @override
  String toString() => r'communityChatPostProvider';
}
