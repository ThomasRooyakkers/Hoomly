import 'dart:async';

import 'package:drift/drift.dart' show DatabaseConnection;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nest_client/nest_client.dart';
import 'package:nest_flutter/core/notifications/push_messaging.dart';
import 'package:nest_flutter/core/notifications/push_registration.dart';
import 'package:nest_flutter/features/calendar/data/calendar_gateway.dart';
import 'package:nest_flutter/features/calendar/domain/calendar_logic.dart';
import 'package:nest_flutter/features/calendar/presentation/calendar_providers.dart';
import 'package:nest_flutter/features/settings/data/notification_repository.dart';
import 'package:nest_flutter/app/nest_app.dart';
import 'package:nest_flutter/core/backend/nest_client.dart';
import 'package:nest_flutter/core/backend/server_health_repository.dart';
import 'package:nest_flutter/core/database/nest_database.dart';
import 'package:nest_flutter/core/household/household_repository.dart';
import 'package:nest_flutter/core/server/server_address.dart';
import 'package:nest_flutter/core/server/server_check.dart';
import 'package:nest_flutter/core/server/server_compatibility.dart';
import 'package:nest_flutter/core/server/server_session.dart';
import 'package:nest_flutter/features/auth/data/auth_repository.dart';
import 'package:nest_flutter/features/auth/data/social_sign_in_repository.dart';
import 'package:nest_flutter/features/settings/data/profile_repository.dart';
import 'package:nest_flutter/features/tasks/presentation/task_providers.dart';

import 'fake_meal_plan_server.dart';
import 'fake_recipe_server.dart';
import 'fake_shopping_server.dart';
import 'fake_task_server.dart';
import 'fake_watchlist_server.dart';

class FakeProfileRepository implements ProfileRepository {
  FakeProfileRepository(this.user);

  NestUser user;

  @override
  Future<NestUser> me() async => user;

  @override
  Future<NestUser> update({
    required String name,
    required String locale,
  }) async => user = user.copyWith(name: name.trim(), locale: locale);

  var deleted = false;
  var methods = SignInMethods(email: true, google: true, apple: false);

  @override
  Future<SignInMethods> signInMethods() async => methods;

  @override
  Future<void> deleteAccount() async => deleted = true;
}

class FakeHouseholdRepository implements HouseholdRepository {
  FakeHouseholdRepository(this.households, {this.memberList = const []});

  List<MyHousehold> households;
  List<HouseholdMember> memberList;
  var _nextId = 100;

  @override
  Future<List<MyHousehold>> listMine() async => households;

  @override
  Future<MyHousehold> create(String name) async {
    final created = myHousehold(_nextId++, name.trim(), MembershipRole.owner);
    households = [...households, created];
    return created;
  }

  @override
  Future<MyHousehold> join(String code) async =>
      throw NestException(code: NestErrorCode.invalidInviteCode);

  @override
  Future<List<HouseholdMember>> members(int householdId) async => memberList;

  @override
  Future<HouseholdInvite> createInvite(int householdId) async =>
      throw UnimplementedError();

  @override
  Future<void> revokeInvite(int householdId) async {}

  @override
  Future<MyHousehold> rename(int householdId, String name) async =>
      throw UnimplementedError();

  @override
  Future<MyHousehold> setMealSlots(
    int householdId,
    List<MealSlot> slots,
  ) async {
    final index = households.indexWhere((h) => h.household.id == householdId);
    final updated = households[index].copyWith(
      household: households[index].household.copyWith(mealSlots: slots),
    );
    households = [...households]..[index] = updated;
    return updated;
  }

  @override
  Future<void> leave(int householdId) async {}
}

class FakeHealthRepository implements ServerHealthRepository {
  FakeHealthRepository({
    this.apiVersion = appApiVersion,
    this.minClientApiVersion = 1,
    this.signUpMode = SignUpMode.inviteOnly,
    this.googleServerClientId,
    this.appleSignIn,
    this.seasonalMode,
    this.seasonalThemes,
    this.pushNotifications,
  });

  final bool? pushNotifications;
  final SeasonalMode? seasonalMode;
  final List<String>? seasonalThemes;
  final int? apiVersion;
  final int? minClientApiVersion;
  final SignUpMode? signUpMode;
  final String? googleServerClientId;
  final bool? appleSignIn;

  @override
  Future<ServerPing> ping() async => ServerPing(
    serverTime: DateTime.utc(2026),
    version: '0.2.0',
    apiVersion: apiVersion,
    minClientApiVersion: minClientApiVersion,
    signUpMode: signUpMode,
    googleServerClientId: googleServerClientId,
    appleSignIn: appleSignIn,
    seasonalMode: seasonalMode,
    seasonalThemes: seasonalThemes,
    pushNotifications: pushNotifications,
  );
}

