import 'dart:async';
import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'push/push_notifications.dart';

/// Push reminders for tasks that are due or overdue (API level 17).
///
/// Once a minute the server looks at the open tasks due yesterday and today
/// and sends at most two pushes per task and due day:
/// - **due**: at 08:00 on the due day for a task without a time, or 30
///   minutes before the due time for a task with one;
/// - **overdue**: from 08:00 the day after the due day, if still open.
///
/// Task days and times have no time zone; they are read on the server's
/// clock (`TZ`), the same clock the household uses. A task made after its
/// reminder time never gets that reminder (a task made for today at 14:00
/// does not ping at once, and one made overdue does not either). Sent
/// reminders are recorded in `task_reminder`, so each goes out once, also
/// across restarts; changing a task's due day or time allows a new one.
abstract final class TaskReminders {
  /// How often the server looks. Tests do not use the timer.
  static Duration interval = const Duration(minutes: 1);

  /// The hour (server clock) of the morning reminders.
  static const morningHour = 8;

  /// How long before a due time the reminder comes.
  static const timedLead = Duration(minutes: 30);

  static Timer? _timer;

  /// Starts checking every [interval]. Called once at server start.
  static void start(Serverpod pod) {
    _timer?.cancel();
    _timer = Timer.periodic(interval, (_) => runOnce(pod));
  }

  static Future<void> runOnce(Serverpod pod) async {
    Session? session;
    try {
      session = await pod.createSession(enableLogging: false);
      await check(session);
    } on Object catch (e) {
      stdout.writeln('[reminders] check failed: $e');
    } finally {
      await session?.close();
    }
  }

  /// Sends what is due at [now] (the server's clock) and returns how many
  /// reminders it handled.
  static Future<int> check(Session session, {DateTime? now}) async {
    now ??= DateTime.now();
    final today = DateTime.utc(now.year, now.month, now.day);
    final yesterday = DateTime.utc(now.year, now.month, now.day - 1);

    final tasks = await Task.db.find(
      session,
      where: (t) => t.doneAt.equals(null) & t.dueDate.between(yesterday, today),
    );
    if (tasks.isEmpty) return 0;
    final householdIds = <int>{for (final t in tasks) t.householdId};
    final activeHouseholds = {
      for (final h in await Household.db.find(
        session,
        where: (t) =>
            t.id.inSet(householdIds) & t.status.equals(HouseholdStatus.active),
      ))
        h.id!,
    };

    var handled = 0;
    for (final task in tasks) {
      if (!activeHouseholds.contains(task.householdId)) continue;
      final kind = kindDue(task, now, today, yesterday);
      if (kind == null) continue;
      if (!await _markSent(session, task, kind)) continue;
      handled++;
      try {
        await PushNotifications.taskDue(
          session,
          task: task,
          overdue: kind == TaskReminderKind.overdue,
        );
      } on Object catch (e) {
        stdout.writeln('[reminders] push for task ${task.id} failed: $e');
      }
    }
    return handled;
  }

  /// The reminder a task needs right now, or `null`.
  /// Public for tests.
  static TaskReminderKind? kindDue(
    Task task,
    DateTime now,
    DateTime today,
    DateTime yesterday,
  ) {
    final due = task.dueDate!.toUtc();
    final minutes = task.dueMinutes;
    if (due == today) {
      final DateTime from;
      if (minutes == null) {
        from = DateTime(now.year, now.month, now.day, morningHour);
        if (now.isBefore(from)) return null;
      } else {
        final moment = DateTime(
          now.year,
          now.month,
          now.day,
          minutes ~/ 60,
          minutes % 60,
        );
        from = moment.subtract(timedLead);
        if (now.isBefore(from) || !now.isBefore(moment)) return null;
      }
      return task.createdAt.isBefore(from) ? TaskReminderKind.due : null;
    }
    if (due == yesterday) {
      final from = DateTime(now.year, now.month, now.day, morningHour);
      if (now.isBefore(from)) return null;
      // Made before today began, so a task that was overdue from the start
      // does not ping.
      final startOfToday = DateTime(now.year, now.month, now.day);
      return task.createdAt.isBefore(startOfToday)
          ? TaskReminderKind.overdue
          : null;
    }
    return null;
  }

  /// Records the reminder; false when it was recorded before.
  static Future<bool> _markSent(
    Session session,
    Task task,
    TaskReminderKind kind,
  ) async {
    final key = '${task.dueDate!.toUtc().toIso8601String()}|${task.dueMinutes}';
    final existing = await TaskReminder.db.findFirstRow(
      session,
      where: (t) =>
          t.taskId.equals(task.id!) &
          t.kind.equals(kind) &
          t.dueKey.equals(key),
    );
    if (existing != null) return false;
    try {
      await TaskReminder.db.insertRow(
        session,
        TaskReminder(taskId: task.id!, kind: kind, dueKey: key),
      );
      return true;
    } on DatabaseException {
      return false;
    }
  }
}
