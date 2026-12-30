// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// SessionRemoteDataSource Provider (Retrofit)

@ProviderFor(sessionRemoteDataSource)
final sessionRemoteDataSourceProvider = SessionRemoteDataSourceProvider._();

/// SessionRemoteDataSource Provider (Retrofit)

final class SessionRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          SessionRemoteDataSource,
          SessionRemoteDataSource,
          SessionRemoteDataSource
        >
    with $Provider<SessionRemoteDataSource> {
  /// SessionRemoteDataSource Provider (Retrofit)
  SessionRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<SessionRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SessionRemoteDataSource create(Ref ref) {
    return sessionRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessionRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SessionRemoteDataSource>(value),
    );
  }
}

String _$sessionRemoteDataSourceHash() =>
    r'b0ce1a8d497f9d71b63a25c700cf5e0a2bffceba';

/// SessionRepository Provider

@ProviderFor(sessionRepository)
final sessionRepositoryProvider = SessionRepositoryProvider._();

/// SessionRepository Provider

final class SessionRepositoryProvider
    extends
        $FunctionalProvider<
          SessionRepository,
          SessionRepository,
          SessionRepository
        >
    with $Provider<SessionRepository> {
  /// SessionRepository Provider
  SessionRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionRepositoryHash();

  @$internal
  @override
  $ProviderElement<SessionRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SessionRepository create(Ref ref) {
    return sessionRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessionRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SessionRepository>(value),
    );
  }
}

String _$sessionRepositoryHash() => r'6037c53ad58d576c9aee1eaacd13646101e2fa03';

/// GetMyActiveGameUsecase Provider

@ProviderFor(getMyActiveGameUsecase)
final getMyActiveGameUsecaseProvider = GetMyActiveGameUsecaseProvider._();

/// GetMyActiveGameUsecase Provider

final class GetMyActiveGameUsecaseProvider
    extends
        $FunctionalProvider<
          GetMyActiveGameUsecase,
          GetMyActiveGameUsecase,
          GetMyActiveGameUsecase
        >
    with $Provider<GetMyActiveGameUsecase> {
  /// GetMyActiveGameUsecase Provider
  GetMyActiveGameUsecaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getMyActiveGameUsecaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getMyActiveGameUsecaseHash();

  @$internal
  @override
  $ProviderElement<GetMyActiveGameUsecase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetMyActiveGameUsecase create(Ref ref) {
    return getMyActiveGameUsecase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetMyActiveGameUsecase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetMyActiveGameUsecase>(value),
    );
  }
}

String _$getMyActiveGameUsecaseHash() =>
    r'3d3eb93d35009ced66ae7f303ae358b276e7f731';

/// JoinGameByInviteUseCase Provider

@ProviderFor(joinGameByInviteUseCase)
final joinGameByInviteUseCaseProvider = JoinGameByInviteUseCaseProvider._();

/// JoinGameByInviteUseCase Provider

final class JoinGameByInviteUseCaseProvider
    extends
        $FunctionalProvider<
          JoinGameByInviteUseCase,
          JoinGameByInviteUseCase,
          JoinGameByInviteUseCase
        >
    with $Provider<JoinGameByInviteUseCase> {
  /// JoinGameByInviteUseCase Provider
  JoinGameByInviteUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'joinGameByInviteUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$joinGameByInviteUseCaseHash();

  @$internal
  @override
  $ProviderElement<JoinGameByInviteUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  JoinGameByInviteUseCase create(Ref ref) {
    return joinGameByInviteUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(JoinGameByInviteUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<JoinGameByInviteUseCase>(value),
    );
  }
}

String _$joinGameByInviteUseCaseHash() =>
    r'f0c594bce615f2a61a6349719910e5205e62e0f0';

/// 세션 생성 상태 관리 Notifier
///
/// 게임 방 생성 API 호출 및 결과 상태를 관리합니다.
/// `AsyncValue<CreateSessionResult?>` 상태를 통해 로딩/성공/에러를 표현합니다.

