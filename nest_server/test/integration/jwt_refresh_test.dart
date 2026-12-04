import 'package:nest_server/src/auth/jwt_refresh_endpoint.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_helpers.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given the JWT refresh endpoint (NEST-53)', (
    sessionBuilder,
    endpoints,
  ) {
    setUpAll(useTestAuthServices);

    Future<String> signIn() async {
      final session = sessionBuilder.build();
      final authUser = await AuthUser.db.insertRow(
        session,
        AuthUser(scopeNames: {}),
      );
      final tokens = await AuthServices.getTokenManager<JwtTokenManager>().jwt
          .createTokens(session, authUserId: authUser.id!, method: 'email');
      return tokens.refreshToken!;
    }

    Future<AuthSuccess> refresh(String token) => endpoints.jwtRefresh
        .refreshAccessToken(sessionBuilder, refreshToken: token);

    tearDown(JwtRefreshEndpoint.grace.clear);

    test('when a refresh reply was lost and the app retries with the same '
        'token, then it gets the same tokens and stays signed in', () async {
      final token = await signIn();

      final first = await refresh(token);
      final retry = await refresh(token);

      expect(retry.refreshToken, first.refreshToken);
      expect(retry.token, first.token);
      // The rotated token still works.
      final next = await refresh(first.refreshToken!);
      expect(next.refreshToken, isNot(first.refreshToken));
    });

    test('when two refreshes for the same token cross, then both succeed with '
        'the same tokens', () async {
      final token = await signIn();

      final results = await Future.wait([refresh(token), refresh(token)]);

      expect(results[0].refreshToken, results[1].refreshToken);
    });

    test('when the old token comes back after the grace window, then it is '
        'refused as before', () async {
      final token = await signIn();
      await refresh(token);
      JwtRefreshEndpoint.grace.clear();

      await expectLater(
        refresh(token),
        throwsA(isA<RefreshTokenInvalidSecretException>()),
      );
    });

    test('when a refresh fails, then the failure is not remembered', () async {
      await expectLater(
        refresh('not-a-token'),
        throwsA(isA<RefreshTokenMalformedException>()),
      );
      expect(JwtRefreshEndpoint.grace.length, 0);
    });
  });
}
