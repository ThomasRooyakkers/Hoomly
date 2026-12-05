import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/database/nest_database.dart';
import '../data/calendar_gateway.dart';
import '../domain/calendar_logic.dart';

part 'calendar_providers.g.dart';

/// Where the chosen calendars are kept: on this device only, so they
/// survive sign-out and switching servers.
const _calendarsKey = 'device.calendarIds';

/// The phone's calendar. Overridden in tests.
@Riverpod(keepAlive: true)
CalendarGateway calendarGateway(Ref ref) => DeviceCalendarGateway();

/// Whether Hoomly may read the phone's calendars. Nothing is asked until the
/// user turns the calendar on (a button on the Calendar screen).
@Riverpod(keepAlive: true)
class CalendarPermission extends _$CalendarPermission {
  @override
  CalendarAccess build() {
    Future.microtask(_check);
    // Back from the phone's settings: pick up a changed answer.
    final listener = AppLifecycleListener(onResume: _check);
    ref.onDispose(listener.dispose);
    return CalendarAccess.unknown;
  }

  Future<void> _check() async {
    try {
      state = await ref.read(calendarGatewayProvider).access();
    } on Object {
      // No calendar on this device (or no plugin): stays "unknown".
    }
  }

  /// Shows the system dialog (the first time) and returns the answer.
  Future<CalendarAccess> request() async {
    try {
      state = await ref.read(calendarGatewayProvider).requestAccess();
    } on Object {
      state = CalendarAccess.denied;
    }
    return state;
  }

  /// Looks again, e.g. after the user came back from the system settings.
  Future<void> recheck() => _check();
}

/// Whether the phone's calendar can be read now.
@riverpod
bool calendarReadable(Ref ref) =>
    ref.watch(calendarPermissionProvider) == CalendarAccess.full;

/// The calendars of the phone the user chose to show; `null` means all.
@Riverpod(keepAlive: true)
class ChosenCalendars extends _$ChosenCalendars {
  @override
  Set<String>? build() {
    unawaited(_load());
    return null;
  }

  Future<void> _load() async {
    final saved = await ref.read(nestDatabaseProvider).readValue(_calendarsKey);
    if (saved == null || saved == '*') return;
    state = saved.isEmpty ? <String>{} : saved.split('\n').toSet();
  }

  void set(Set<String>? ids) {
    state = ids;
    unawaited(
      ref
          .read(nestDatabaseProvider)
          .writeValue(_calendarsKey, ids == null ? '*' : ids.join('\n')),
    );
  }
}

/// The phone's calendars, for the picker.
@riverpod
Future<List<DeviceCalendarInfo>> deviceCalendars(Ref ref) async {
  if (!ref.watch(calendarReadableProvider)) return const [];
  return ref.read(calendarGatewayProvider).calendars();
}

/// Bumped when the app returns to the front or the user pulls to refresh,
/// so appointments added in the calendar app show up.
@Riverpod(keepAlive: true)
class CalendarRefresh extends _$CalendarRefresh {
  AppLifecycleListener? _listener;

  @override
  int build() {
    _listener = AppLifecycleListener(onResume: refresh);
    ref.onDispose(() => _listener?.dispose());
    return 0;
  }

  void refresh() => state++;
}

/// The phone's events in `[from, to)` for the chosen calendars; empty when
/// the calendar cannot be read.
@riverpod
Future<List<CalendarEvent>> calendarEvents(
  Ref ref,
  DateTime from,
  DateTime to,
) async {
  ref.watch(calendarRefreshProvider);
  if (!ref.watch(calendarReadableProvider)) return const [];
  final chosen = ref.watch(chosenCalendarsProvider);
  if (chosen != null && chosen.isEmpty) return const [];
  try {
    return await ref
        .read(calendarGatewayProvider)
        .events(from, to, calendarIds: chosen?.toList());
  } on Object {
    return const [];
  }
}