/// Notification switches and registered tokens in memory.
class FakeNotificationRepository implements NotificationRepository {
  var current = NotificationSettings(taskAssigned: true, shoppingAdded: true);
  final registered = <String>[];

  @override
  Future<void> registerDevice(String token, PushPlatform platform) async =>
      registered.add(token);

  @override
  Future<NotificationSettings> settings() async => current;

  @override
  Future<NotificationSettings> save(NotificationSettings settings) async =>
      current = settings;
}

/// A build with push: permission is granted and the token is fixed.
class FakePushMessaging extends PushMessaging {
  FakePushMessaging({this.granted = true});

  final bool granted;
  final opens = StreamController<Map<String, String>>.broadcast();

  @override
  bool get available => true;

  @override
  PushPlatform get platform => PushPlatform.ios;

  @override
  Future<bool> requestPermission() async => granted;

  @override
  Future<bool> permissionGranted() async => granted;

  @override
  Future<String?> token() async => granted ? 'test-token' : null;

  @override
  Stream<String> get tokenRefresh => const Stream.empty();

  @override
  Stream<Map<String, String>> get opened => opens.stream;

  @override
  Future<Map<String, String>?> initialOpened() async => null;
}

/// Records Google and Apple sign-ins instead of talking to the providers.
class FakeSocialSignInRepository implements SocialSignInRepository {
  final calls = <(String, String?)>[];
  Object? error;

  @override
  Future<bool> signInWithGoogle({
    required String serverClientId,
    String? inviteCode,
    bool anotherAccount = false,
  }) async {
    calls.add((
      '${anotherAccount ? 'another google' : 'google'}:$serverClientId',
      inviteCode,
    ));
    if (error case final e?) throw e;
    return true;
  }

  @override
  Future<bool> signInWithApple({String? inviteCode}) async {
    calls.add(('apple', inviteCode));
    if (error case final e?) throw e;
    return true;
  }

  @override
  Future<bool> linkGoogle({required String serverClientId}) async {
    calls.add(('link google', null));
    if (error case final e?) throw e;
    return true;
  }

  @override
  Future<bool> linkApple() async {
    calls.add(('link apple', null));
    if (error case final e?) throw e;
    return true;
  }
}

/// Records server switches instead of restarting the app.
class FakeServerSwitcher implements ServerSwitcher {
  final switches = <ServerAddress>[];

  @override
  Future<void> switchTo(ServerAddress server, {Locale? locale}) async =>
      switches.add(server);
}

/// The server the tests are "connected" to.
const testServer = ServerAddress(
  label: 'nest.test',
  apiUrl: 'https://nest-api.test/',
);

NestUser testUser({String name = 'Thomas', String locale = 'en'}) => NestUser(
  id: 1,
  authUserId: UuidValue.fromString('0190f0a0-0000-7000-8000-000000000001'),
  name: name,
  locale: locale,
);

MyHousehold myHousehold(int id, String name, MembershipRole role) =>
    MyHousehold(
      household: Household(
        id: id,
        name: name,
        enabledFeatures: HouseholdFeature.values,
      ),
      role: role,
    );

/// An in-memory database for tests.
NestDatabase testDatabase() => NestDatabase(
  DatabaseConnection(
    NativeDatabase.memory(),
    closeStreamsSynchronously: true,
  ),
);

