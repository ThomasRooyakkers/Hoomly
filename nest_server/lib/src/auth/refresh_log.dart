import 'dart:convert';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

/// What happened to a token refresh, as written to the log (NEST-54).
enum RefreshOutcome {
  ok('ok'),
  graceHit('grace-hit'),
  expired('expired'),
  invalidSecret('invalid-secret'),
  notFound('not-found'),
  malformed('malformed'),
  error('error');

  const RefreshOutcome(this.label);

  final String label;

  static RefreshOutcome ofError(Object error) => switch (error) {
    RefreshTokenExpiredException() => expired,
    RefreshTokenInvalidSecretException() => invalidSecret,
    RefreshTokenNotFoundException() => notFound,
    RefreshTokenMalformedException() => malformed,
    _ => RefreshOutcome.error,
  };
}

/// One log line per token refresh, so a device's chain of refreshes can be
/// followed in the admin portal's Logs page: the refresh token id stays the
/// same for a signed-in device while its secret rotates. Never logs the
/// token or its secrets.
abstract final class RefreshLog {
  /// The id part of a Serverpod refresh token (`sajrt:<id>:<fixed>:<rotating>`,
  /// base64), or `null` when [refreshToken] is not in that form. Serverpod's
  /// own parser is internal; a test keeps this one in step with it.
  static UuidValue? tokenId(String refreshToken) {
    final parts = refreshToken.split(':');
    if (parts.length != 4 || parts.first != 'sajrt') return null;
    try {
      return UuidValue.fromByteList(base64Decode(parts[1]));
    } on Object {
      return null;
    }
  }

  /// Receives every line as well; for tests (test sessions keep no logs).
  static void Function(String message, LogLevel level)? onWrite;

  /// Writes the line for one refresh: info when it succeeded, warning when
  /// the token was refused.
  static void write(
    Session session, {
    required RefreshOutcome outcome,
    required UuidValue? tokenId,
    required UuidValue? authUserId,
    required Duration duration,
    bool cookie = false,
  }) {
    final line = message(
      outcome: outcome,
      tokenId: tokenId,
      authUserId: authUserId,
      duration: duration,
      cookie: cookie,
    );
    final level = switch (outcome) {
      RefreshOutcome.ok || RefreshOutcome.graceHit => LogLevel.info,
      _ => LogLevel.warning,
    };
    session.log(line, level: level);
    onWrite?.call(line, level);
  }

  static String message({
    required RefreshOutcome outcome,
    required UuidValue? tokenId,
    required UuidValue? authUserId,
    required Duration duration,
    bool cookie = false,
  }) =>
      'Token refresh: outcome=${outcome.label} '
      'token=${tokenId?.uuid ?? '-'} user=${authUserId?.uuid ?? '-'} '
      '${cookie ? 'via=cookie ' : ''}ms=${duration.inMilliseconds}';
}
