import 'package:flutter_test/flutter_test.dart';
import 'package:nest_client/nest_client.dart';
import 'package:nest_flutter/app/app_gate.dart';
import 'package:nest_flutter/core/database/nest_database.dart';
import 'package:nest_flutter/core/session/session_cache.dart';

import 'support/fakes.dart';

/// A server that cannot be reached until [online] is set.
class _FlakyProfileRepository extends FakeProfileRepository {
  _FlakyProfileRepository(super.user);

  var online = false;

  @override
  Future<NestUser> me() async {
    if (!online) throw ServerpodClientNetworkException('offline');
    return super.me();
  }
}

class _FlakyHouseholdRepository extends FakeHouseholdRepository {
  _FlakyHouseholdRepository(super.households);

  var online = false;

  @override
  Future<List<MyHousehold>> listMine() async {
    if (!online) throw ServerpodClientNetworkException('offline');
    return super.listMine();
  }
}

const _offlineNotice =
    "Offline. Showing your last saved data; Hoomly refreshes when you're "
    'back online.';

void main() {
  late NestDatabase db;
  late _FlakyProfileRepository profile;
  late _FlakyHouseholdRepository households;

  setUp(() {
    db = testDatabase();
    profile = _FlakyProfileRepository(testUser());
    households = _FlakyHouseholdRepository([
      myHousehold(1, 'Home', MembershipRole.owner),
    ]);
  });

  Future<void> fillCache() async {
    final cache = SessionCache(db);
    await cache.writeUser(testUser());
    await cache.writeHouseholds([myHousehold(1, 'Home', MembershipRole.owner)]);
  }

  testWidgets('a cold start offline opens the app from the cache', (
    tester,
  ) async {
    await tester.runAsync(fillCache);
    final container = await pumpNestApp(
      tester,
      database: db,
      profile: profile,
      householdRepository: households,
    );

    expect(container.read(appGateProvider), AppGate.ready);
    expect(find.text('Hi Thomas'), findsOneWidget);
    expect(find.text(_offlineNotice), findsOneWidget);

    // The server is back: the next retry loads fresh data and the notice
    // goes away.
    profile.online = true;
    households.online = true;
    await tester.pump(const Duration(seconds: 6));
    await tester.pumpAndSettle();
    expect(container.read(sessionOfflineProvider), isFalse);
    expect(find.text(_offlineNotice), findsNothing);
    expect(find.text('Hi Thomas'), findsOneWidget);
  });

  testWidgets('without a cache the start screen shows the error, no sign out', (
    tester,
  ) async {
    final container = await pumpNestApp(
      tester,
      database: db,
      profile: profile,
      householdRepository: households,
    );

    expect(container.read(appGateProvider), AppGate.unavailable);
    expect(find.text('Try again'), findsOneWidget);
    expect(find.text('Sign out'), findsNothing);
  });

  testWidgets('a successful start fills the cache', (tester) async {
    profile.online = true;
    households.online = true;
    await pumpNestApp(
      tester,
      database: db,
      profile: profile,
      householdRepository: households,
    );

    final cache = SessionCache(db);
    final (user, cached) = (await tester.runAsync(
      () async => (await cache.readUser(), await cache.readHouseholds()),
    ))!;
    expect(user?.name, 'Thomas');
    expect(cached?.single.household.name, 'Home');
  });

  test('only connection problems count as network errors', () {
    expect(
      isNetworkError(ServerpodClientNetworkException('x')),
      isTrue,
    );
    expect(
      isNetworkError(ServerpodClientUnknownHttpException('', 530)),
      isTrue,
    );
    expect(isNetworkError(ServerpodClientUnauthorized()), isFalse);
    expect(
      isNetworkError(NestException(code: NestErrorCode.notSignedIn)),
      isFalse,
    );
  });
}
