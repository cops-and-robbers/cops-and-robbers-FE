// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'token_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// TokenProvider Provider
///
/// SecureTokenStorage에서 서버 JWT를 제공합니다.

@ProviderFor(tokenProvider)
final tokenProviderProvider = TokenProviderProvider._();

/// TokenProvider Provider
///
/// SecureTokenStorage에서 서버 JWT를 제공합니다.

final class TokenProviderProvider
    extends $FunctionalProvider<TokenProvider, TokenProvider, TokenProvider>
    with $Provider<TokenProvider> {
  /// TokenProvider Provider
  ///
  /// SecureTokenStorage에서 서버 JWT를 제공합니다.
  TokenProviderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tokenProviderProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tokenProviderHash();

  @$internal
  @override
  $ProviderElement<TokenProvider> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TokenProvider create(Ref ref) {
    return tokenProvider(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TokenProvider value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TokenProvider>(value),
    );
  }
}

String _$tokenProviderHash() => r'4e766bbacbcf7eefc0a472dbcadf4453a358c006';