@ProviderFor(SessionCreationNotifier)
final sessionCreationProvider = SessionCreationNotifierProvider._();

/// 세션 생성 상태 관리 Notifier
///
/// 게임 방 생성 API 호출 및 결과 상태를 관리합니다.
/// `AsyncValue<CreateSessionResult?>` 상태를 통해 로딩/성공/에러를 표현합니다.
final class SessionCreationNotifierProvider
    extends
        $AsyncNotifierProvider<SessionCreationNotifier, CreateSessionResult?> {
  /// 세션 생성 상태 관리 Notifier
  ///
  /// 게임 방 생성 API 호출 및 결과 상태를 관리합니다.
  /// `AsyncValue<CreateSessionResult?>` 상태를 통해 로딩/성공/에러를 표현합니다.
  SessionCreationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionCreationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionCreationNotifierHash();

  @$internal
  @override
  SessionCreationNotifier create() => SessionCreationNotifier();
}

String _$sessionCreationNotifierHash() =>
    r'4a277a385ab6968c808e97a27da08345b80712c2';

/// 세션 생성 상태 관리 Notifier
///
/// 게임 방 생성 API 호출 및 결과 상태를 관리합니다.
/// `AsyncValue<CreateSessionResult?>` 상태를 통해 로딩/성공/에러를 표현합니다.

