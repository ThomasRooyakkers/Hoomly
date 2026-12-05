/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'dart:typed_data' as _idt;
import 'package:http/http.dart' as _i85jenna;
import 'package:nest_client/src/protocol/admin/admin_alerts_overview.dart'
    as _i9fy7s0x;
import 'package:nest_client/src/protocol/admin/admin_audit_entry.dart'
    as _iu6tpcav;
import 'package:nest_client/src/protocol/admin/admin_backups.dart' as _imqa28ij;
import 'package:nest_client/src/protocol/admin/admin_check_result.dart'
    as _iipkabis;
import 'package:nest_client/src/protocol/admin/admin_household_detail.dart'
    as _igtn91et;
import 'package:nest_client/src/protocol/admin/admin_household_summary.dart'
    as _ik1o4tpa;
import 'package:nest_client/src/protocol/admin/admin_log_session.dart'
    as _ia00uqin;
import 'package:nest_client/src/protocol/admin/admin_log_session_detail.dart'
    as _i2u1a47g;
import 'package:nest_client/src/protocol/admin/admin_log_summary.dart'
    as _iebc61nc;
import 'package:nest_client/src/protocol/admin/admin_metrics.dart' as _idg4ah8z;
import 'package:nest_client/src/protocol/admin/admin_seasonal_settings.dart'
    as _ixsmj4wf;
import 'package:nest_client/src/protocol/admin/admin_security_event.dart'
    as _imgyvk57;
import 'package:nest_client/src/protocol/admin/admin_server_settings.dart'
    as _i2f9irpd;
import 'package:nest_client/src/protocol/admin/admin_system_health.dart'
    as _ijlhnrtu;
import 'package:nest_client/src/protocol/admin/admin_update_status.dart'
    as _irjt87q3;
import 'package:nest_client/src/protocol/admin/admin_user_detail.dart'
    as _ipa82702;
import 'package:nest_client/src/protocol/admin/admin_user_summary.dart'
    as _iavs2480;
import 'package:nest_client/src/protocol/admin/metrics_range.dart' as _ibnynawp;
import 'package:nest_client/src/protocol/admin/security_event_type.dart'
    as _idkhix7n;
import 'package:nest_client/src/protocol/household_feature.dart' as _iejl7hre;
import 'package:nest_client/src/protocol/household_invite.dart' as _iidsgy2i;
import 'package:nest_client/src/protocol/household_member.dart' as _ihqqoxyh;
import 'package:nest_client/src/protocol/household_status.dart' as _iluf117q;
import 'package:nest_client/src/protocol/meals/meal_plan_entry.dart'
    as _i0zriapn;
import 'package:nest_client/src/protocol/meals/meal_plan_event.dart'
    as _i5lx2h1m;
import 'package:nest_client/src/protocol/meals/meal_slot.dart' as _iebxn6ex;
import 'package:nest_client/src/protocol/membership_role.dart' as _ilauueau;
import 'package:nest_client/src/protocol/my_household.dart' as _itexq6j2;
import 'package:nest_client/src/protocol/nest_user.dart' as _i7k4hj0f;
import 'package:nest_client/src/protocol/push/notification_settings.dart'
    as _i6se7d3u;
import 'package:nest_client/src/protocol/push/push_platform.dart' as _ifnt3u2y;
import 'package:nest_client/src/protocol/recipes/recipe.dart' as _iexyob0t;
import 'package:nest_client/src/protocol/recipes/recipe_event.dart'
    as _im8ua6et;
import 'package:nest_client/src/protocol/seasonal/seasonal_mode.dart'
    as _i9oeyims;
import 'package:nest_client/src/protocol/seasonal/seasonal_theme_dates.dart'
    as _i1fv2hze;
import 'package:nest_client/src/protocol/server_ping.dart' as _i4l166nw;
import 'package:nest_client/src/protocol/shopping/added_shopping_items.dart'
    as _i2y92sha;
import 'package:nest_client/src/protocol/shopping/catalog_item.dart'
    as _it9evoh8;
import 'package:nest_client/src/protocol/shopping/new_shopping_item.dart'
    as _iw62wp9a;
import 'package:nest_client/src/protocol/shopping/shopping_event.dart'
    as _ik38nayf;
import 'package:nest_client/src/protocol/shopping/shopping_item.dart'
    as _ihcj2s21;
import 'package:nest_client/src/protocol/shopping/shopping_item_status.dart'
    as _iobprl20;
import 'package:nest_client/src/protocol/shopping/shopping_list.dart'
    as _i9yltxrs;
import 'package:nest_client/src/protocol/shopping/store.dart' as _i4n9gtf6;
import 'package:nest_client/src/protocol/sign_in_methods.dart' as _ijxp9n8s;
import 'package:nest_client/src/protocol/tasks/task.dart' as _ipqeu8zh;
import 'package:nest_client/src/protocol/tasks/task_event.dart' as _i8pjkixi;
import 'package:nest_client/src/protocol/watchlist/tmdb_title.dart'
    as _ixjtjk6s;
import 'package:nest_client/src/protocol/watchlist/watch_status.dart'
    as _il5sz4vj;
import 'package:nest_client/src/protocol/watchlist/watch_type.dart'
    as _i6tleezo;
import 'package:nest_client/src/protocol/watchlist/watchlist_event.dart'
    as _ie3oji7z;
import 'package:nest_client/src/protocol/watchlist/watchlist_item.dart'
    as _it1jqm16;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Sign in with Apple, available when the host configured an Apple key
/// (see `HostSettings.appleSignInEnabled`). Follows [SocialSignIn]'s rules.
/// {@category Endpoint}
class EndpointAppleIdp extends _iaic.EndpointAppleIdpBase {
  EndpointAppleIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'appleIdp';

