import 'package:nest_server/src/generated/protocol.dart';
import 'package:nest_server/src/services/built_in_catalog.dart';
import 'package:nest_server/src/services/push/push_notifications.dart';
import 'package:nest_server/src/services/task_reminders.dart';
import 'package:test/test.dart';

import 'notification_test.dart' show FakePushSender;
import 'test_helpers.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  // A day far enough ahead that every task made by a test was made before
  // its reminder time.
  final today = DateTime.utc(2030, 6, 10);
  DateTime at(int hour, [int minute = 0, int dayOffset = 0]) =>
      DateTime(2030, 6, 10 + dayOffset, hour, minute);

  group('Given the reminder rules', () {
    Task task({
      DateTime? due,
      int? minutes,
      required DateTime created,
    }) => Task(
      id: 1,
      householdId: 1,
      title: 'x',
      dueDate: due ?? today,
      dueMinutes: minutes,
      createdAt: created,
    );
    final yesterday = DateTime.utc(2030, 6, 9);

    TaskReminderKind? kind(Task t, DateTime now) =>
        TaskReminders.kindDue(t, now, today, yesterday);

    test('a task made after its reminder time gets no reminder', () {
      final t = task(created: at(14));
      expect(kind(t, at(14, 5)), isNull);
      // A task with a time, made less than 30 minutes before it.
      final timed = task(minutes: 18 * 60, created: at(17, 40));
      expect(kind(timed, at(17, 50)), isNull);
    });

    test('a task that was overdue from the start gets no reminder', () {
      final t = task(due: yesterday, created: at(1));
      expect(kind(t, at(9)), isNull);
      final old = task(due: yesterday, created: at(20, 0, -3));
      expect(kind(old, at(9)), TaskReminderKind.overdue);
    });
  });

  withServerpod('Given task reminders', (sessionBuilder, endpoints) {
    late FakePushSender sender;
    late TestSessionBuilder anna;
    late TestSessionBuilder bram;
    late TestSessionBuilder carla;
    late int householdId;
    late int bramId;

    setUp(() async {
      sender = FakePushSender();
      PushNotifications.senderOverride = sender;
      await BuiltInCatalog.sync(sessionBuilder.build());
      anna = await signedInUser(sessionBuilder, name: 'Anna');
      bram = await signedInUser(sessionBuilder, name: 'Bram');
      carla = await signedInUser(sessionBuilder, name: 'Carla');
      householdId = (await endpoints.household.create(
        anna,
        'Home',
      )).household.id!;
      for (final user in [bram, carla]) {
        final code = (await endpoints.household.createInvite(
          anna,
          householdId,
        )).code;
        await endpoints.household.join(user, code);
      }
      bramId = (await endpoints.profile.me(bram)).id!;
      for (final (user, token) in [
        (anna, 'token-anna'),
        (bram, 'token-bram'),
        (carla, 'token-carla'),
      ]) {
        await endpoints.notification.registerDevice(
          user,
          token,
          PushPlatform.ios,
        );
      }
    });

    tearDown(() => PushNotifications.senderOverride = null);

    Future<Task> save(Task task) =>
        endpoints.task.save(anna, householdId, task);

    Future<int> check(DateTime now) async {
      final handled = await TaskReminders.check(
        sessionBuilder.build(),
        now: now,
      );
      await PushNotifications.flush();
      return handled;
    }

    List<String> tokens() => [for (final m in sender.sent) m.token]..sort();

    test('a task without a time reminds at 08:00 the assignee only', () async {
      await save(
        Task(
          householdId: 0,
          title: 'Water the plants',
          assigneeId: bramId,
          dueDate: today,
        ),
      );
      sender.sent.clear(); // the assignment push
      expect(await check(at(7, 59)), 0);
      expect(sender.sent, isEmpty);

      expect(await check(at(8)), 1);
      expect(tokens(), ['token-bram']);
      expect(sender.sent.single.title, 'Task due today');
      expect(sender.sent.single.body, 'Water the plants');
      expect(sender.sent.single.data['type'], 'task');

      // Once only, also on later rounds of the same day.
      sender.sent.clear();
      expect(await check(at(8, 1)), 0);
      expect(await check(at(15)), 0);
      expect(sender.sent, isEmpty);
    });

    test('an unassigned task reminds everyone with the switch on', () async {
      await save(Task(householdId: 0, title: 'Bins out', dueDate: today));
      sender.sent.clear();
      await endpoints.notification.saveSettings(
        carla,
        NotificationSettings(
          taskAssigned: true,
          shoppingAdded: true,
          taskDue: false,
        ),
      );
      await check(at(8));
      expect(tokens(), ['token-anna', 'token-bram']);
    });

    test('a task with a time reminds 30 minutes before, not after', () async {
      await save(
        Task(
          householdId: 0,
          title: 'Pick up Emma',
          assigneeId: bramId,
          dueDate: today,
          dueMinutes: 18 * 60,
        ),
      );
      sender.sent.clear();
      expect(await check(at(17, 29)), 0);
      expect(await check(at(18)), 0);
      expect(await check(at(17, 30)), 1);
      expect(sender.sent.single.title, 'Task due at 18:00');
    });

    test('an open task reminds the next morning that it is overdue', () async {
      await save(
        Task(
          householdId: 0,
          title: 'Taxes',
          assigneeId: bramId,
          dueDate: DateTime.utc(2030, 6, 9),
        ),
      );
      sender.sent.clear();
      expect(await check(at(7, 59)), 0);
      expect(await check(at(8)), 1);
      expect(sender.sent.single.title, 'Task overdue');
      expect(await check(at(12)), 0);
      // Two days later it is old news.
      expect(await check(at(9, 0, 1)), 0);
    });

    test('a done task never reminds', () async {
      final saved = await save(
        Task(
          householdId: 0,
          title: 'Done already',
          assigneeId: bramId,
          dueDate: today,
        ),
      );
      await endpoints.task.setDone(anna, householdId, saved.id!, true, today);
      sender.sent.clear();
      expect(await check(at(8)), 0);
      expect(sender.sent, isEmpty);
    });

    test('the text follows the recipient\'s language', () async {
      await endpoints.profile.updateMe(bram, 'Bram', 'nl');
      await save(
        Task(
          householdId: 0,
          title: 'Afwassen',
          assigneeId: bramId,
          dueDate: today,
        ),
      );
      sender.sent.clear();
      await check(at(8));
      expect(sender.sent.single.title, 'Taak vandaag');
    });

    test('a suspended household gets nothing', () async {
      await save(
        Task(
          householdId: 0,
          title: 'Quiet',
          assigneeId: bramId,
          dueDate: today,
        ),
      );
      sender.sent.clear();
      final session = sessionBuilder.build();
      final household = await Household.db.findById(session, householdId);
      await Household.db.updateRow(
        session,
        household!.copyWith(status: HouseholdStatus.suspended),
      );
      expect(await check(at(8)), 0);
      expect(sender.sent, isEmpty);
    });

    test('moving the due time allows a new reminder', () async {
      final saved = await save(
        Task(
          householdId: 0,
          title: 'Move me',
          assigneeId: bramId,
          dueDate: today,
        ),
      );
      await check(at(8));
      sender.sent.clear();
      await save(saved.copyWith(dueMinutes: 9 * 60));
      sender.sent.clear(); // the save itself sends nothing for a same assignee
      expect(await check(at(8, 30)), 1);
      expect(sender.sent.single.title, 'Task due at 09:00');
    });

    test('the switch is off for one user only', () async {
      await save(
        Task(householdId: 0, title: 'Mine', assigneeId: bramId, dueDate: today),
      );
      sender.sent.clear();
      await endpoints.notification.saveSettings(
        bram,
        NotificationSettings(
          taskAssigned: true,
          shoppingAdded: true,
          taskDue: false,
        ),
      );
      await check(at(8));
      expect(sender.sent, isEmpty);
    });
  });
}
