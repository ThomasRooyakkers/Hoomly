import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/host_settings.dart';
import '../services/push/push_notifications.dart';
import '../services/seasonal_themes.dart';

/// Nest server version reported by the health check.
const nestServerVersion = '0.23.0';

/// API level of this server. Raise it when endpoints or models change in a
/// way an app may depend on; the app compares it with the level it needs.
///
/// 1: phases 0–2 (no levels reported). 2: bring your own backend.
/// 3: tasks. 4: recipes, adding several shopping items at once.
/// 5: meal planning, meal slots per household. 6: watchlist.
/// 7: admin portal (users, system health, backups, audit log).
/// 8: deleting your own account. 9: Google and Apple sign-in.
/// 10: linking Google and Apple to an account. 11: admin portal management
/// (household and user detail, server settings). 12: a household's default
/// store (`Store.isDefault`). 13: swapping planned meals (`mealPlan.swap`).
/// 14: holiday decorations (`ServerPing.seasonalMode`, `adminSeasonal`).
/// 15: push notifications (`ServerPing.pushNotifications`, `notification`).
/// 16: holiday dates set on the server (`adminSeasonal.save` takes
/// `themeDates`); the ping sends the theme that is on as `always`.
/// 17: task due and overdue reminders (`NotificationSettings.taskDue`).
const nestApiVersion = 17;

/// Oldest app API level this server still works with. Raise it only when a
/// change breaks older apps.
const nestMinClientApiVersion = 1;

/// Public health check. Not household-scoped and returns no household data.
class HealthEndpoint extends Endpoint {
  /// Returns the server time, version, API levels and sign-up mode, so the
  /// app can show it is connected, check that it is a compatible Nest server
  /// ask for an invite code when signing up needs one, and show the holiday
  /// decorations the super-admin switched on.
  Future<ServerPing> ping(Session session) async {
    final (seasonalMode, seasonalThemes) = SeasonalThemes.forPing(
      await SeasonalThemes.current(session),
      DateTime.now(),
    );
    return ServerPing(
      serverTime: DateTime.now().toUtc(),
      version: nestServerVersion,
      apiVersion: nestApiVersion,
      minClientApiVersion: nestMinClientApiVersion,
      signUpMode: HostSettings.signUpMode,
      googleServerClientId: HostSettings.googleServerClientId,
      appleSignIn: HostSettings.appleSignInEnabled,
      seasonalMode: seasonalMode,
      seasonalThemes: seasonalThemes,
      pushNotifications: PushNotifications.reported,
    );
  }
}
