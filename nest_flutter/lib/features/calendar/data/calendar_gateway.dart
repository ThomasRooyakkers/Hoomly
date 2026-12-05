import 'package:device_calendar_plus/device_calendar_plus.dart';

import '../domain/calendar_logic.dart';

/// What the app may do with the phone's calendar.
enum CalendarAccess {
  /// Not asked yet.
  unknown,

  /// May read calendars (and add events).
  full,

  /// The user declined or restrictions apply; only the system settings can
  /// change this.
  denied,
}

/// A calendar on the phone (one account's "Home", "Work", a holiday list).
class DeviceCalendarInfo {
  const DeviceCalendarInfo({
    required this.id,
    required this.name,
    this.accountName,
    this.colorHex,
  });

  final String id;
  final String name;
  final String? accountName;
  final String? colorHex;
}

/// The phone's calendar, behind an interface so tests and development
/// builds without a calendar can use a fake.
abstract class CalendarGateway {
  Future<CalendarAccess> access();

  /// Asks the user (the system dialog shows the first time only).
  Future<CalendarAccess> requestAccess();

  Future<void> openSystemSettings();

  Future<List<DeviceCalendarInfo>> calendars();

  /// Events overlapping `[from, to)`; only [calendarIds] when given.
  Future<List<CalendarEvent>> events(
    DateTime from,
    DateTime to, {
    List<String>? calendarIds,
  });

  /// Opens the phone's own "new event" screen with these fields filled in.
  /// The user reviews and saves it there; nothing is saved by Hoomly.
  Future<void> showNewEvent({
    String? title,
    required DateTime start,
    DateTime? end,
    bool isAllDay = false,
    String? description,
  });

  /// Opens the phone's own screen for an existing event.
  Future<void> showEvent(String id);
}

/// The real thing, through the `device_calendar_plus` plugin.
class DeviceCalendarGateway implements CalendarGateway {
  DeviceCalendarGateway([DeviceCalendar? plugin])
    : _plugin = plugin ?? DeviceCalendar.instance;

  final DeviceCalendar _plugin;

  CalendarAccess _map(CalendarPermissionStatus status) => switch (status) {
    CalendarPermissionStatus.granted => CalendarAccess.full,
    CalendarPermissionStatus.notDetermined => CalendarAccess.unknown,
    // Write-only is not enough to read; treat it as not allowed to read.
    CalendarPermissionStatus.writeOnly ||
    CalendarPermissionStatus.denied ||
    CalendarPermissionStatus.restricted => CalendarAccess.denied,
  };

  @override
  Future<CalendarAccess> access() async => _map(await _plugin.hasPermissions());

  @override
  Future<CalendarAccess> requestAccess() async =>
      _map(await _plugin.requestPermissions());

  @override
  Future<void> openSystemSettings() => _plugin.openAppSettings();

  @override
  Future<List<DeviceCalendarInfo>> calendars() async => [
    for (final c in await _plugin.listCalendars())
      if (!c.hidden)
        DeviceCalendarInfo(
          id: c.id,
          name: c.name,
          accountName: c.accountName,
          colorHex: c.colorHex,
        ),
  ];

  @override
  Future<List<CalendarEvent>> events(
    DateTime from,
    DateTime to, {
    List<String>? calendarIds,
  }) async => [
    for (final e in await _plugin.listEvents(
      from,
      to,
      calendarIds: calendarIds,
    ))
      CalendarEvent(
        id: e.instanceId,
        title: e.title,
        start: e.startDate.toLocal(),
        end: e.endDate.toLocal(),
        isAllDay: e.isAllDay,
        location: e.location,
        colorHex: e.colorHex,
      ),
  ];

  @override
  Future<void> showNewEvent({
    String? title,
    required DateTime start,
    DateTime? end,
    bool isAllDay = false,
    String? description,
  }) => _plugin.showCreateEventModal(
    title: title,
    startDate: start,
    endDate: end ?? (isAllDay ? start : start.add(const Duration(hours: 1))),
    isAllDay: isAllDay,
    description: description,
  );

  @override
  Future<void> showEvent(String id) => _plugin.showEventModal(id);
}
