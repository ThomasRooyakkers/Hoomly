import 'dart:convert';

import 'package:crypto/crypto.dart';

/// Makes a token refresh idempotent for a short time (NEST-53).
///
/// Serverpod rotates the refresh token on every refresh and, when an older
/// token comes back, treats it as stolen and deletes the sign-in. On a bad
/// network that happens to honest clients: the reply to a successful refresh
/// is lost and the app retries with the same token, or two refreshes for the
/// same token cross. Within [window] the same token therefore gets the same
/// result: a concurrent call waits for the first one, a later call gets its
/// answer again. After [window] the old token is refused as before.
///
/// Tokens are only kept as a SHA-256 hash, never as text. Failed refreshes
/// are not remembered, so the next try reaches Serverpod again. Kept in
/// memory: each Hoomly server is one process, and a restart only loses the
/// window.
class RefreshGrace<T> {
  RefreshGrace({
    this.window = const Duration(seconds: 60),
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final Duration window;
  final DateTime Function() _clock;
  final _entries = <String, ({Future<T> result, DateTime at})>{};

  /// Number of remembered refreshes; for tests.
  int get length => _entries.length;

  /// Forgets every remembered refresh; for tests.
  void clear() => _entries.clear();

  /// Whether [run] would reuse an earlier result for [refreshToken].
  bool remembers(String refreshToken) {
    _dropExpired(_clock());
    return _entries.containsKey(_key(refreshToken));
  }

  /// Returns the result of [refresh] for [refreshToken], reusing the result
  /// of an earlier call with the same token within [window].
  Future<T> run(String refreshToken, Future<T> Function() refresh) {
    final now = _clock();
    _dropExpired(now);

    final key = _key(refreshToken);
    final known = _entries[key];
    if (known != null) return known.result;

    final result = refresh();
    _entries[key] = (result: result, at: now);
    // Errors are passed on to every caller, but not remembered.
    result.then<void>(
      (_) {},
      onError: (Object _) {
        if (identical(_entries[key]?.result, result)) _entries.remove(key);
      },
    );
    return result;
  }

  void _dropExpired(DateTime now) =>
      _entries.removeWhere((_, e) => now.difference(e.at) >= window);

  static String _key(String refreshToken) =>
      sha256.convert(utf8.encode(refreshToken)).toString();
}
