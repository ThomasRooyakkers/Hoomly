import 'dart:async';

import 'package:nest_client/nest_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/backend/nest_client.dart';
import '../../../core/session/kept_changes.dart';
import '../../../core/session/session_cache.dart';
import '../../auth/data/auth_repository.dart';

part 'profile_repository.g.dart';

/// The signed-in user's own profile.
class ProfileRepository {
  ProfileRepository(this._client, this._auth);

  final Client _client;
  final AuthRepository _auth;

  Future<NestUser> me() => _client.profile.me();

  Future<NestUser> update({required String name, required String locale}) =>
      _client.profile.updateMe(name, locale);

  /// Email, Google and Apple sign-in of the account.
  Future<SignInMethods> signInMethods() => _client.profile.signInMethods();

  /// Deletes the account on the server, then signs out on this device and
  /// clears the cache.
  Future<void> deleteAccount() async {
    await _client.profile.deleteMe();
    await _auth.signOut();
  }
}

@Riverpod(keepAlive: true)
ProfileRepository profileRepository(Ref ref) => ProfileRepository(
  ref.watch(nestClientProvider),
  ref.watch(authRepositoryProvider),
);

/// How the signed-in user can sign in. Invalidate after linking.
@riverpod
Future<SignInMethods> signInMethods(Ref ref) =>
    ref.watch(profileRepositoryProvider).signInMethods();

/// The signed-in user, or `null` when signed out.
@Riverpod(keepAlive: true)
class CurrentUser extends _$CurrentUser {
  @override
  Future<NestUser?> build() async {
    if (!ref.watch(signedInProvider)) return null;
    final cache = ref.read(sessionCacheProvider);
    final offline = ref.read(sessionOfflineProvider.notifier);
    try {
      final user = await ref.watch(profileRepositoryProvider).me();
      // Before anything is sent: changes kept from an ended sign-in are
      // sent only for the same user (NEST-57).
      await ref.read(keptChangesProvider).settle(user.id!);
      unawaited(cache.writeUser(user));
      offline.markCached('profile', cached: false);
      return user;
    } on Object catch (error) {
      // Without a connection the last profile keeps the app usable; the
      // start screen with an error only shows when there is no cache yet.
      final cached = isNetworkError(error) ? await cache.readUser() : null;
      if (cached == null) rethrow;
      offline.markCached('profile', cached: true);
      return cached;
    }
  }

  Future<void> save({required String name, required String locale}) async {
    final user = await ref
        .read(profileRepositoryProvider)
        .update(name: name, locale: locale);
    unawaited(ref.read(sessionCacheProvider).writeUser(user));
    state = AsyncData(user);
  }
}