  /// Signs in with Apple's identity token and authorization code. A new
  /// account needs [inviteCode] on an invite-only server.
  _ida.Future<_iacc.AuthSuccess> signIn({
    required String identityToken,
    required String authorizationCode,
    required bool isNativeApplePlatformSignIn,
    String? firstName,
    String? lastName,
    String? inviteCode,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'appleIdp',
    'signIn',
    {
      'identityToken': identityToken,
      'authorizationCode': authorizationCode,
      'isNativeApplePlatformSignIn': isNativeApplePlatformSignIn,
      'firstName': firstName,
      'lastName': lastName,
      'inviteCode': inviteCode,
    },
  );

  /// Links an Apple ID to the signed-in account (see [SocialSignIn.link]).
  _ida.Future<void> link({
    required String identityToken,
    required String authorizationCode,
    required bool isNativeApplePlatformSignIn,
  }) => caller.callServerEndpoint<void>(
    'appleIdp',
    'link',
    {
      'identityToken': identityToken,
      'authorizationCode': authorizationCode,
      'isNativeApplePlatformSignIn': isNativeApplePlatformSignIn,
    },
  );

  /// The auth module's sign-in, under the same rules (without an invite).
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String identityToken,
    required String authorizationCode,
    required bool isNativeApplePlatformSignIn,
    String? firstName,
    String? lastName,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'appleIdp',
    'login',
    {
      'identityToken': identityToken,
      'authorizationCode': authorizationCode,
      'isNativeApplePlatformSignIn': isNativeApplePlatformSignIn,
      'firstName': firstName,
      'lastName': lastName,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'appleIdp',
    'hasAccount',
    {},
  );
}

/// By extending [EmailIdpBaseEndpoint], the email identity provider endpoints
/// are made available on the server and enable the corresponding sign-in widget
/// on the client.
///
/// Sign-ins, failed sign-ins, sign-ups and password resets are recorded as
/// [SecurityEvent]s for the admin portal.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// On an invite-only server, registration needs a redeemed invite code
  /// (see [SignUpPolicy]).
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// Google sign-in, available when the host configured a Google client
/// (see `HostSettings.googleClientSecret`). Follows [SocialSignIn]'s rules.
/// {@category Endpoint}
class EndpointGoogleIdp extends _iaic.EndpointGoogleIdpBase {
  EndpointGoogleIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'googleIdp';

  /// Signs in with a Google ID token. A new account needs [inviteCode] on
  /// an invite-only server.
  _ida.Future<_iacc.AuthSuccess> signIn({
    required String idToken,
    String? accessToken,
    String? inviteCode,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'googleIdp',
    'signIn',
    {
      'idToken': idToken,
      'accessToken': accessToken,
      'inviteCode': inviteCode,
    },
  );

  /// Links a Google account to the signed-in account (see
  /// [SocialSignIn.link]).
  _ida.Future<void> link({
    required String idToken,
    String? accessToken,
  }) => caller.callServerEndpoint<void>(
    'googleIdp',
    'link',
    {
      'idToken': idToken,
      'accessToken': accessToken,
    },
  );

  /// The auth module's sign-in, under the same rules (without an invite).
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String idToken,
    required String? accessToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'googleIdp',
    'login',
    {
      'idToken': idToken,
      'accessToken': accessToken,
    },
  );

