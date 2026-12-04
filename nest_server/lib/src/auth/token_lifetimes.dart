/// How long sign-in tokens last. Used by the JWT config in `server.dart` and
/// by the admin portal to tell which signed-in devices have expired.
abstract final class TokenLifetimes {
  /// One hour instead of Serverpod's 10 minutes: every refresh rotates the
  /// refresh token, so refreshing less often leaves fewer chances for a lost
  /// reply. Disabled users are still refused on every request
  /// (`NestUsers.require`).
  static const access = Duration(hours: 1);

  /// 90 days instead of Serverpod's 14 (NEST-55, decided by Thomas
  /// 2026-12-04): Hoomly is used in bursts, and a family member who did not
  /// open it for two weeks should not have to sign in again. Counted from
  /// the token's last use, so active users never notice. Disabled users are
  /// still refused on every request and an admin can still end sign-ins.
  static const refresh = Duration(days: 90);
}
