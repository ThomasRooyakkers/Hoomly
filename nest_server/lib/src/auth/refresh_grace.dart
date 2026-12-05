import 'dart:convert';

import 'package:crypto/crypto.dart';

/// Makes a token refresh idempotent until the client shows it got the answer
/// (NEST-53).
///
/// Serverpod rotates the refresh token on every refresh and, when an older
/// token comes back, treats it as stolen and deletes the sign-in. On a bad
/// network that happens to honest clients: the reply to a successful refresh
/// is lost (often because the phone was locked or the app went to the
/// background while it was on its way) and the app tries again with the same
/// token when it is opened again, possibly much later; or two refreshes for
/// the same token cross. So the same token gets the same result: a
/// concurrent call waits for the first one, a later call gets its answer
/// again.
///
/// This lasts until the client uses the new token (it then clearly has the
/// answer, and the old token is refused as before) or until [window] has
/// passed, whichever comes first. [nextToken] reads the new token from a
/// result; without it only [window] applies.
///
/// Tokens are only kept as a SHA-256 hash, never as text. Failed refreshes
/// are not remembered, so the next try reaches Serverpod again. Kept in
/// memory: each Hoomly server is one process, and a restart only loses the
/// remembered answers.
class RefreshGrace<T> {
  RefreshGrace({
    this.window = const Duration(hours: 24),
    this.nextToken,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final Duration window;

  /// Reads the new refresh token from a result.
  final String? Function(T result)? nextToken;
  final DateTime Function() _clock;
  final _entries = <String, ({Future<T> result, DateTime at})>{};

  /// Key of the entry whose result handed out a token, by that token's key.
  final _byNext = <String, String>{};

  /// Number of remembered refreshes; for tests.
  int get length => _entries.length;

  /// Forgets every remembered refresh; for tests.
  void clear() {
    _entries.clear();
    _byNext.clear();
  }

  /// Whether [run] would reuse an earlier result for [refreshToken].
  bool remembers(String refreshToken) {
    _dropExpired(_clock());
    return _entries.containsKey(_key(refreshToken));
  }

  /// Returns the result of [refresh] for [refreshToken], reusing the result
  /// of an earlier call with the same token while it is remembered.
  Future<T> run(String refreshToken, Future<T> Function() refresh) {
    final now = _clock();
    _dropExpired(now);

    final key = _key(refreshToken);
    final known = _entries[key];
    if (known != null) return known.result;

    // The client uses a token an earlier refresh handed out, so it got that
    // answer: the token before it no longer needs one.
    final previous = _byNext.remove(key);
    if (previous != null) _entries.remove(previous);

    final result = refresh();
    _entries[key] = (result: result, at: now);
    result.then<void>(
      (value) {
        final next = nextToken?.call(value);
        if (next != null && identical(_entries[key]?.result, result)) {
          _byNext[_key(next)] = key;
        }
      },
      // Errors are passed on to every caller, but not remembered.
      onError: (Object _) {
        if (identical(_entries[key]?.result, result)) _entries.remove(key);
      },
    );
    return result;
  }

  void _dropExpired(DateTime now) {
    _entries.removeWhere((_, e) => now.difference(e.at) >= window);
    _byNext.removeWhere((_, key) => !_entries.containsKey(key));
  }

  static String _key(String refreshToken) =>
      sha256.convert(utf8.encode(refreshToken)).toString();
}
