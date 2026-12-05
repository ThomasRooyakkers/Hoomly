import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:nest_client/nest_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../../core/backend/live_sync.dart';
import '../../../core/backend/nest_client.dart';
import '../../../core/database/nest_database.dart';
import '../../../core/notifications/push_messaging.dart';
import '../../../core/session/kept_changes.dart';
import 'social_sign_in_repository.dart';

part 'auth_repository.g.dart';

/// Sign-in state and email sign-in flows.
class AuthRepository {
  AuthRepository(this._client, this._db);

  final Client _client;
  final NestDatabase _db;

  /// Emits whenever the user signs in or out.
  ValueListenable<AuthSuccess?> get authChanges =>
      _client.auth.authInfoListenable;

  bool get isSignedIn => _client.auth.isAuthenticated;

  /// Creates the controller that drives the email sign-in screens.
  EmailAuthController createEmailController({
    required String passwordRequirement,
  }) => EmailAuthController(
    client: _client,
    // Matches the server's default policy.
    passwordRequirements: [
      PasswordRequirement(
        description: passwordRequirement,
        validator: (p) => p.length >= 8 && p.trim() == p,
      ),
    ],
  );

  /// Checks an invite code before signing up, so [email] may create an
  /// account and joins the household. Returns the household's name.
  Future<String> redeemInvite(String email, String inviteCode) =>
      _client.signUp.redeemInvite(email.trim(), inviteCode);

  /// Signs out and removes the cached data, so the next user of the device
  /// sees nothing of this one.
  Future<void> signOut() async {
    _signingOut = true;
    try {
      await forgetPushToken(_client, _db);
      await _client.auth.signOutDevice();
      await _forgetLocalData();
    } finally {
      _signingOut = false;
    }
  }

  var _signingOut = false;
  Future<void>? _ending;

  /// Called when this device stopped being signed in. Unless the user signed
  /// out on purpose, the sign-in ended by itself (refresh token expired or
  /// revoked): the cache is cleared but changes not yet sent are kept for
  /// when the same user signs in again ([KeptChanges], NEST-57). Calls
  /// made while this runs share it.
  Future<void> signInEnded() {
    if (_signingOut) return Future.value();
    return _ending ??= _endedByItself().whenComplete(() => _ending = null);
  }

  Future<void> _endedByItself() async {
    await SocialSignInRepository.signOutGoogle();
    await KeptChanges(_db).keepAndForget();
  }

  Future<bool>? _checking;

  /// Asks the server whether this device's sign-in still holds (see
  /// [SignInCheck]). A dead sign-in (refresh token expired or revoked) is
  /// signed out and its cached data removed, so the app shows sign-in.
  /// Calls made while a check runs share it.
  Future<bool> checkSignIn() =>
      _checking ??= _checkSignIn().whenComplete(() => _checking = null);

  /// Deliberately not Serverpod's `validateAuthentication`: that forces a
  /// token refresh, which rotates the refresh token on every start and every
  /// return to the app. On a poor network the reply to such a refresh is
  /// easily lost when the phone is locked again, and the next refresh then
  /// signs the user out (NEST-52). This asks the server with the current
  /// access token instead; it is refreshed only when it is about to expire.
  Future<bool> _checkSignIn() async {
    if (!isSignedIn) return false;
    final bool accepted;
    try {
      accepted = await _client.modules.serverpod_auth_core.status.isSignedIn();
    } on Exception {
      // Offline, timed out or a server error: keep the sign-in for now.
      return true;
    }
    if (accepted && isSignedIn) return true;
    // The client already signs itself out when its refresh is refused;
    // otherwise the server no longer accepts this device's access token.
    if (isSignedIn) await _client.auth.signOutDevice();
    await signInEnded();
    return false;
  }

  /// Removes this phone's push token from the server (while still signed
  /// in), so the next user of the phone gets none of this user's pushes.
  /// Offline or on an older server it is simply forgotten locally.
  static Future<void> forgetPushToken(Client client, NestDatabase db) async {
    final token = await db.readValue(pushTokenKey);
    if (token == null) return;
    try {
      await client.notification
          .unregisterDevice(token)
          .timeout(const Duration(seconds: 5));
    } catch (_) {
      // The server forgets tokens FCM no longer accepts.
    }
    await db.writeValue(pushTokenKey, null);
  }

  Future<void> _forgetLocalData() async {
    await SocialSignInRepository.signOutGoogle();
    await _db.clearAll();
  }
}

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) => AuthRepository(
  ref.watch(nestClientProvider),
  ref.watch(nestDatabaseProvider),
);

/// Checks the sign-in with the server; overridden in tests.
@Riverpod(keepAlive: true)
SignInCheck signInCheck(Ref ref) =>
    ref.watch(authRepositoryProvider).checkSignIn;

/// Whether a user is signed in. Follows sign-in and sign-out.
@Riverpod(keepAlive: true)
class SignedIn extends _$SignedIn {
  @override
  bool build() {
    final auth = ref.watch(authRepositoryProvider);
    final changes = auth.authChanges;
    void listener() {
      final signedIn = changes.value != null;
      // The client also signs out by itself when the server refuses a
      // refresh; keep the unsent changes then too.
      if (state && !signedIn) unawaited(auth.signInEnded());
      state = signedIn;
    }

    changes.addListener(listener);
    ref.onDispose(() => changes.removeListener(listener));
    return changes.value != null;
  }
}