  /// The web flow, under the same rules (without an invite).
  @override
  _ida.Future<_iacc.AuthSuccess> loginWithCode({
    required String code,
    required String codeVerifier,
    required String redirectUri,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'googleIdp',
    'loginWithCode',
    {
      'code': code,
      'codeVerifier': codeVerifier,
      'redirectUri': redirectUri,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'googleIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
///
/// The same refresh token presented again gets the same result instead of
/// signing the user out, until the new token is used or for 24 hours
/// (`RefreshGrace`, NEST-53). Every refresh writes one log line with its
/// outcome (`RefreshLog`, NEST-54).
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken]; the same token
  /// sent again gets the same pair until the new one is used. Throws the
  /// `RefreshToken…Exception`s of [RefreshJwtTokensEndpoint.refreshAccessToken].
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Alerts for the admin portal (see [AdminAlerts]).
/// {@category Endpoint}
class EndpointAdminAlerts extends _isc.EndpointRef {
  EndpointAdminAlerts(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'adminAlerts';

  /// Open alerts and those resolved in the last 30 days, newest first.
  _ida.Future<_i9fy7s0x.AdminAlertsOverview> overview() =>
      caller.callServerEndpoint<_i9fy7s0x.AdminAlertsOverview>(
        'adminAlerts',
        'overview',
        {},
      );
}

/// The admin audit log, newest first.
/// {@category Endpoint}
class EndpointAdminAudit extends _isc.EndpointRef {
  EndpointAdminAudit(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'adminAudit';

  /// Up to [limit] entries (1–200, default 50) older than [beforeId], or the newest
  /// when [beforeId] is null.
  _ida.Future<List<_iu6tpcav.AdminAuditEntry>> entries({
    int? beforeId,
    int? limit,
  }) => caller.callServerEndpoint<List<_iu6tpcav.AdminAuditEntry>>(
    'adminAudit',
    'entries',
    {
      'beforeId': beforeId,
      'limit': limit,
    },
  );
}

/// Backups page of the admin portal. The backup job itself runs in its own
/// container (deploy/backup) and writes `backup_run` rows.
/// {@category Endpoint}
class EndpointAdminBackups extends _isc.EndpointRef {
  EndpointAdminBackups(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'adminBackups';

  /// The most recent runs and a pending "Back up now".
  _ida.Future<_imqa28ij.AdminBackups> overview() =>
      caller.callServerEndpoint<_imqa28ij.AdminBackups>(
        'adminBackups',
        'overview',
        {},
      );

  /// Asks the backup job to back up now. Does nothing new while an earlier
  /// request is still waiting.
  _ida.Future<_imqa28ij.AdminBackups> requestBackup() =>
      caller.callServerEndpoint<_imqa28ij.AdminBackups>(
        'adminBackups',
        'requestBackup',
        {},
      );
}

/// Household management for the admin portal. Metadata and counts only.
/// {@category Endpoint}
class EndpointAdminHouseholds extends _isc.EndpointRef {
  EndpointAdminHouseholds(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'adminHouseholds';

  /// All households with member counts and owner names.
  _ida.Future<List<_ik1o4tpa.AdminHouseholdSummary>> list() =>
      caller.callServerEndpoint<List<_ik1o4tpa.AdminHouseholdSummary>>(
        'adminHouseholds',
        'list',
        {},
      );

  /// One household: members, invite, features and how much data it holds.
  _ida.Future<_igtn91et.AdminHouseholdDetail> detail(int householdId) =>
      caller.callServerEndpoint<_igtn91et.AdminHouseholdDetail>(
        'adminHouseholds',
        'detail',
        {'householdId': householdId},
      );

  /// Creates an empty household with all features and an invite code, for
  /// a new family. The first person to join with the code becomes its owner.
  _ida.Future<_igtn91et.AdminHouseholdDetail> create(String name) =>
      caller.callServerEndpoint<_igtn91et.AdminHouseholdDetail>(
        'adminHouseholds',
        'create',
        {'name': name},
      );

  /// Suspends or reactivates a household.
  _ida.Future<_ik1o4tpa.AdminHouseholdSummary> setStatus(
    int householdId,
    _iluf117q.HouseholdStatus status,
  ) => caller.callServerEndpoint<_ik1o4tpa.AdminHouseholdSummary>(
    'adminHouseholds',
    'setStatus',
    {
      'householdId': householdId,
      'status': status,
    },
  );

  /// Renames a household.
  _ida.Future<_igtn91et.AdminHouseholdDetail> rename(
    int householdId,
    String name,
  ) => caller.callServerEndpoint<_igtn91et.AdminHouseholdDetail>(
    'adminHouseholds',
    'rename',
    {
      'householdId': householdId,
      'name': name,
    },
  );

  /// Switches features on or off for a household.
  _ida.Future<_igtn91et.AdminHouseholdDetail> setFeatures(
    int householdId,
    List<_iejl7hre.HouseholdFeature> features,
  ) => caller.callServerEndpoint<_igtn91et.AdminHouseholdDetail>(
    'adminHouseholds',
    'setFeatures',
    {
      'householdId': householdId,
      'features': features,
    },
  );

  /// Creates a new invite code, replacing any previous one.
  _ida.Future<_igtn91et.AdminHouseholdDetail> createInvite(int householdId) =>
      caller.callServerEndpoint<_igtn91et.AdminHouseholdDetail>(
        'adminHouseholds',
        'createInvite',
        {'householdId': householdId},
      );

  /// Removes the current invite code.
  _ida.Future<_igtn91et.AdminHouseholdDetail> revokeInvite(int householdId) =>
      caller.callServerEndpoint<_igtn91et.AdminHouseholdDetail>(
        'adminHouseholds',
        'revokeInvite',
        {'householdId': householdId},
      );

  /// Makes a member an owner or an owner a member. The last owner of a
  /// household stays owner.
  _ida.Future<_igtn91et.AdminHouseholdDetail> setMemberRole(
    int householdId,
    int userId,
    _ilauueau.MembershipRole role,
  ) => caller.callServerEndpoint<_igtn91et.AdminHouseholdDetail>(
    'adminHouseholds',
    'setMemberRole',
    {
      'householdId': householdId,
      'userId': userId,
      'role': role,
    },
  );
}

/// The Logs and Security pages of the admin portal. Reads Serverpod's
/// session logs (failed and slow calls, see `NestLogging`) and Nest's
/// security events. All text is redacted (emails masked, codes hidden) on
/// the server, before it reaches the browser.
/// {@category Endpoint}
class EndpointAdminLogs extends _isc.EndpointRef {
  EndpointAdminLogs(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'adminLogs';

  /// Logged calls, newest first: up to [limit] (1–200, default 50) older
  /// than [beforeId]. [errorsOnly] and [slowOnly] filter; [call] keeps calls
  /// whose `endpoint.method` contains it.
  _ida.Future<List<_ia00uqin.AdminLogSession>> sessions({
    bool? errorsOnly,
    bool? slowOnly,
    String? call,
    int? beforeId,
    int? limit,
  }) => caller.callServerEndpoint<List<_ia00uqin.AdminLogSession>>(
    'adminLogs',
    'sessions',
    {
      'errorsOnly': errorsOnly,
      'slowOnly': slowOnly,
      'call': call,
      'beforeId': beforeId,
      'limit': limit,
    },
  );

  /// One logged call with its stack trace and messages.
  _ida.Future<_i2u1a47g.AdminLogSessionDetail> session(int id) =>
      caller.callServerEndpoint<_i2u1a47g.AdminLogSessionDetail>(
        'adminLogs',
        'session',
        {'id': id},
      );

  /// Security events, newest first, optionally of one [type].
  _ida.Future<List<_imgyvk57.AdminSecurityEvent>> securityEvents({
    _idkhix7n.SecurityEventType? type,
    int? beforeId,
    int? limit,
  }) => caller.callServerEndpoint<List<_imgyvk57.AdminSecurityEvent>>(
    'adminLogs',
    'securityEvents',
    {
      'type': type,
      'beforeId': beforeId,
      'limit': limit,
    },
  );

  /// Counts over the last 24 hours and the retention settings.
  _ida.Future<_iebc61nc.AdminLogSummary> summary() =>
      caller.callServerEndpoint<_iebc61nc.AdminLogSummary>(
        'adminLogs',
        'summary',
        {},
      );
}

/// Trends for the Overview page: server load from Serverpod's health checks
/// and errors and slow calls from the logs. Measures only, no household
/// data.
/// {@category Endpoint}
class EndpointAdminMetrics extends _isc.EndpointRef {
  EndpointAdminMetrics(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'adminMetrics';

  _ida.Future<_idg4ah8z.AdminMetrics> metrics(_ibnynawp.MetricsRange range) =>
      caller.callServerEndpoint<_idg4ah8z.AdminMetrics>(
        'adminMetrics',
        'metrics',
        {'range': range},
      );
}

/// Holiday decorations in the apps, for the admin portal's Server page.
/// {@category Endpoint}
class EndpointAdminSeasonal extends _isc.EndpointRef {
  EndpointAdminSeasonal(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'adminSeasonal';

  _ida.Future<_ixsmj4wf.AdminSeasonalSettings> settings() =>
      caller.callServerEndpoint<_ixsmj4wf.AdminSeasonalSettings>(
        'adminSeasonal',
        'settings',
        {},
      );

  /// Saves the mode, themes and (API level 16) the dates of each theme;
  /// [themeDates] null keeps the saved dates. Audited.
  _ida.Future<_ixsmj4wf.AdminSeasonalSettings> save(
    _i9oeyims.SeasonalMode mode,
    List<String> enabledThemes,
    String? alwaysTheme, [
    List<_i1fv2hze.SeasonalThemeDates>? themeDates,
  ]) => caller.callServerEndpoint<_ixsmj4wf.AdminSeasonalSettings>(
    'adminSeasonal',
    'save',
    {
      'mode': mode,
      'enabledThemes': enabledThemes,
      'alwaysTheme': alwaysTheme,
      'themeDates': themeDates,
    },
  );
}

/// System health for the admin portal: versions, database, disk, counts,
/// configuration and the last backups. No household content.
/// {@category Endpoint}
class EndpointAdminSystem extends _isc.EndpointRef {
  EndpointAdminSystem(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'adminSystem';

  _ida.Future<_ijlhnrtu.AdminSystemHealth> health() =>
      caller.callServerEndpoint<_ijlhnrtu.AdminSystemHealth>(
        'adminSystem',
        'health',
        {},
      );

  /// The settings this server runs with. Secrets are never returned, only
  /// whether they are set.
  _ida.Future<_i2f9irpd.AdminServerSettings> settings() =>
      caller.callServerEndpoint<_i2f9irpd.AdminServerSettings>(
        'adminSystem',
        'settings',
        {},
      );

  /// Sends a test email to the signed-in admin's own address, to check the
  /// mail settings. Audited.
  _ida.Future<_iipkabis.AdminCheckResult> sendTestMail() =>
      caller.callServerEndpoint<_iipkabis.AdminCheckResult>(
        'adminSystem',
        'sendTestMail',
        {},
      );

  /// Searches the film data once, to check the TMDB key.
  _ida.Future<_iipkabis.AdminCheckResult> testFilmData() =>
      caller.callServerEndpoint<_iipkabis.AdminCheckResult>(
        'adminSystem',
        'testFilmData',
        {},
      );

  /// This server's version against the newest published release.
  _ida.Future<_irjt87q3.AdminUpdateStatus> updateStatus() =>
      caller.callServerEndpoint<_irjt87q3.AdminUpdateStatus>(
        'adminSystem',
        'updateStatus',
        {},
      );
}

/// User management for the admin portal. Metadata only.
/// {@category Endpoint}
class EndpointAdminUsers extends _isc.EndpointRef {
  EndpointAdminUsers(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'adminUsers';

  /// All users with their email and number of households.
  _ida.Future<List<_iavs2480.AdminUserSummary>> list() =>
      caller.callServerEndpoint<List<_iavs2480.AdminUserSummary>>(
        'adminUsers',
        'list',
        {},
      );

  /// One user: households, sign-in methods and signed-in devices.
  _ida.Future<_ipa82702.AdminUserDetail> detail(int userId) =>
      caller.callServerEndpoint<_ipa82702.AdminUserDetail>(
        'adminUsers',
        'detail',
        {'userId': userId},
      );

  /// Disables or re-enables a user. Disabled users can no longer use Nest,
  /// and disabling signs them out on every device. An admin cannot disable
  /// themselves.
  _ida.Future<_iavs2480.AdminUserSummary> setDisabled(
    int userId,
    bool disabled,
  ) => caller.callServerEndpoint<_iavs2480.AdminUserSummary>(
    'adminUsers',
    'setDisabled',
    {
      'userId': userId,
      'disabled': disabled,
    },
  );

  /// Signs a user out on every device, e.g. after a lost phone. Their
  /// account keeps working; they sign in again. Not for the admin's own
  /// account (the portal would sign itself out).
  _ida.Future<_ipa82702.AdminUserDetail> signOutEverywhere(int userId) =>
      caller.callServerEndpoint<_ipa82702.AdminUserDetail>(
        'adminUsers',
        'signOutEverywhere',
        {'userId': userId},
      );
}

/// Public health check. Not household-scoped and returns no household data.
/// {@category Endpoint}
class EndpointHealth extends _isc.EndpointRef {
  EndpointHealth(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'health';

  /// Returns the server time, version, API levels and sign-up mode, so the
  /// app can show it is connected, check that it is a compatible Nest server
  /// ask for an invite code when signing up needs one, and show the holiday
  /// decorations the super-admin switched on.
  _ida.Future<_i4l166nw.ServerPing> ping() =>
      caller.callServerEndpoint<_i4l166nw.ServerPing>(
        'health',
        'ping',
        {},
      );
}

/// Households, memberships and invite codes.
/// {@category Endpoint}
class EndpointHousehold extends _isc.EndpointRef {
  EndpointHousehold(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'household';

  /// Active households the signed-in user belongs to, sorted by name.
  _ida.Future<List<_itexq6j2.MyHousehold>> listMine() =>
      caller.callServerEndpoint<List<_itexq6j2.MyHousehold>>(
        'household',
        'listMine',
        {},
      );

  /// Creates a household with the signed-in user as owner.
  _ida.Future<_itexq6j2.MyHousehold> create(String name) =>
      caller.callServerEndpoint<_itexq6j2.MyHousehold>(
        'household',
        'create',
        {'name': name},
      );

  /// A household the signed-in user belongs to.
  _ida.Future<_itexq6j2.MyHousehold> get(int householdId) =>
      caller.callServerEndpoint<_itexq6j2.MyHousehold>(
        'household',
        'get',
        {'householdId': householdId},
      );

  /// Members of a household, owners first, then by name.
  _ida.Future<List<_ihqqoxyh.HouseholdMember>> members(int householdId) =>
      caller.callServerEndpoint<List<_ihqqoxyh.HouseholdMember>>(
        'household',
        'members',
        {'householdId': householdId},
      );

  /// Renames a household. Owners only.
  _ida.Future<_itexq6j2.MyHousehold> rename(
    int householdId,
    String name,
  ) => caller.callServerEndpoint<_itexq6j2.MyHousehold>(
    'household',
    'rename',
    {
      'householdId': householdId,
      'name': name,
    },
  );

  /// Switches features on or off for a household. Owners only.
  _ida.Future<_itexq6j2.MyHousehold> setFeatures(
    int householdId,
    List<_iejl7hre.HouseholdFeature> features,
  ) => caller.callServerEndpoint<_itexq6j2.MyHousehold>(
    'household',
    'setFeatures',
    {
      'householdId': householdId,
      'features': features,
    },
  );

  /// Chooses which meals besides dinner the household plans (breakfast,
  /// lunch). Owners only. Meals already planned in a slot that is switched
  /// off are kept, but not shown.
  _ida.Future<_itexq6j2.MyHousehold> setMealSlots(
    int householdId,
    List<_iebxn6ex.MealSlot> slots,
  ) => caller.callServerEndpoint<_itexq6j2.MyHousehold>(
    'household',
    'setMealSlots',
    {
      'householdId': householdId,
      'slots': slots,
    },
  );

  /// Creates a new invite code, replacing any previous one. Owners only.
  _ida.Future<_iidsgy2i.HouseholdInvite> createInvite(int householdId) =>
      caller.callServerEndpoint<_iidsgy2i.HouseholdInvite>(
        'household',
        'createInvite',
        {'householdId': householdId},
      );

  /// Removes the current invite code. Owners only.
  _ida.Future<void> revokeInvite(int householdId) =>
      caller.callServerEndpoint<void>(
        'household',
        'revokeInvite',
        {'householdId': householdId},
      );

  /// Joins the household that owns [code] as a member.
  _ida.Future<_itexq6j2.MyHousehold> join(String code) =>
      caller.callServerEndpoint<_itexq6j2.MyHousehold>(
        'household',
        'join',
        {'code': code},
      );

  /// Leaves a household. The last owner cannot leave while others remain.
  _ida.Future<void> leave(int householdId) => caller.callServerEndpoint<void>(
    'household',
    'leave',
    {'householdId': householdId},
  );
}

/// The household's meal plan: per day a dinner (and breakfast and lunch
/// where the household switched them on), from the recipe library or free
/// text. Every change is also sent to [watch], so all members see it live.
/// {@category Endpoint}
class EndpointMealPlan extends _isc.EndpointRef {
  EndpointMealPlan(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'mealPlan';

  /// Meals planned on the days from [from] up to (not including) [to].
  _ida.Future<List<_i0zriapn.MealPlanEntry>> entries(
    int householdId,
    DateTime from,
    DateTime to,
  ) => caller.callServerEndpoint<List<_i0zriapn.MealPlanEntry>>(
    'mealPlan',
    'entries',
    {
      'householdId': householdId,
      'from': from,
      'to': to,
    },
  );

  /// Plans a meal, or changes a planned one (when [entry] has an id),
  /// including moving it to another day.
  ///
  /// There is one meal per day and slot: a meal already planned there is
  /// replaced (a new entry takes its place and id; a moved one removes it).
  /// Returns every entry that changed.
  _ida.Future<_i5lx2h1m.MealPlanEvent> save(
    int householdId,
    _i0zriapn.MealPlanEntry entry,
  ) => caller.callServerEndpoint<_i5lx2h1m.MealPlanEvent>(
    'mealPlan',
    'save',
    {
      'householdId': householdId,
      'entry': entry,
    },
  );

  /// Swaps the meal [entryId] with the meal of the same slot on [toDate]:
  /// the two days exchange their meals (recipe or text, servings and note).
  /// When nothing is planned on [toDate], the meal moves there. Returns
  /// every entry that changed. Since API level 13.
  _ida.Future<_i5lx2h1m.MealPlanEvent> swap(
    int householdId,
    int entryId,
    DateTime toDate,
  ) => caller.callServerEndpoint<_i5lx2h1m.MealPlanEvent>(
    'mealPlan',
    'swap',
    {
      'householdId': householdId,
      'entryId': entryId,
      'toDate': toDate,
    },
  );

  /// Removes a planned meal.
  _ida.Future<void> remove(
    int householdId,
    int entryId,
  ) => caller.callServerEndpoint<void>(
    'mealPlan',
    'remove',
    {
      'householdId': householdId,
      'entryId': entryId,
    },
  );

  /// Changes to the household's meal plan as they happen. The app loads
  /// the weeks it shows first and then applies these events.
  _ida.Stream<_i5lx2h1m.MealPlanEvent> watch(int householdId) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_i5lx2h1m.MealPlanEvent>,
        _i5lx2h1m.MealPlanEvent
      >(
        'mealPlan',
        'watch',
        {'householdId': householdId},
        {},
      );
}

/// The signed-in user's phones and notification switches (2.0, NEST-49).
/// Not household-scoped: everything here belongs to the caller only.
/// {@category Endpoint}
class EndpointNotification extends _isc.EndpointRef {
  EndpointNotification(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'notification';

  /// Registers this phone's FCM token for the caller. A token that was
  /// registered for another user (the phone changed hands) moves over.
  _ida.Future<void> registerDevice(
    String token,
    _ifnt3u2y.PushPlatform platform,
  ) => caller.callServerEndpoint<void>(
    'notification',
    'registerDevice',
    {
      'token': token,
      'platform': platform,
    },
  );

  /// Forgets this phone's token for the caller, e.g. before signing out.
  _ida.Future<void> unregisterDevice(String token) =>
      caller.callServerEndpoint<void>(
        'notification',
        'unregisterDevice',
        {'token': token},
      );

  /// The caller's switches; both on until changed.
  _ida.Future<_i6se7d3u.NotificationSettings> settings() =>
      caller.callServerEndpoint<_i6se7d3u.NotificationSettings>(
        'notification',
        'settings',
        {},
      );

  /// Saves the caller's switches.
  _ida.Future<_i6se7d3u.NotificationSettings> saveSettings(
    _i6se7d3u.NotificationSettings settings,
  ) => caller.callServerEndpoint<_i6se7d3u.NotificationSettings>(
    'notification',
    'saveSettings',
    {'settings': settings},
  );
}

/// The signed-in user's own profile. Not household-scoped.
/// {@category Endpoint}
class EndpointProfile extends _isc.EndpointRef {
  EndpointProfile(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'profile';

  /// Returns the signed-in user, creating the Nest profile on first use.
  _ida.Future<_i7k4hj0f.NestUser> me() =>
      caller.callServerEndpoint<_i7k4hj0f.NestUser>(
        'profile',
        'me',
        {},
      );

  /// Updates the signed-in user's name and language.
  _ida.Future<_i7k4hj0f.NestUser> updateMe(
    String name,
    String locale,
  ) => caller.callServerEndpoint<_i7k4hj0f.NestUser>(
    'profile',
    'updateMe',
    {
      'name': name,
      'locale': locale,
    },
  );

  /// How the signed-in user can sign in, for linking Google and Apple in
  /// the app.
  _ida.Future<_ijxp9n8s.SignInMethods> signInMethods() =>
      caller.callServerEndpoint<_ijxp9n8s.SignInMethods>(
        'profile',
        'signInMethods',
        {},
      );

  /// Deletes the signed-in user's account and signs them out everywhere.
  ///
  /// A household where they are the only member is deleted with all its
  /// data. In a household that has other members, the longest-standing
  /// member becomes owner when the user was its last owner. Tasks assigned
  /// to them go back to anyone and their name disappears from items they
  /// added (the relations set those to null). A Sign in with Apple link is
  /// revoked at Apple, as Apple requires.
  _ida.Future<void> deleteMe() => caller.callServerEndpoint<void>(
    'profile',
    'deleteMe',
    {},
  );
}

/// The household's recipe library, with ingredients, steps and a photo.
/// Every change is also sent to [watch], so all members see it live.
///
/// Photos are kept in the server's private file storage, which is stored
/// in Postgres (so the database backup includes them), and only handed out
/// through [photo], after the guard.
/// {@category Endpoint}
class EndpointRecipe extends _isc.EndpointRef {
  EndpointRecipe(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'recipe';

  /// All of the household's recipes with their ingredients and steps.
  _ida.Future<List<_iexyob0t.Recipe>> recipes(int householdId) =>
      caller.callServerEndpoint<List<_iexyob0t.Recipe>>(
        'recipe',
        'recipes',
        {'householdId': householdId},
      );

  /// Creates a recipe (when [recipe] has no id) or saves its changes. The
  /// ingredients and steps are replaced by those of [recipe], numbered in
  /// the order given. The photo and favourite flag are not changed here
  /// (see [setPhoto] and [setFavorite]).
  _ida.Future<_iexyob0t.Recipe> save(
    int householdId,
    _iexyob0t.Recipe recipe,
  ) => caller.callServerEndpoint<_iexyob0t.Recipe>(
    'recipe',
    'save',
    {
      'householdId': householdId,
      'recipe': recipe,
    },
  );

  /// Marks a recipe as a favourite of the household, or not.
  _ida.Future<_iexyob0t.Recipe> setFavorite(
    int householdId,
    int recipeId,
    bool favorite,
  ) => caller.callServerEndpoint<_iexyob0t.Recipe>(
    'recipe',
    'setFavorite',
    {
      'householdId': householdId,
      'recipeId': recipeId,
      'favorite': favorite,
    },
  );

  /// Replaces a recipe's photo with [photo] (a JPEG, PNG or WebP image of
  /// at most [maxPhotoBytes]), or removes it when [photo] is null.
  _ida.Future<_iexyob0t.Recipe> setPhoto(
    int householdId,
    int recipeId,
    _idt.ByteData? photo,
  ) => caller.callServerEndpoint<_iexyob0t.Recipe>(
    'recipe',
    'setPhoto',
    {
      'householdId': householdId,
      'recipeId': recipeId,
      'photo': photo,
    },
  );

  /// The photo of a recipe, or null when it has none.
  _ida.Future<_idt.ByteData?> photo(
    int householdId,
    int recipeId,
  ) => caller.callServerEndpoint<_idt.ByteData?>(
    'recipe',
    'photo',
    {
      'householdId': householdId,
      'recipeId': recipeId,
    },
  );

  /// Deletes a recipe with its photo. Meal plans and shopping items that
  /// came from it keep their own copy of what they need.
  _ida.Future<void> remove(
    int householdId,
    int recipeId,
  ) => caller.callServerEndpoint<void>(
    'recipe',
    'remove',
    {
      'householdId': householdId,
      'recipeId': recipeId,
    },
  );

  /// Changes to the household's recipes as they happen. The app loads the
  /// recipes first and then applies these events.
  _ida.Stream<_im8ua6et.RecipeEvent> watch(int householdId) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_im8ua6et.RecipeEvent>,
        _im8ua6et.RecipeEvent
      >(
        'recipe',
        'watch',
        {'householdId': householdId},
        {},
      );
}

/// Shopping lists, stores, the catalog and the items on the lists.
///
/// Every change is also sent to [watch], so all members see it live.
/// {@category Endpoint}
class EndpointShopping extends _isc.EndpointRef {
  EndpointShopping(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'shopping';

  /// The household's shopping lists, oldest first. Creates a first list
  /// (named in the caller's language) when the household has none yet.
  _ida.Future<List<_i9yltxrs.ShoppingList>> lists(int householdId) =>
      caller.callServerEndpoint<List<_i9yltxrs.ShoppingList>>(
        'shopping',
        'lists',
        {'householdId': householdId},
      );

  /// Creates a list (when [list] has no id) or renames it and changes its
  /// members.
  _ida.Future<_i9yltxrs.ShoppingList> saveList(
    int householdId,
    _i9yltxrs.ShoppingList list,
  ) => caller.callServerEndpoint<_i9yltxrs.ShoppingList>(
    'shopping',
    'saveList',
    {
      'householdId': householdId,
      'list': list,
    },
  );

  /// Deletes a list and its items. The last list cannot be deleted.
  _ida.Future<void> deleteList(
    int householdId,
    int listId,
  ) => caller.callServerEndpoint<void>(
    'shopping',
    'deleteList',
    {
      'householdId': householdId,
      'listId': listId,
    },
  );

  /// The household's stores, sorted by name.
  _ida.Future<List<_i4n9gtf6.Store>> stores(int householdId) =>
      caller.callServerEndpoint<List<_i4n9gtf6.Store>>(
        'shopping',
        'stores',
        {'householdId': householdId},
      );

  /// Creates a store (when [store] has no id) or updates it.
  _ida.Future<_i4n9gtf6.Store> saveStore(
    int householdId,
    _i4n9gtf6.Store store,
  ) => caller.callServerEndpoint<_i4n9gtf6.Store>(
    'shopping',
    'saveStore',
    {
      'householdId': householdId,
      'store': store,
    },
  );

  /// Deletes a store. Items limited to it become "any store" items when it
  /// was their only store.
  _ida.Future<void> deleteStore(
    int householdId,
    int storeId,
  ) => caller.callServerEndpoint<void>(
    'shopping',
    'deleteStore',
    {
      'householdId': householdId,
      'storeId': storeId,
    },
  );

  /// The built-in catalog plus the household's own items.
  _ida.Future<List<_it9evoh8.CatalogItem>> catalog(int householdId) =>
      caller.callServerEndpoint<List<_it9evoh8.CatalogItem>>(
        'shopping',
        'catalog',
        {'householdId': householdId},
      );

  /// All items on all of the household's lists.
  _ida.Future<List<_ihcj2s21.ShoppingItem>> items(int householdId) =>
      caller.callServerEndpoint<List<_ihcj2s21.ShoppingItem>>(
        'shopping',
        'items',
        {'householdId': householdId},
      );

  /// Puts an item on a list as "to buy".
  ///
  /// Without a catalog item id, [NewShoppingItem.name] is matched against the
  /// catalog (in both languages); an unknown name becomes one of the
  /// household's own catalog items. An item that is already on the list
  /// (also under Recently used) is moved to "to buy" instead of duplicated.
  _ida.Future<_ihcj2s21.ShoppingItem> addItem(
    int householdId,
    int listId,
    _iw62wp9a.NewShoppingItem newItem,
  ) => caller.callServerEndpoint<_ihcj2s21.ShoppingItem>(
    'shopping',
    'addItem',
    {
      'householdId': householdId,
      'listId': listId,
      'newItem': newItem,
    },
  );

  /// Puts several items on a list as "to buy", e.g. a recipe's
  /// ingredients. Like [addItem], but items that are already to buy are
  /// skipped (their spec is left alone). [sourceRecipeId] (one of the
  /// household's recipes) is noted on the items that are added.
  _ida.Future<_i2y92sha.AddedShoppingItems> addItems(
    int householdId,
    int listId,
    List<_iw62wp9a.NewShoppingItem> newItems,
    int? sourceRecipeId,
  ) => caller.callServerEndpoint<_i2y92sha.AddedShoppingItems>(
    'shopping',
    'addItems',
    {
      'householdId': householdId,
      'listId': listId,
      'newItems': newItems,
      'sourceRecipeId': sourceRecipeId,
    },
  );

  /// Changes an item's spec and stores.
  _ida.Future<_ihcj2s21.ShoppingItem> updateItem(
    int householdId,
    int itemId,
    String spec,
    List<int> storeIds,
  ) => caller.callServerEndpoint<_ihcj2s21.ShoppingItem>(
    'shopping',
    'updateItem',
    {
      'householdId': householdId,
      'itemId': itemId,
      'spec': spec,
      'storeIds': storeIds,
    },
  );

  /// Moves an item between "to buy" and "recently used".
  _ida.Future<_ihcj2s21.ShoppingItem> setItemStatus(
    int householdId,
    int itemId,
    _iobprl20.ShoppingItemStatus status,
  ) => caller.callServerEndpoint<_ihcj2s21.ShoppingItem>(
    'shopping',
    'setItemStatus',
    {
      'householdId': householdId,
      'itemId': itemId,
      'status': status,
    },
  );

  /// Removes an item from its list entirely (also from Recently used).
  _ida.Future<void> removeItem(
    int householdId,
    int itemId,
  ) => caller.callServerEndpoint<void>(
    'shopping',
    'removeItem',
    {
      'householdId': householdId,
      'itemId': itemId,
    },
  );

  /// Changes to the household's shopping data as they happen. The app loads
  /// the full data first and then applies these events.
  _ida.Stream<_ik38nayf.ShoppingEvent> watch(int householdId) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_ik38nayf.ShoppingEvent>,
        _ik38nayf.ShoppingEvent
      >(
        'shopping',
        'watch',
        {'householdId': householdId},
        {},
      );
}

/// Sign-up with a household invite code, before the account exists. Not
/// household-scoped: access is granted by the invite code itself.
/// {@category Endpoint}
class EndpointSignUp extends _isc.EndpointRef {
  EndpointSignUp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'signUp';

  /// Lets [email] create an account and join the household of
  /// [inviteCode] once it exists. Returns the household's name.
  _ida.Future<String> redeemInvite(
    String email,
    String inviteCode,
  ) => caller.callServerEndpoint<String>(
    'signUp',
    'redeemInvite',
    {
      'email': email,
      'inviteCode': inviteCode,
    },
  );
}

/// The household's tasks. Every change is also sent to [watch], so all
/// members see it live.
/// {@category Endpoint}
class EndpointTask extends _isc.EndpointRef {
  EndpointTask(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'task';

  /// Open tasks, and tasks done in the last [doneTasksKept].
  _ida.Future<List<_ipqeu8zh.Task>> tasks(int householdId) =>
      caller.callServerEndpoint<List<_ipqeu8zh.Task>>(
        'task',
        'tasks',
        {'householdId': householdId},
      );

  /// Creates a task (when [task] has no id) or changes its title, notes,
  /// assignee, due date and time, and recurrence.
  _ida.Future<_ipqeu8zh.Task> save(
    int householdId,
    _ipqeu8zh.Task task,
  ) => caller.callServerEndpoint<_ipqeu8zh.Task>(
    'task',
    'save',
    {
      'householdId': householdId,
      'task': task,
    },
  );

  /// Checks a task off or reopens it.
  ///
  /// Completing a recurring task creates its next occurrence, due on the
  /// first step after both its due date and [today] (the caller's calendar
  /// day). Reopening it removes that occurrence again unless it was done
  /// as well. Returns every task that changed.
  _ida.Future<_i8pjkixi.TaskEvent> setDone(
    int householdId,
    int taskId,
    bool done,
    DateTime today,
  ) => caller.callServerEndpoint<_i8pjkixi.TaskEvent>(
    'task',
    'setDone',
    {
      'householdId': householdId,
      'taskId': taskId,
      'done': done,
      'today': today,
    },
  );

  /// Deletes a task.
  _ida.Future<void> remove(
    int householdId,
    int taskId,
  ) => caller.callServerEndpoint<void>(
    'task',
    'remove',
    {
      'householdId': householdId,
      'taskId': taskId,
    },
  );

  /// Changes to the household's tasks as they happen. The app loads the
  /// tasks first and then applies these events.
  _ida.Stream<_i8pjkixi.TaskEvent> watch(int householdId) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_i8pjkixi.TaskEvent>,
        _i8pjkixi.TaskEvent
      >(
        'task',
        'watch',
        {'householdId': householdId},
        {},
      );
}

/// The household's watchlist of films and series. Titles are found through
/// the server's film data ([TmdbService]); the app never calls TMDB itself.
/// Every change is also sent to [watch], so all members see it live.
/// {@category Endpoint}
class EndpointWatchlist extends _isc.EndpointRef {
  EndpointWatchlist(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'watchlist';

  /// Every title on the household's watchlist, oldest first.
  _ida.Future<List<_it1jqm16.WatchlistItem>> items(int householdId) =>
      caller.callServerEndpoint<List<_it1jqm16.WatchlistItem>>(
        'watchlist',
        'items',
        {'householdId': householdId},
      );

  /// Films and series matching [query], in the caller's language.
  _ida.Future<List<_ixjtjk6s.TmdbTitle>> search(
    int householdId,
    String query,
  ) => caller.callServerEndpoint<List<_ixjtjk6s.TmdbTitle>>(
    'watchlist',
    'search',
    {
      'householdId': householdId,
      'query': query,
    },
  );

  /// Adds a title to the watchlist with the film data's details. A title
  /// already on the list is returned as it is.
  _ida.Future<_it1jqm16.WatchlistItem> add(
    int householdId,
    _i6tleezo.WatchType type,
    int tmdbId,
  ) => caller.callServerEndpoint<_it1jqm16.WatchlistItem>(
    'watchlist',
    'add',
    {
      'householdId': householdId,
      'type': type,
      'tmdbId': tmdbId,
    },
  );

  /// Moves a title to Want to watch, Watching or Watched.
  _ida.Future<_it1jqm16.WatchlistItem> setStatus(
    int householdId,
    int itemId,
    _il5sz4vj.WatchStatus status,
  ) => caller.callServerEndpoint<_it1jqm16.WatchlistItem>(
    'watchlist',
    'setStatus',
    {
      'householdId': householdId,
      'itemId': itemId,
      'status': status,
    },
  );

  /// Sets the household's own rating (1–5 stars), or clears it with null.
  _ida.Future<_it1jqm16.WatchlistItem> setRating(
    int householdId,
    int itemId,
    int? rating,
  ) => caller.callServerEndpoint<_it1jqm16.WatchlistItem>(
    'watchlist',
    'setRating',
    {
      'householdId': householdId,
      'itemId': itemId,
      'rating': rating,
    },
  );

  /// Takes a title off the watchlist.
  _ida.Future<void> remove(
    int householdId,
    int itemId,
  ) => caller.callServerEndpoint<void>(
    'watchlist',
    'remove',
    {
      'householdId': householdId,
      'itemId': itemId,
    },
  );

  /// Changes to the household's watchlist as they happen. The app loads
  /// [items] first and then applies these events.
  _ida.Stream<_ie3oji7z.WatchlistEvent> watch(int householdId) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_ie3oji7z.WatchlistEvent>,
        _ie3oji7z.WatchlistEvent
      >(
        'watchlist',
        'watch',
        {'householdId': householdId},
        {},
      );
}

class Modules {
  Modules(Client client) {
    serverpod_auth_idp = _iaic.Caller(client);
    serverpod_auth_core = _iacc.Caller(client);
  }

  late final _iaic.Caller serverpod_auth_idp;

  late final _iacc.Caller serverpod_auth_core;
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       ) {
    appleIdp = EndpointAppleIdp(this);
    emailIdp = EndpointEmailIdp(this);
    googleIdp = EndpointGoogleIdp(this);
    jwtRefresh = EndpointJwtRefresh(this);
    adminAlerts = EndpointAdminAlerts(this);
    adminAudit = EndpointAdminAudit(this);
    adminBackups = EndpointAdminBackups(this);
    adminHouseholds = EndpointAdminHouseholds(this);
    adminLogs = EndpointAdminLogs(this);
    adminMetrics = EndpointAdminMetrics(this);
    adminSeasonal = EndpointAdminSeasonal(this);
    adminSystem = EndpointAdminSystem(this);
    adminUsers = EndpointAdminUsers(this);
    health = EndpointHealth(this);
    household = EndpointHousehold(this);
    mealPlan = EndpointMealPlan(this);
    notification = EndpointNotification(this);
    profile = EndpointProfile(this);
    recipe = EndpointRecipe(this);
    shopping = EndpointShopping(this);
    signUp = EndpointSignUp(this);
    task = EndpointTask(this);
    watchlist = EndpointWatchlist(this);
    modules = Modules(this);
  }

  late final EndpointAppleIdp appleIdp;

  late final EndpointEmailIdp emailIdp;

  late final EndpointGoogleIdp googleIdp;

  late final EndpointJwtRefresh jwtRefresh;

  late final EndpointAdminAlerts adminAlerts;

  late final EndpointAdminAudit adminAudit;

  late final EndpointAdminBackups adminBackups;

  late final EndpointAdminHouseholds adminHouseholds;

  late final EndpointAdminLogs adminLogs;

  late final EndpointAdminMetrics adminMetrics;

  late final EndpointAdminSeasonal adminSeasonal;

  late final EndpointAdminSystem adminSystem;

  late final EndpointAdminUsers adminUsers;

  late final EndpointHealth health;

  late final EndpointHousehold household;

  late final EndpointMealPlan mealPlan;

  late final EndpointNotification notification;

  late final EndpointProfile profile;

  late final EndpointRecipe recipe;

  late final EndpointShopping shopping;

  late final EndpointSignUp signUp;

  late final EndpointTask task;

  late final EndpointWatchlist watchlist;

  late final Modules modules;

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'appleIdp': appleIdp,
    'emailIdp': emailIdp,
    'googleIdp': googleIdp,
    'jwtRefresh': jwtRefresh,
    'adminAlerts': adminAlerts,
    'adminAudit': adminAudit,
    'adminBackups': adminBackups,
    'adminHouseholds': adminHouseholds,
    'adminLogs': adminLogs,
    'adminMetrics': adminMetrics,
    'adminSeasonal': adminSeasonal,
    'adminSystem': adminSystem,
    'adminUsers': adminUsers,
    'health': health,
    'household': household,
    'mealPlan': mealPlan,
    'notification': notification,
    'profile': profile,
    'recipe': recipe,
    'shopping': shopping,
    'signUp': signUp,
    'task': task,
    'watchlist': watchlist,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