abstract class _$SessionCreationNotifier
    extends $AsyncNotifier<CreateSessionResult?> {
  FutureOr<CreateSessionResult?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<CreateSessionResult?>, CreateSessionResult?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<CreateSessionResult?>,
                CreateSessionResult?
              >,
              AsyncValue<CreateSessionResult?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// 게임 방 퇴장 기능
///
/// 대기실/게임 화면에서 나갈 때 서버에 퇴장을 알립니다.
/// 실패 시 DioException을 rethrow합니다.

@ProviderFor(leaveGame)
final leaveGameProvider = LeaveGameFamily._();

/// 게임 방 퇴장 기능
///
/// 대기실/게임 화면에서 나갈 때 서버에 퇴장을 알립니다.
/// 실패 시 DioException을 rethrow합니다.

final class LeaveGameProvider
    extends
        $FunctionalProvider<
          AsyncValue<LeaveGameResponse>,
          LeaveGameResponse,
          FutureOr<LeaveGameResponse>
        >
    with
        $FutureModifier<LeaveGameResponse>,
        $FutureProvider<LeaveGameResponse> {
  /// 게임 방 퇴장 기능
  ///
  /// 대기실/게임 화면에서 나갈 때 서버에 퇴장을 알립니다.
  /// 실패 시 DioException을 rethrow합니다.
  LeaveGameProvider._({
    required LeaveGameFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'leaveGameProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$leaveGameHash();

  @override
  String toString() {
    return r'leaveGameProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<LeaveGameResponse> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<LeaveGameResponse> create(Ref ref) {
    final argument = this.argument as int;
    return leaveGame(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is LeaveGameProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$leaveGameHash() => r'9b80aaeda230ae5777cea0ae3d301b6470310dc3';

/// 게임 방 퇴장 기능
///
/// 대기실/게임 화면에서 나갈 때 서버에 퇴장을 알립니다.
/// 실패 시 DioException을 rethrow합니다.

final class LeaveGameFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<LeaveGameResponse>, int> {
  LeaveGameFamily._()
    : super(
        retry: null,
        name: r'leaveGameProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 게임 방 퇴장 기능
  ///
  /// 대기실/게임 화면에서 나갈 때 서버에 퇴장을 알립니다.
  /// 실패 시 DioException을 rethrow합니다.

  LeaveGameProvider call(int gameId) =>
      LeaveGameProvider._(argument: gameId, from: this);

  @override
  String toString() => r'leaveGameProvider';
}

/// 멤버 강제 퇴장 (방장 전용)
///
/// 대기실에서 특정 참가자를 강제 퇴장시킵니다.
/// 실패 시 DioException을 rethrow합니다.

@ProviderFor(kickMember)
final kickMemberProvider = KickMemberFamily._();

/// 멤버 강제 퇴장 (방장 전용)
///
/// 대기실에서 특정 참가자를 강제 퇴장시킵니다.
/// 실패 시 DioException을 rethrow합니다.

final class KickMemberProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  /// 멤버 강제 퇴장 (방장 전용)
  ///
  /// 대기실에서 특정 참가자를 강제 퇴장시킵니다.
  /// 실패 시 DioException을 rethrow합니다.
  KickMemberProvider._({
    required KickMemberFamily super.from,
    required ({int gameId, int participantId}) super.argument,
  }) : super(
         retry: null,
         name: r'kickMemberProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$kickMemberHash();

  @override
  String toString() {
    return r'kickMemberProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    final argument = this.argument as ({int gameId, int participantId});
    return kickMember(
      ref,
      gameId: argument.gameId,
      participantId: argument.participantId,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is KickMemberProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$kickMemberHash() => r'ae7dbd999b10ee9a7bcfd6768638c2ee8fbd5529';

/// 멤버 강제 퇴장 (방장 전용)
///
/// 대기실에서 특정 참가자를 강제 퇴장시킵니다.
/// 실패 시 DioException을 rethrow합니다.

final class KickMemberFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<void>,
          ({int gameId, int participantId})
        > {
  KickMemberFamily._()
    : super(
        retry: null,
        name: r'kickMemberProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 멤버 강제 퇴장 (방장 전용)
  ///
  /// 대기실에서 특정 참가자를 강제 퇴장시킵니다.
  /// 실패 시 DioException을 rethrow합니다.

  KickMemberProvider call({required int gameId, required int participantId}) =>
      KickMemberProvider._(
        argument: (gameId: gameId, participantId: participantId),
        from: this,
      );

  @override
  String toString() => r'kickMemberProvider';
}

/// 게임 시작 기능
///
/// 방장이 게임을 시작합니다. [ticketType]은 방장이 고른 티켓입니다 (#818).
/// 실패 시 DioException을 rethrow합니다.

@ProviderFor(startGame)
final startGameProvider = StartGameFamily._();

/// 게임 시작 기능
///
/// 방장이 게임을 시작합니다. [ticketType]은 방장이 고른 티켓입니다 (#818).
/// 실패 시 DioException을 rethrow합니다.

final class StartGameProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  /// 게임 시작 기능
  ///
  /// 방장이 게임을 시작합니다. [ticketType]은 방장이 고른 티켓입니다 (#818).
  /// 실패 시 DioException을 rethrow합니다.
  StartGameProvider._({
    required StartGameFamily super.from,
    required (int, {TicketType? ticketType}) super.argument,
  }) : super(
         retry: null,
         name: r'startGameProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$startGameHash();

  @override
  String toString() {
    return r'startGameProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    final argument = this.argument as (int, {TicketType? ticketType});
    return startGame(ref, argument.$1, ticketType: argument.ticketType);
  }

  @override
  bool operator ==(Object other) {
    return other is StartGameProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$startGameHash() => r'bafabc1463fbe80997da403ebe8a0e96ce5b86d1';

/// 게임 시작 기능
///
/// 방장이 게임을 시작합니다. [ticketType]은 방장이 고른 티켓입니다 (#818).
/// 실패 시 DioException을 rethrow합니다.

final class StartGameFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<void>,
          (int, {TicketType? ticketType})
        > {
  StartGameFamily._()
    : super(
        retry: null,
        name: r'startGameProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 게임 시작 기능
  ///
  /// 방장이 게임을 시작합니다. [ticketType]은 방장이 고른 티켓입니다 (#818).
  /// 실패 시 DioException을 rethrow합니다.

  StartGameProvider call(int gameId, {TicketType? ticketType}) =>
      StartGameProvider._(
        argument: (gameId, ticketType: ticketType),
        from: this,
      );

  @override
  String toString() => r'startGameProvider';
}

/// 팀 변경 기능
///
/// 대기실에서 팀을 변경합니다.
/// 실패 시 DioException을 rethrow합니다.

@ProviderFor(changeTeam)
final changeTeamProvider = ChangeTeamFamily._();

/// 팀 변경 기능
///
/// 대기실에서 팀을 변경합니다.
/// 실패 시 DioException을 rethrow합니다.

final class ChangeTeamProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  /// 팀 변경 기능
  ///
  /// 대기실에서 팀을 변경합니다.
  /// 실패 시 DioException을 rethrow합니다.
  ChangeTeamProvider._({
    required ChangeTeamFamily super.from,
    required (int, {String targetTeam}) super.argument,
  }) : super(
         retry: null,
         name: r'changeTeamProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$changeTeamHash();

  @override
  String toString() {
    return r'changeTeamProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    final argument = this.argument as (int, {String targetTeam});
    return changeTeam(ref, argument.$1, targetTeam: argument.targetTeam);
  }

  @override
  bool operator ==(Object other) {
    return other is ChangeTeamProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$changeTeamHash() => r'2bd0e191c99c031ab98a34d63aa840fe6c19f39d';

/// 팀 변경 기능
///
/// 대기실에서 팀을 변경합니다.
/// 실패 시 DioException을 rethrow합니다.

final class ChangeTeamFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<void>, (int, {String targetTeam})> {
  ChangeTeamFamily._()
    : super(
        retry: null,
        name: r'changeTeamProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 팀 변경 기능
  ///
  /// 대기실에서 팀을 변경합니다.
  /// 실패 시 DioException을 rethrow합니다.

  ChangeTeamProvider call(int gameId, {required String targetTeam}) =>
      ChangeTeamProvider._(
        argument: (gameId, targetTeam: targetTeam),
        from: this,
      );

  @override
  String toString() => r'changeTeamProvider';
}

/// 대기실 게임 모드 변경 (방장 전용)
///
/// 응답은 쓰지 않는다. 성공하면 설정·구역 캐시를 무효화해 새 모드 기준으로 다시 읽는다.

@ProviderFor(updateGameMode)
final updateGameModeProvider = UpdateGameModeFamily._();

/// 대기실 게임 모드 변경 (방장 전용)
///
/// 응답은 쓰지 않는다. 성공하면 설정·구역 캐시를 무효화해 새 모드 기준으로 다시 읽는다.

final class UpdateGameModeProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  /// 대기실 게임 모드 변경 (방장 전용)
  ///
  /// 응답은 쓰지 않는다. 성공하면 설정·구역 캐시를 무효화해 새 모드 기준으로 다시 읽는다.
  UpdateGameModeProvider._({
    required UpdateGameModeFamily super.from,
    required (int, {GameMode mode, GameAreaEntity area}) super.argument,
  }) : super(
         retry: null,
         name: r'updateGameModeProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$updateGameModeHash();

  @override
  String toString() {
    return r'updateGameModeProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    final argument =
        this.argument as (int, {GameMode mode, GameAreaEntity area});
    return updateGameMode(
      ref,
      argument.$1,
      mode: argument.mode,
      area: argument.area,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is UpdateGameModeProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$updateGameModeHash() => r'54074d033a6c257c0ca53e543ba8b99b0173e16b';

/// 대기실 게임 모드 변경 (방장 전용)
///
/// 응답은 쓰지 않는다. 성공하면 설정·구역 캐시를 무효화해 새 모드 기준으로 다시 읽는다.

final class UpdateGameModeFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<void>,
          (int, {GameMode mode, GameAreaEntity area})
        > {
  UpdateGameModeFamily._()
    : super(
        retry: null,
        name: r'updateGameModeProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 대기실 게임 모드 변경 (방장 전용)
  ///
  /// 응답은 쓰지 않는다. 성공하면 설정·구역 캐시를 무효화해 새 모드 기준으로 다시 읽는다.

  UpdateGameModeProvider call(
    int gameId, {
    required GameMode mode,
    required GameAreaEntity area,
  }) => UpdateGameModeProvider._(
    argument: (gameId, mode: mode, area: area),
    from: this,
  );

  @override
  String toString() => r'updateGameModeProvider';
}

/// 게임 방 참여 기능
///
/// 초대 코드를 사용하여 게임 방에 참여합니다.
/// 성공 시 JoinGameResponse를 반환하고, 실패 시 DioException을 rethrow합니다.

@ProviderFor(joinGame)
final joinGameProvider = JoinGameFamily._();

/// 게임 방 참여 기능
///
/// 초대 코드를 사용하여 게임 방에 참여합니다.
/// 성공 시 JoinGameResponse를 반환하고, 실패 시 DioException을 rethrow합니다.

final class JoinGameProvider
    extends
        $FunctionalProvider<
          AsyncValue<JoinGameResponse?>,
          JoinGameResponse?,
          FutureOr<JoinGameResponse?>
        >
    with
        $FutureModifier<JoinGameResponse?>,
        $FutureProvider<JoinGameResponse?> {
  /// 게임 방 참여 기능
  ///
  /// 초대 코드를 사용하여 게임 방에 참여합니다.
  /// 성공 시 JoinGameResponse를 반환하고, 실패 시 DioException을 rethrow합니다.
  JoinGameProvider._({
    required JoinGameFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'joinGameProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$joinGameHash();

  @override
  String toString() {
    return r'joinGameProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<JoinGameResponse?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<JoinGameResponse?> create(Ref ref) {
    final argument = this.argument as String;
    return joinGame(ref, inviteCode: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is JoinGameProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$joinGameHash() => r'db8d682e07b47b40a727368e54342c43cf946a9f';

/// 게임 방 참여 기능
///
/// 초대 코드를 사용하여 게임 방에 참여합니다.
/// 성공 시 JoinGameResponse를 반환하고, 실패 시 DioException을 rethrow합니다.

final class JoinGameFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<JoinGameResponse?>, String> {
  JoinGameFamily._()
    : super(
        retry: null,
        name: r'joinGameProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 게임 방 참여 기능
  ///
  /// 초대 코드를 사용하여 게임 방에 참여합니다.
  /// 성공 시 JoinGameResponse를 반환하고, 실패 시 DioException을 rethrow합니다.

  JoinGameProvider call({required String inviteCode}) =>
      JoinGameProvider._(argument: inviteCode, from: this);

  @override
  String toString() => r'joinGameProvider';
}

/// 로비 조회
///
/// 대기실 초기 상태(참가자 목록, myParticipantId, 게임 설정)를 반환합니다.

@ProviderFor(fetchLobbyInfo)
final fetchLobbyInfoProvider = FetchLobbyInfoFamily._();

/// 로비 조회
///
/// 대기실 초기 상태(참가자 목록, myParticipantId, 게임 설정)를 반환합니다.

final class FetchLobbyInfoProvider
    extends
        $FunctionalProvider<
          AsyncValue<LobbyInfoResponse>,
          LobbyInfoResponse,
          FutureOr<LobbyInfoResponse>
        >
    with
        $FutureModifier<LobbyInfoResponse>,
        $FutureProvider<LobbyInfoResponse> {
  /// 로비 조회
  ///
  /// 대기실 초기 상태(참가자 목록, myParticipantId, 게임 설정)를 반환합니다.
  FetchLobbyInfoProvider._({
    required FetchLobbyInfoFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'fetchLobbyInfoProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$fetchLobbyInfoHash();

  @override
  String toString() {
    return r'fetchLobbyInfoProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<LobbyInfoResponse> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<LobbyInfoResponse> create(Ref ref) {
    final argument = this.argument as int;
    return fetchLobbyInfo(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FetchLobbyInfoProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$fetchLobbyInfoHash() => r'78f09cd112324656cc77abd8cf20c9bee73df0e6';

/// 로비 조회
///
/// 대기실 초기 상태(참가자 목록, myParticipantId, 게임 설정)를 반환합니다.

final class FetchLobbyInfoFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<LobbyInfoResponse>, int> {
  FetchLobbyInfoFamily._()
    : super(
        retry: null,
        name: r'fetchLobbyInfoProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 로비 조회
  ///
  /// 대기실 초기 상태(참가자 목록, myParticipantId, 게임 설정)를 반환합니다.

  FetchLobbyInfoProvider call(int gameId) =>
      FetchLobbyInfoProvider._(argument: gameId, from: this);

  @override
  String toString() => r'fetchLobbyInfoProvider';
}

/// 게임 설정 조회
///
/// 게임 방의 기본 설정(라운드 시간, 위치 공개 주기 등)을 반환합니다.

@ProviderFor(fetchGameSettings)
final fetchGameSettingsProvider = FetchGameSettingsFamily._();

/// 게임 설정 조회
///
/// 게임 방의 기본 설정(라운드 시간, 위치 공개 주기 등)을 반환합니다.

final class FetchGameSettingsProvider
    extends
        $FunctionalProvider<
          AsyncValue<GameSettingsResponse>,
          GameSettingsResponse,
          FutureOr<GameSettingsResponse>
        >
    with
        $FutureModifier<GameSettingsResponse>,
        $FutureProvider<GameSettingsResponse> {
  /// 게임 설정 조회
  ///
  /// 게임 방의 기본 설정(라운드 시간, 위치 공개 주기 등)을 반환합니다.
  FetchGameSettingsProvider._({
    required FetchGameSettingsFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'fetchGameSettingsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$fetchGameSettingsHash();

  @override
  String toString() {
    return r'fetchGameSettingsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<GameSettingsResponse> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<GameSettingsResponse> create(Ref ref) {
    final argument = this.argument as int;
    return fetchGameSettings(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FetchGameSettingsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$fetchGameSettingsHash() => r'3c2bf3cdecc828730224d794d1ecbe20c626de9c';

/// 게임 설정 조회
///
/// 게임 방의 기본 설정(라운드 시간, 위치 공개 주기 등)을 반환합니다.

final class FetchGameSettingsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<GameSettingsResponse>, int> {
  FetchGameSettingsFamily._()
    : super(
        retry: null,
        name: r'fetchGameSettingsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 게임 설정 조회
  ///
  /// 게임 방의 기본 설정(라운드 시간, 위치 공개 주기 등)을 반환합니다.

  FetchGameSettingsProvider call(int gameId) =>
      FetchGameSettingsProvider._(argument: gameId, from: this);

  @override
  String toString() => r'fetchGameSettingsProvider';
}

/// 인게임 참가자 목록 조회
///
/// 게임 진행 중 경찰/도둑 참가자 목록과 상태를 반환합니다.

@ProviderFor(fetchGameParticipants)
final fetchGameParticipantsProvider = FetchGameParticipantsFamily._();

/// 인게임 참가자 목록 조회
///
/// 게임 진행 중 경찰/도둑 참가자 목록과 상태를 반환합니다.

final class FetchGameParticipantsProvider
    extends
        $FunctionalProvider<
          AsyncValue<InGameParticipantsResponse>,
          InGameParticipantsResponse,
          FutureOr<InGameParticipantsResponse>
        >
    with
        $FutureModifier<InGameParticipantsResponse>,
        $FutureProvider<InGameParticipantsResponse> {
  /// 인게임 참가자 목록 조회
  ///
  /// 게임 진행 중 경찰/도둑 참가자 목록과 상태를 반환합니다.
  FetchGameParticipantsProvider._({
    required FetchGameParticipantsFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'fetchGameParticipantsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$fetchGameParticipantsHash();

  @override
  String toString() {
    return r'fetchGameParticipantsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<InGameParticipantsResponse> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<InGameParticipantsResponse> create(Ref ref) {
    final argument = this.argument as int;
    return fetchGameParticipants(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FetchGameParticipantsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$fetchGameParticipantsHash() =>
    r'cd7001f98986bfde873eee5705b1f611070460b2';

/// 인게임 참가자 목록 조회
///
/// 게임 진행 중 경찰/도둑 참가자 목록과 상태를 반환합니다.

final class FetchGameParticipantsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<InGameParticipantsResponse>, int> {
  FetchGameParticipantsFamily._()
    : super(
        retry: null,
        name: r'fetchGameParticipantsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 인게임 참가자 목록 조회
  ///
  /// 게임 진행 중 경찰/도둑 참가자 목록과 상태를 반환합니다.

  FetchGameParticipantsProvider call(int gameId) =>
      FetchGameParticipantsProvider._(argument: gameId, from: this);

  @override
  String toString() => r'fetchGameParticipantsProvider';
}

/// 게임 영역 조회
///
/// 플레이그라운드·감옥 구역을 도메인 엔티티로 변환해 반환합니다.

@ProviderFor(fetchGameArea)
final fetchGameAreaProvider = FetchGameAreaFamily._();

/// 게임 영역 조회
///
/// 플레이그라운드·감옥 구역을 도메인 엔티티로 변환해 반환합니다.

final class FetchGameAreaProvider
    extends
        $FunctionalProvider<
          AsyncValue<GameAreaEntity>,
          GameAreaEntity,
          FutureOr<GameAreaEntity>
        >
    with $FutureModifier<GameAreaEntity>, $FutureProvider<GameAreaEntity> {
  /// 게임 영역 조회
  ///
  /// 플레이그라운드·감옥 구역을 도메인 엔티티로 변환해 반환합니다.
  FetchGameAreaProvider._({
    required FetchGameAreaFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'fetchGameAreaProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$fetchGameAreaHash();

  @override
  String toString() {
    return r'fetchGameAreaProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<GameAreaEntity> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<GameAreaEntity> create(Ref ref) {
    final argument = this.argument as int;
    return fetchGameArea(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FetchGameAreaProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$fetchGameAreaHash() => r'd03b7897fcd5312d6f667c5b72f87f212371922a';

/// 게임 영역 조회
///
/// 플레이그라운드·감옥 구역을 도메인 엔티티로 변환해 반환합니다.

final class FetchGameAreaFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<GameAreaEntity>, int> {
  FetchGameAreaFamily._()
    : super(
        retry: null,
        name: r'fetchGameAreaProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 게임 영역 조회
  ///
  /// 플레이그라운드·감옥 구역을 도메인 엔티티로 변환해 반환합니다.

  FetchGameAreaProvider call(int gameId) =>
      FetchGameAreaProvider._(argument: gameId, from: this);

  @override
  String toString() => r'fetchGameAreaProvider';
}

/// 게임 설정 수정
///
/// 성공 시 갱신된 [GameSettingsResponse]를 반환합니다.

@ProviderFor(updateGameSettings)
final updateGameSettingsProvider = UpdateGameSettingsFamily._();

/// 게임 설정 수정
///
/// 성공 시 갱신된 [GameSettingsResponse]를 반환합니다.

final class UpdateGameSettingsProvider
    extends
        $FunctionalProvider<
          AsyncValue<GameSettingsResponse>,
          GameSettingsResponse,
          FutureOr<GameSettingsResponse>
        >
    with
        $FutureModifier<GameSettingsResponse>,
        $FutureProvider<GameSettingsResponse> {
  /// 게임 설정 수정
  ///
  /// 성공 시 갱신된 [GameSettingsResponse]를 반환합니다.
  UpdateGameSettingsProvider._({
    required UpdateGameSettingsFamily super.from,
    required (int, {GameSettingsRequestModel request}) super.argument,
  }) : super(
         retry: null,
         name: r'updateGameSettingsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$updateGameSettingsHash();

  @override
  String toString() {
    return r'updateGameSettingsProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<GameSettingsResponse> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<GameSettingsResponse> create(Ref ref) {
    final argument = this.argument as (int, {GameSettingsRequestModel request});
    return updateGameSettings(ref, argument.$1, request: argument.request);
  }

  @override
  bool operator ==(Object other) {
    return other is UpdateGameSettingsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$updateGameSettingsHash() =>
    r'fc8a363c99872fa74f42041899ad2e3bc60d6b0d';

/// 게임 설정 수정
///
/// 성공 시 갱신된 [GameSettingsResponse]를 반환합니다.

final class UpdateGameSettingsFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<GameSettingsResponse>,
          (int, {GameSettingsRequestModel request})
        > {
  UpdateGameSettingsFamily._()
    : super(
        retry: null,
        name: r'updateGameSettingsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 게임 설정 수정
  ///
  /// 성공 시 갱신된 [GameSettingsResponse]를 반환합니다.

  UpdateGameSettingsProvider call(
    int gameId, {
    required GameSettingsRequestModel request,
  }) => UpdateGameSettingsProvider._(
    argument: (gameId, request: request),
    from: this,
  );

  @override
  String toString() => r'updateGameSettingsProvider';
}

/// 게임 영역 수정
///
/// 성공 시 갱신된 [GameAreaEntity]를 반환합니다.

@ProviderFor(updateGameArea)
final updateGameAreaProvider = UpdateGameAreaFamily._();

/// 게임 영역 수정
///
/// 성공 시 갱신된 [GameAreaEntity]를 반환합니다.

final class UpdateGameAreaProvider
    extends
        $FunctionalProvider<
          AsyncValue<GameAreaEntity>,
          GameAreaEntity,
          FutureOr<GameAreaEntity>
        >
    with $FutureModifier<GameAreaEntity>, $FutureProvider<GameAreaEntity> {
  /// 게임 영역 수정
  ///
  /// 성공 시 갱신된 [GameAreaEntity]를 반환합니다.
  UpdateGameAreaProvider._({
    required UpdateGameAreaFamily super.from,
    required (int, {GameAreaEntity area}) super.argument,
  }) : super(
         retry: null,
         name: r'updateGameAreaProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$updateGameAreaHash();

  @override
  String toString() {
    return r'updateGameAreaProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<GameAreaEntity> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<GameAreaEntity> create(Ref ref) {
    final argument = this.argument as (int, {GameAreaEntity area});
    return updateGameArea(ref, argument.$1, area: argument.area);
  }

  @override
  bool operator ==(Object other) {
    return other is UpdateGameAreaProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$updateGameAreaHash() => r'b514691c81746e9abb8bbbdd1df46d7ba7ee1080';

/// 게임 영역 수정
///
/// 성공 시 갱신된 [GameAreaEntity]를 반환합니다.

final class UpdateGameAreaFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<GameAreaEntity>,
          (int, {GameAreaEntity area})
        > {
  UpdateGameAreaFamily._()
    : super(
        retry: null,
        name: r'updateGameAreaProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// 게임 영역 수정
  ///
  /// 성공 시 갱신된 [GameAreaEntity]를 반환합니다.

  UpdateGameAreaProvider call(int gameId, {required GameAreaEntity area}) =>
      UpdateGameAreaProvider._(argument: (gameId, area: area), from: this);

  @override
  String toString() => r'updateGameAreaProvider';
}
