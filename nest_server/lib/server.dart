import 'dart:io';

import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/apple.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:serverpod_auth_idp_server/providers/google.dart';

import 'src/auth/token_lifetimes.dart';
import 'src/generated/serverpod.dart';
import 'src/services/admin_alerts.dart';
import 'src/services/built_in_catalog.dart';
import 'src/services/host_settings.dart';
import 'src/services/item_matcher.dart';
import 'src/services/nest_logging.dart';
import 'src/services/nest_metrics.dart';
import 'src/services/sign_up_policy.dart';
import 'src/services/task_reminders.dart';
import 'src/services/social_sign_in.dart';
import 'src/services/verification_mail.dart';
import 'src/web/web_app_config_route.dart';

/// The starting point of the Serverpod server.
void run(List<String> args) async {
  final pod = await createServerpod(args);
  await pod.start();
  await NestLogging.apply(pod);
  AdminAlerts.start(pod);
  TaskReminders.start(pod);

  final session = await pod.createSession();
  try {
    await BuiltInCatalog.sync(session);
    await ItemMatcher.refreshOwnItems(session);
    await SignUpPolicy.syncSuperAdmin(session);
  } finally {
    await session.close();
  }
}

/// Creates and configures the Nest [Serverpod] without starting it.
///
/// [configOverride] lets tools such as the seed command change the
/// configuration, e.g. to listen on free ports next to a running server.
Future<Serverpod> createServerpod(
  List<String> args, {
  ServerpodConfig Function(ServerpodConfig)? configOverride,
}) async {
  final pod = Serverpod(
    args,
    configOverride: configOverride,
    healthCheckHandler: NestMetrics.healthCheck,
  );
  if (HostSettings.googleClientSecret != null &&
      HostSettings.googleClient == null) {
    stderr.writeln(
      'googleClientSecret cannot be read; starting without Google sign-in.',
    );
  }

  // Initialize authentication services for the server.
  // Token managers will be used to validate and issue authentication keys,
  // and the identity providers will be the authentication options available for users.
  pod.initializeAuthServices(
    tokenManagerBuilders: [
      // Use JWT for authentication keys towards the server. Lifetimes: see
      // [TokenLifetimes]. A refresh whose reply was lost (bad network, app
      // suspended) used to sign the user out, because Serverpod treats the
      // retried, already rotated refresh token as stolen; the refresh
      // endpoint now gives the same answer until the new token is used, for
      // up to 24 hours (`RefreshGrace`).
      JwtConfigFromPasswords(
        accessTokenLifetime: TokenLifetimes.access,
        refreshTokenLifetime: TokenLifetimes.refresh,
      ),
    ],
    identityProviderBuilders: [
      // Email/password sign-in. Codes are emailed through Resend when a
      // `resendApiKey` is configured, otherwise written to the log.
      EmailIdpConfigFromPasswords(
        sendRegistrationVerificationCode:
            (
              session, {
              required email,
              required accountRequestId,
              required verificationCode,
              required transaction,
            }) => VerificationMail.sendRegistrationCode(
              session,
              email: email,
              code: verificationCode,
            ),
        sendPasswordResetVerificationCode:
            (
              session, {
              required email,
              required passwordResetRequestId,
              required verificationCode,
              required transaction,
            }) => VerificationMail.sendPasswordResetCode(
              session,
              email: email,
              code: verificationCode,
            ),
        // Creates the Nest profile; joins the household of a redeemed
        // invite code and applies the super-admin email.
        onAfterAccountCreated:
            (
              session, {
              required email,
              required authUserId,
              required emailAccountId,
              required transaction,
            }) => SignUpPolicy.afterAccountCreated(
              session,
              email: email,
              authUserId: authUserId,
              transaction: transaction,
            ),
      ),
      // Google and Apple sign-in, each only when the host configured it.
      if (HostSettings.googleClient case final client?)
        GoogleIdpConfig(
          clientSecret: client,
          onAfterGoogleAccountCreated:
              (session, authUser, account, {required transaction}) =>
                  SocialSignIn.recordNewIdentity(
                    session,
                    authUserId: authUser.id,
                    email: account.email,
                    // The provider only accepts verified Google emails.
                    emailVerified: true,
                  ),
        ),
      if (HostSettings.appleSignInEnabled)
        AppleIdpConfig(
          serviceIdentifier: HostSettings.appleServiceId!,
          bundleIdentifier: HostSettings.appleBundleId,
          redirectUri:
              'https://${pod.config.apiServer.publicHost}/auth/apple/callback',
          teamId: HostSettings.appleTeamId!,
          keyId: HostSettings.appleKeyId!,
          key: HostSettings.appleKey!,
          onAfterAppleAccountCreated:
              (session, authUser, account, {required transaction}) =>
                  SocialSignIn.recordNewIdentity(
                    session,
                    authUserId: authUser.id,
                    email: account.email,
                    emailVerified: account.isEmailVerified ?? false,
                  ),
        ),
    ],
  );

  // File storage (recipe photos) lives in Postgres, so the database backup
  // includes it and hosts need no extra volume.
  pod.addCloudStorage(DatabaseCloudStorage('private'));
  pod.addCloudStorage(DatabaseCloudStorage('public'));

  // The admin portal, when built into web/admin, on its own host name
  // (`adminDomain`), so hosts can put it behind an access check. Added
  // before the site, which answers every other host name.
  final adminApp = Directory('web/admin');
  final adminDomain = HostSettings.adminDomain;
  if (adminApp.existsSync() &&
      adminDomain != null &&
      pod.config.webServer != null) {
    pod.webServer.addRoute(
      WebAppConfigRoute(
        pod.config.apiServer,
        cookieAuth: pod.config.authCookie != null,
        host: adminDomain,
      ),
      WebAppConfigRoute.servedAt,
    );
    pod.webServer.addRoute(
      FlutterRoute(adminApp, enableWasmHeaders: false, host: adminDomain),
    );
  }

  // The family app is mobile only. Every other host name gets a small static
  // site from web/site: a page telling visitors to install the app, the
  // privacy policy, and the config.json the app reads to find the API when a
  // user types this web address instead of the API's.
  final site = Directory('web/site');
  if (pod.config.webServer != null) {
    pod.webServer.addRoute(
      WebAppConfigRoute(pod.config.apiServer, cookieAuth: false),
      WebAppConfigRoute.servedAt,
    );
    if (site.existsSync()) {
      pod.webServer.addRoute(FlutterRoute(site, enableWasmHeaders: false));
    }
  }

  return pod;
}

/// Configuration for command-line tools (seed, set-admin-password): free
/// ports and no future calls, so they run next to a running server.
ServerpodConfig toolConfig(ServerpodConfig config) {
  ServerConfig freePort(ServerConfig config) => ServerConfig(
    port: 0,
    publicScheme: config.publicScheme,
    publicHost: config.publicHost,
    publicPort: config.publicPort,
  );

  return config.copyWith(
    apiServer: freePort(config.apiServer),
    insightsServer: config.insightsServer == null
        ? null
        : freePort(config.insightsServer!),
    webServer: config.webServer == null ? null : freePort(config.webServer!),
    futureCallExecutionEnabled: false,
  );
}
