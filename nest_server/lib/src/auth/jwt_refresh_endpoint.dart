import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import 'refresh_grace.dart';

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
///
/// The same refresh token presented again within a minute gets the same
/// result instead of signing the user out (`RefreshGrace`, NEST-53).
class JwtRefreshEndpoint extends RefreshJwtTokensEndpoint {
  /// Shared by all requests of this server process.
  static final grace = RefreshGrace<AuthSuccess>();

  /// Creates a new token pair for the given [refreshToken]; the same token
  /// sent again within a minute gets the same pair. Throws the
  /// `RefreshToken…Exception`s of [RefreshJwtTokensEndpoint.refreshAccessToken].
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  @unauthenticatedClientCall
  Future<AuthSuccess> refreshAccessToken(
    Session session, {
    String? refreshToken,
  }) {
    // The admin portal sends its refresh token in an HttpOnly cookie, and
    // cookie replies must set the new cookie on each response: unchanged.
    if (refreshToken == null || session.isWebAuthCookieRequest) {
      return super.refreshAccessToken(session, refreshToken: refreshToken);
    }
    return grace.run(
      refreshToken,
      () => super.refreshAccessToken(session, refreshToken: refreshToken),
    );
  }
}
