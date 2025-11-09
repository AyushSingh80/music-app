// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_remote_repositories.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(authRemoteRepositories)
const authRemoteRepositoriesProvider = AuthRemoteRepositoriesProvider._();

final class AuthRemoteRepositoriesProvider
    extends
        $FunctionalProvider<
          AuthRemoteRepositories,
          AuthRemoteRepositories,
          AuthRemoteRepositories
        >
    with $Provider<AuthRemoteRepositories> {
  const AuthRemoteRepositoriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authRemoteRepositoriesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authRemoteRepositoriesHash();

  @$internal
  @override
  $ProviderElement<AuthRemoteRepositories> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AuthRemoteRepositories create(Ref ref) {
    return authRemoteRepositories(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthRemoteRepositories value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthRemoteRepositories>(value),
    );
  }
}

String _$authRemoteRepositoriesHash() =>
    r'915c36274080275188b4719601e526a747011750';
