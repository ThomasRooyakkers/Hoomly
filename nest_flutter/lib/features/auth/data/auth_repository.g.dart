// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(authRepository)
final authRepositoryProvider = AuthRepositoryProvider._();

final class AuthRepositoryProvider
    extends $FunctionalProvider<AuthRepository, AuthRepository, AuthRepository>
    with $Provider<AuthRepository> {
  AuthRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authRepositoryHash();

  @$internal
  @override
  $ProviderElement<AuthRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuthRepository create(Ref ref) {
    return authRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthRepository>(value),
    );
  }
}

String _$authRepositoryHash() => r'97ee9d2f8302dbf6b9f2b4a995e087c253f68365';

/// Checks the sign-in with the server; overridden in tests.

@ProviderFor(signInCheck)
final signInCheckProvider = SignInCheckProvider._();

/// Checks the sign-in with the server; overridden in tests.

final class SignInCheckProvider
    extends $FunctionalProvider<SignInCheck, SignInCheck, SignInCheck>
    with $Provider<SignInCheck> {
  /// Checks the sign-in with the server; overridden in tests.
  SignInCheckProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signInCheckProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$signInCheckHash();

  @$internal
  @override
  $ProviderElement<SignInCheck> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SignInCheck create(Ref ref) {
    return signInCheck(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SignInCheck value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SignInCheck>(value),
    );
  }
}

String _$signInCheckHash() => r'a828207f4895a9cd0fbfa61f80ef09c3f3080045';

/// Whether a user is signed in. Follows sign-in and sign-out.

@ProviderFor(SignedIn)
final signedInProvider = SignedInProvider._();

/// Whether a user is signed in. Follows sign-in and sign-out.
final class SignedInProvider extends $NotifierProvider<SignedIn, bool> {
  /// Whether a user is signed in. Follows sign-in and sign-out.
  SignedInProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signedInProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$signedInHash();

  @$internal
  @override
  SignedIn create() => SignedIn();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$signedInHash() => r'4bdc6ba05269aa62f98ce7eb382811dd46c35d2f';

/// Whether a user is signed in. Follows sign-in and sign-out.

abstract class _$SignedIn extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
