import 'package:flutter_test/flutter_test.dart';
import 'package:nest_client/nest_client.dart';
import 'package:nest_flutter/core/database/nest_database.dart';
import 'package:nest_flutter/core/session/kept_changes.dart';
import 'package:nest_flutter/core/session/session_cache.dart';

import 'support/fakes.dart';

void main() {
  late NestDatabase db;
  late KeptChanges kept;

  setUp(() {
    db = testDatabase();
    kept = KeptChanges(db);
  });
  tearDown(() => db.close());

  Future<void> signedInWithQueuedChange({int userId = 1}) async {
    await SessionCache(db).writeUser(
      NestUser(
        id: userId,
        authUserId: UuidValue.fromString(
          '0190f0a0-0000-7000-8000-000000000001',
        ),
        name: 'Thomas',
        locale: 'en',
      ),
    );
    await db.addPendingOp('shopping', 1, {'op': 'add', 'name': 'Milk'});
    await db.upsertRows('shopping.item', 1, [
      (1, {'id': 1}),
    ]);
    await db.writeValue('household.selected', '1');
    await db.writeValue('device.server', 'nest.test');
  }

  test('a sign-in that ends by itself keeps the queued changes only', () async {
    await signedInWithQueuedChange();

    await kept.keepAndForget();

    expect(await db.countPendingOps(), 1);
    expect(await db.readValue(keptChangesOwnerKey), 'nest.test#1');
    expect(await db.readIds('shopping.item', 1), isEmpty);
    expect(await db.readValue('household.selected'), isNull);
    expect(await SessionCache(db).readUser(), isNull);
    expect(await db.readValue('device.server'), 'nest.test');
    expect(await kept.watchCount().first, 1);
  });

  test('ending twice keeps the owner recorded the first time', () async {
    await signedInWithQueuedChange();
    await kept.keepAndForget();
    await kept.keepAndForget();
    expect(await db.countPendingOps(), 1);
    expect(await db.readValue(keptChangesOwnerKey), 'nest.test#1');
  });

  test('the same user signing in again keeps them to be sent', () async {
    await signedInWithQueuedChange();
    await kept.keepAndForget();

    await kept.settle(1);

    expect(await db.countPendingOps(), 1);
    expect(await db.readValue(keptChangesOwnerKey), isNull);
    expect(await kept.watchCount().first, 0);
  });

  test('another user signing in discards them', () async {
    await signedInWithQueuedChange();
    await kept.keepAndForget();

    await kept.settle(2);

    expect(await db.countPendingOps(), 0);
    expect(await db.readValue(keptChangesOwnerKey), isNull);
  });

  test('after switching servers they are discarded', () async {
    await signedInWithQueuedChange();
    await kept.keepAndForget();
    await db.writeValue('device.server', 'other.server');

    await kept.settle(1);

    expect(await db.countPendingOps(), 0);
  });

  test('a deliberate sign-out discards them', () async {
    await signedInWithQueuedChange();
    await kept.keepAndForget();

    await db.clearAll();

    expect(await db.countPendingOps(), 0);
    expect(await db.readValue(keptChangesOwnerKey), isNull);
  });

  test('without a known user the queued changes go too', () async {
    await db.addPendingOp('shopping', 1, {'op': 'add'});
    await kept.keepAndForget();
    expect(await db.countPendingOps(), 0);
  });

  test('nothing queued: nothing is kept', () async {
    await SessionCache(db).writeUser(testUser());
    await kept.keepAndForget();
    expect(await db.readValue(keptChangesOwnerKey), isNull);
  });

  testWidgets('the sign-in screen says the changes are kept', (tester) async {
    final database = testDatabase();
    await tester.runAsync(() async {
      await database.addPendingOp('shopping', 1, {'op': 'add'});
      await database.writeValue(keptChangesOwnerKey, '#1');
    });
    await pumpNestApp(tester, signedIn: false, database: database);
    expect(
      find.text(
        'You were signed out. Changes that were not sent yet are kept and '
        'will be sent when you sign in again.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('signing in as another user discards the kept changes', (
    tester,
  ) async {
    final database = testDatabase();
    await tester.runAsync(() async {
      await database.addPendingOp('shopping', 1, {'op': 'add'});
      await database.writeValue(keptChangesOwnerKey, '#2');
    });
    await pumpNestApp(tester, database: database); // signed in as user 1
    final (count, owner) = (await tester.runAsync(
      () async => (
        await database.countPendingOps(),
        await database.readValue(keptChangesOwnerKey),
      ),
    ))!;
    expect(count, 0);
    expect(owner, isNull);
  });
}