/// Pumps the whole app on a phone-sized screen with fake repositories and
/// an in-memory shopping server and database.
Future<ProviderContainer> pumpNestApp(
  WidgetTester tester, {
  bool signedIn = true,
  NestUser? user,
  FakeProfileRepository? profile,
  List<MyHousehold>? households,
  FakeHouseholdRepository? householdRepository,
  List<HouseholdMember> members = const [],
  Locale? deviceLocale,
  double textScale = 1,
  FakeShoppingServer? shoppingServer,
  FakeTaskServer? taskServer,
  FakeRecipeServer? recipeServer,
  FakeMealPlanServer? mealPlanServer,
  FakeWatchlistServer? watchlistServer,
  NestDatabase? database,
  FakeHealthRepository? health,
  FakeServerSwitcher? serverSwitcher,
  ServerChecker? serverChecker,
  FakeNestClient? client,
  FakeSocialSignInRepository? socialSignIn,
  DateTime Function()? clock,
  FakeNotificationRepository? notifications,
  PushMessaging? pushMessaging,
  FakeCalendarGateway? calendar,
}) async {
  tester.view.physicalSize = const Size(375, 812);
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  if (deviceLocale != null) {
    tester.platformDispatcher.localesTestValue = [deviceLocale];
  }
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearAllTestValues);

  final db = database ?? testDatabase();
  addTearDown(db.close);

  final container = ProviderContainer(
    retry: (_, _) => null,
    overrides: [
      // Serves the shopping endpoint from memory; the other repositories are
      // faked. The sign-in screen only hands it to EmailAuthController.
      nestClientProvider.overrideWithValue(
        client ??
            FakeNestClient(
              server: shoppingServer,
              taskServer: taskServer,
              recipeServer: recipeServer,
              mealPlanServer: mealPlanServer,
              watchlistServer: watchlistServer,
            ),
      ),
      nestDatabaseProvider.overrideWithValue(db),
      calendarGatewayProvider.overrideWithValue(
        calendar ?? FakeCalendarGateway(),
      ),
      notificationRepositoryProvider.overrideWithValue(
        notifications ?? FakeNotificationRepository(),
      ),
      pushMessagingProvider.overrideWithValue(
        pushMessaging ?? NoPushMessaging(),
      ),
      signedInProvider.overrideWithBuild((ref, notifier) => signedIn),
      // The app checks the sign-in with the server on start and resume.
      signInCheckProvider.overrideWithValue(() async => signedIn),
      profileRepositoryProvider.overrideWithValue(
        profile ?? FakeProfileRepository(user ?? testUser()),
      ),
      householdRepositoryProvider.overrideWithValue(
        householdRepository ??
            FakeHouseholdRepository(
              households ?? [myHousehold(1, 'Home', MembershipRole.owner)],
              memberList: members,
            ),
      ),
      serverHealthRepositoryProvider.overrideWithValue(
        health ?? FakeHealthRepository(),
      ),
      currentServerProvider.overrideWithValue(testServer),
      serverSwitcherProvider.overrideWithValue(
        serverSwitcher ?? FakeServerSwitcher(),
      ),
      if (serverChecker != null)
        serverCheckerProvider.overrideWithValue(serverChecker),
      if (clock != null) clockProvider.overrideWithValue(clock),
      googleIosClientProvider.overrideWithValue('ios-client'),
      socialSignInRepositoryProvider.overrideWithValue(
        socialSignIn ?? FakeSocialSignInRepository(),
      ),
    ],
  );
  addTearDown(container.dispose);

  await tester.pumpWidget(
    UncontrolledProviderScope(container: container, child: const NestApp()),
  );
  await tester.pumpAndSettle();
  await flushEmailDebounce(tester);
  return container;
}

/// The sign-in controller validates the email 500 ms after each change;
/// let that timer fire so no timers are pending when a test ends.
Future<void> flushEmailDebounce(WidgetTester tester) =>
    tester.pump(const Duration(milliseconds: 600));

/// The settings and home screens have one main list view.
Finder get mainScrollable => find
    .descendant(of: find.byType(ListView), matching: find.byType(Scrollable))
    .first;

/// The phone's calendar in memory. Access starts as [initial]; asking
/// answers [answer].
class FakeCalendarGateway implements CalendarGateway {
  FakeCalendarGateway({
    CalendarAccess initial = CalendarAccess.unknown,
    this.answer = CalendarAccess.full,
    List<CalendarEvent> events = const [],
  }) : _access = initial,
       stored = events;

  CalendarAccess _access;
  final CalendarAccess answer;
  List<CalendarEvent> stored;

  /// Every "new event" screen opened: title, start, all-day and notes.
  final created =
      <({String? title, DateTime start, bool allDay, String? notes})>[];
  final opened = <String>[];
  var settingsOpened = 0;

  @override
  Future<CalendarAccess> access() async => _access;

  @override
  Future<CalendarAccess> requestAccess() async => _access = answer;

  @override
  Future<void> openSystemSettings() async => settingsOpened++;

  @override
  Future<List<DeviceCalendarInfo>> calendars() async => const [
    DeviceCalendarInfo(id: 'home', name: 'Home', accountName: 'iCloud'),
    DeviceCalendarInfo(id: 'work', name: 'Work', accountName: 'Exchange'),
  ];

  @override
  Future<List<CalendarEvent>> events(
    DateTime from,
    DateTime to, {
    List<String>? calendarIds,
  }) async => [
    for (final e in stored)
      if (e.start.isBefore(to) && e.end.isAfter(from)) e,
  ];

  @override
  Future<void> showNewEvent({
    String? title,
    required DateTime start,
    DateTime? end,
    bool isAllDay = false,
    String? description,
  }) async => created.add((
    title: title,
    start: start,
    allDay: isAllDay,
    notes: description,
  ));

  @override
  Future<void> showEvent(String id) async => opened.add(id);
}
