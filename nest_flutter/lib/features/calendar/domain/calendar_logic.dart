/// An appointment read from the phone's calendar. Kept on the device only.
class CalendarEvent {
  const CalendarEvent({
    required this.id,
    required this.title,
    required this.start,
    required this.end,
    this.isAllDay = false,
    this.location,
    this.colorHex,
  });

  /// The instance id the phone's calendar app opens the event with.
  final String id;
  final String title;

  /// Local wall-clock times.
  final DateTime start;
  final DateTime end;
  final bool isAllDay;
  final String? location;

  /// The event's or its calendar's colour as `#RRGGBB`, if known.
  final String? colorHex;
}

/// The evening that counts as "busy" for dinner planning: from 17:00 up to
/// 20:00 (an event that starts at 20:00 or later does not).
const eveningStartHour = 17;
const eveningEndHour = 20;

/// The local calendar day of [day] at 00:00, whatever its time or zone.
DateTime dayOf(DateTime day) => DateTime(day.year, day.month, day.day);

/// Whether [event] takes place (at least partly) on the local day [day].
bool occursOn(CalendarEvent event, DateTime day) {
  final from = dayOf(day);
  final to = DateTime(from.year, from.month, from.day + 1);
  if (event.isAllDay) {
    // Some calendars end an all-day event on its last day, some the day
    // after; either way an event covers [start day, end day) or its first
    // day alone.
    final last = event.end.isAfter(event.start)
        ? dayOf(event.end)
        : dayOf(event.start).add(const Duration(days: 1));
    final first = dayOf(event.start);
    return !from.isBefore(first) && from.isBefore(last);
  }
  return event.start.isBefore(to) && event.end.isAfter(from) ||
      (event.start == event.end && event.start == from);
}

/// The events of [day]: all-day ones first, then by start time.
List<CalendarEvent> eventsOn(Iterable<CalendarEvent> events, DateTime day) {
  final list = [
    for (final e in events)
      if (occursOn(e, day)) e,
  ];
  list.sort((a, b) {
    if (a.isAllDay != b.isAllDay) return a.isAllDay ? -1 : 1;
    final byStart = a.start.compareTo(b.start);
    return byStart != 0 ? byStart : a.title.compareTo(b.title);
  });
  return list;
}

/// The timed events of [day] that overlap its evening, in order.
List<CalendarEvent> eveningEvents(
  Iterable<CalendarEvent> events,
  DateTime day,
) {
  final d = dayOf(day);
  final from = DateTime(d.year, d.month, d.day, eveningStartHour);
  final to = DateTime(d.year, d.month, d.day, eveningEndHour);
  final list = [
    for (final e in events)
      if (!e.isAllDay && e.start.isBefore(to) && e.end.isAfter(from)) e,
  ];
  list.sort((a, b) => a.start.compareTo(b.start));
  return list;
}

/// Whether [day] has something in the evening.
bool isBusyEvening(Iterable<CalendarEvent> events, DateTime day) =>
    eveningEvents(events, day).isNotEmpty;

/// The next up to [max] events of today that are not over yet at [now]:
/// all-day events first, then timed ones that are running or still to come.
List<CalendarEvent> upcomingToday(
  Iterable<CalendarEvent> events,
  DateTime now, {
  int max = 3,
}) {
  final today = eventsOn(events, now);
  final list = [
    for (final e in today)
      if (e.isAllDay || e.end.isAfter(now)) e,
  ];
  return list.take(max).toList();
}

/// [day] moved by [days] calendar days (daylight saving safe).
DateTime addDays(DateTime day, int days) =>
    DateTime(day.year, day.month, day.day + days);

/// The 42 days (six weeks, Monday first) a month grid shows for the month
/// that contains [month], including the days of the neighbouring months.
List<DateTime> monthGrid(DateTime month) {
  final first = DateTime(month.year, month.month);
  final start = addDays(first, -(first.weekday - 1));
  return [for (var i = 0; i < 42; i++) addDays(start, i)];
}

/// When a new event on [day] starts by default: the next full hour when
/// [day] is today (at least 30 minutes ahead), else 09:00.
DateTime defaultStart(DateTime day, DateTime now) {
  final d = dayOf(day);
  if (d == dayOf(now)) {
    var hour = now.hour + 1;
    if (now.minute >= 30) hour++;
    if (hour <= 22) return DateTime(d.year, d.month, d.day, hour);
  }
  return DateTime(d.year, d.month, d.day, 9);
}
