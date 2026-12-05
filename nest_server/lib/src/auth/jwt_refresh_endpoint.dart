import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import 'refresh_grace.dart';
import 'refresh_log.dart';

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
///
/// The same refresh token presented again gets the same result instead of
/// signing the user out, until the new token is used or for 24 hours
/// (`RefreshGrace`, NEST-53). Every refresh writes one log line with its
/// outcome (`RefreshLog`, NEST-54).
class JwtRefreshEndpoint extends RefreshJwtTokensEndpoint {
  /// Shared by all requests of this server process.
  static final grace = RefreshGrace<AuthSuccess>(
    nextToken: (success) => success.refreshToken,
  );

  /// Creates a new token pair for the given [refreshToken]; the same token
  /// sent again gets the same pair until the new one is used. Throws the
  /// `RefreshToken…Exception`s of [RefreshJwtTokensEndpoint.refreshAccessToken].
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  @unauthenticatedClientCall
  Future<AuthSuccess> refreshAccessToken(
    Session session, {
    String? refreshToken,
  }) async {
    final stopwatch = Stopwatch()..start();
    // The admin portal sends its refresh token in an HttpOnly cookie, and
    // cookie replies must set the new cookie on each response: no grace.
    final cookie = refreshToken == null || session.isWebAuthCookieRequest;
    final tokenId = refreshToken == null
        ? null
        : RefreshLog.tokenId(refreshToken);
    // Looked up before the refresh, since a refused token's row is deleted
    // by it. Only done by the call that really refreshes: a grace hit takes
    // the user from the remembered result.
    UuidValue? authUserId;
    Future<void> lookUpUser() async {
      if (tokenId == null) return;
      authUserId = (await RefreshToken.db.findById(
        session,
        tokenId,
      ))?.authUserId;
    }

    void log(RefreshOutcome outcome, UuidValue? user) => RefreshLog.write(
      session,
      outcome: outcome,
      tokenId: tokenId,
      authUserId: user,
      duration: stopwatch.elapsed,
      cookie: cookie,
    );

    try {
      if (cookie) {
        await lookUpUser();
        final success = await super.refreshAccessToken(
          session,
          refreshToken: refreshToken,
        );
        log(RefreshOutcome.ok, success.authUserId);
        return success;
      }
      // Checked right before [RefreshGrace.run], with no await between.
      final graceHit = grace.remembers(refreshToken);
      final success = await grace.run(refreshToken, () async {
        await lookUpUser();
        return super.refreshAccessToken(session, refreshToken: refreshToken);
      });
      log(
        graceHit ? RefreshOutcome.graceHit : RefreshOutcome.ok,
        success.authUserId,
      );
      return success;
    } on Object catch (error) {
      log(RefreshOutcome.ofError(error), authUserId);
      rethrow;
    }
  }
}
