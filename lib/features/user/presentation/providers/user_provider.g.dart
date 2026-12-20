// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// UserRemoteDataSource Provider (Retrofit)

@ProviderFor(userRemoteDataSource)
final userRemoteDataSourceProvider = UserRemoteDataSourceProvider._();

/// UserRemoteDataSource Provider (Retrofit)

final class UserRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          UserRemoteDataSource,
          UserRemoteDataSource,
          UserRemoteDataSource
        >
    with $Provider<UserRemoteDataSource> {
  /// UserRemoteDataSource Provider (Retrofit)
  UserRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<UserRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  UserRemoteDataSource create(Ref ref) {
    return userRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UserRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UserRemoteDataSource>(value),
    );
  }
}

String _$userRemoteDataSourceHash() =>
    r'b1fa5886c2738db2132aef83101460191ae7b925';

/// UserRepository Provider

@ProviderFor(userRepository)
final userRepositoryProvider = UserRepositoryProvider._();

/// UserRepository Provider

final class UserRepositoryProvider
    extends $FunctionalProvider<UserRepository, UserRepository, UserRepository>
    with $Provider<UserRepository> {
  /// UserRepository Provider
  UserRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userRepositoryHash();

  @$internal
  @override
  $ProviderElement<UserRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  UserRepository create(Ref ref) {
    return userRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UserRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UserRepository>(value),
    );
  }
}

String _$userRepositoryHash() => r'78606b68c038a0b347d86931701bc33a28996c87';

/// 회원 탈퇴 UseCase Provider

@ProviderFor(deleteAccountUseCase)
final deleteAccountUseCaseProvider = DeleteAccountUseCaseProvider._();

/// 회원 탈퇴 UseCase Provider

final class DeleteAccountUseCaseProvider
    extends
        $FunctionalProvider<
          DeleteAccountUseCase,
          DeleteAccountUseCase,
          DeleteAccountUseCase
        >
    with $Provider<DeleteAccountUseCase> {
  /// 회원 탈퇴 UseCase Provider
  DeleteAccountUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deleteAccountUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deleteAccountUseCaseHash();

  @$internal
  @override
  $ProviderElement<DeleteAccountUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DeleteAccountUseCase create(Ref ref) {
    return deleteAccountUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeleteAccountUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeleteAccountUseCase>(value),
    );
  }
}

String _$deleteAccountUseCaseHash() =>
    r'd993a978fb237900e04ca974fcf0341de9ddc008';

/// 회원 탈퇴 준비 UseCase Provider

@ProviderFor(prepareAccountDeletionUseCase)
final prepareAccountDeletionUseCaseProvider =
    PrepareAccountDeletionUseCaseProvider._();

/// 회원 탈퇴 준비 UseCase Provider

final class PrepareAccountDeletionUseCaseProvider
    extends
        $FunctionalProvider<
          PrepareAccountDeletionUseCase,
          PrepareAccountDeletionUseCase,
          PrepareAccountDeletionUseCase
        >
    with $Provider<PrepareAccountDeletionUseCase> {
  /// 회원 탈퇴 준비 UseCase Provider
  PrepareAccountDeletionUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'prepareAccountDeletionUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$prepareAccountDeletionUseCaseHash();

  @$internal
  @override
  $ProviderElement<PrepareAccountDeletionUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PrepareAccountDeletionUseCase create(Ref ref) {
    return prepareAccountDeletionUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PrepareAccountDeletionUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PrepareAccountDeletionUseCase>(
        value,
      ),
    );
  }
}

String _$prepareAccountDeletionUseCaseHash() =>
    r'442f7cdec22788ebc25672cc596e847966578741';

/// 게임 푸시 알림 동의 상태 Provider
///
/// build: GET /api/user/agreements/game-push
/// toggle: PUT /api/user/agreements/game-push (낙관적 업데이트, 실패 시 원복)

@ProviderFor(GamePushNotifier)
final gamePushProvider = GamePushNotifierProvider._();

/// 게임 푸시 알림 동의 상태 Provider
///
/// build: GET /api/user/agreements/game-push
/// toggle: PUT /api/user/agreements/game-push (낙관적 업데이트, 실패 시 원복)
final class GamePushNotifierProvider
    extends $AsyncNotifierProvider<GamePushNotifier, bool> {
  /// 게임 푸시 알림 동의 상태 Provider
  ///
  /// build: GET /api/user/agreements/game-push
  /// toggle: PUT /api/user/agreements/game-push (낙관적 업데이트, 실패 시 원복)
  GamePushNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gamePushProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gamePushNotifierHash();

  @$internal
  @override
  GamePushNotifier create() => GamePushNotifier();
}

String _$gamePushNotifierHash() => r'fffb8f7e44d192abbe5c4755a3365e1cd3de947a';

/// 게임 푸시 알림 동의 상태 Provider
///
/// build: GET /api/user/agreements/game-push
/// toggle: PUT /api/user/agreements/game-push (낙관적 업데이트, 실패 시 원복)

abstract class _$GamePushNotifier extends $AsyncNotifier<bool> {
  FutureOr<bool> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<bool>, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<bool>, bool>,
              AsyncValue<bool>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// 커뮤니티 푸시 알림 동의 상태 Provider
///
/// build: GET /api/user/agreements/community-push
/// toggle: PUT /api/user/agreements/community-push (낙관적 업데이트, 실패 시 원복)
///
/// 끄면 푸시만 막힌다 — 알림함·게시글별·댓글별 설정은 서버 의미가 독립이라
/// 이 값으로 그쪽 UI를 비활성화하지 않는다.

@ProviderFor(CommunityPushNotifier)
final communityPushProvider = CommunityPushNotifierProvider._();

/// 커뮤니티 푸시 알림 동의 상태 Provider
///
/// build: GET /api/user/agreements/community-push
/// toggle: PUT /api/user/agreements/community-push (낙관적 업데이트, 실패 시 원복)
///
/// 끄면 푸시만 막힌다 — 알림함·게시글별·댓글별 설정은 서버 의미가 독립이라
/// 이 값으로 그쪽 UI를 비활성화하지 않는다.
final class CommunityPushNotifierProvider
    extends $AsyncNotifierProvider<CommunityPushNotifier, bool> {
  /// 커뮤니티 푸시 알림 동의 상태 Provider
  ///
  /// build: GET /api/user/agreements/community-push
  /// toggle: PUT /api/user/agreements/community-push (낙관적 업데이트, 실패 시 원복)
  ///
  /// 끄면 푸시만 막힌다 — 알림함·게시글별·댓글별 설정은 서버 의미가 독립이라
  /// 이 값으로 그쪽 UI를 비활성화하지 않는다.
  CommunityPushNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'communityPushProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$communityPushNotifierHash();

  @$internal
  @override
  CommunityPushNotifier create() => CommunityPushNotifier();
}

String _$communityPushNotifierHash() =>
    r'64fe9a0e88050cd9d6a2f8825779cccdb40a06cc';

/// 커뮤니티 푸시 알림 동의 상태 Provider
///
/// build: GET /api/user/agreements/community-push
/// toggle: PUT /api/user/agreements/community-push (낙관적 업데이트, 실패 시 원복)
///
/// 끄면 푸시만 막힌다 — 알림함·게시글별·댓글별 설정은 서버 의미가 독립이라
/// 이 값으로 그쪽 UI를 비활성화하지 않는다.

abstract class _$CommunityPushNotifier extends $AsyncNotifier<bool> {
  FutureOr<bool> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<bool>, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<bool>, bool>,
              AsyncValue<bool>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
