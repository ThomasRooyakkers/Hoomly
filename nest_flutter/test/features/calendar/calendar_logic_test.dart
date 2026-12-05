import 'package:flutter_test/flutter_test.dart';
import 'package:nest_flutter/features/calendar/domain/calendar_logic.dart';

CalendarEvent _e(
  String title,
  DateTime start,
  DateTime end, {
  bool allDay = false,
}) => CalendarEvent(
  id: title,
  title: title,
  start: start,
  end: end,
  isAllDay: allDay,
);

void main() {
  final day = DateTime(2026, 12, 8);

  group('eveningEvents', () {
    test('keeps timed events that overlap 17:00-20:00, in order', () {
      final events = [
        _e('Late', DateTime(2026, 12, 8, 19), DateTime(2026, 12, 8, 21)),
        _e(
          'Football',
          DateTime(2026, 12, 8, 18, 30),
          DateTime(2026, 12, 8, 19, 30),
        ),
        _e('Lunch', DateTime(2026, 12, 8, 12), DateTime(2026, 12, 8, 13)),
        _e('After', DateTime(2026, 12, 8, 20), DateTime(2026, 12, 8, 21)),
        _e('Before', DateTime(2026, 12, 8, 15), DateTime(2026, 12, 8, 17)),
      ];
      expect(eveningEvents(events, day).map((e) => e.title), [
        'Football',
        'Late',
      ]);
    });

    test('an event running through the evening counts', () {
      final events = [
        _e('Trip', DateTime(2026, 12, 8, 9), DateTime(2026, 12, 8, 23)),
      ];
      expect(isBusyEvening(events, day), isTrue);
    });

    test('all-day events do not make the evening busy', () {
      final events = [
        _e(
          'Holiday',
          DateTime(2026, 12, 8),
          DateTime(2026, 12, 9),
          allDay: true,
        ),
      ];
      expect(isBusyEvening(events, day), isFalse);
    });

    test('a UTC-stored day works the same', () {
      final events = [
        _e('Football', DateTime(2026, 12, 8, 18), DateTime(2026, 12, 8, 19)),
      ];
      expect(isBusyEvening(events, DateTime.utc(2026, 12, 8)), isTrue);
      expect(isBusyEvening(events, DateTime.utc(2026, 12, 9)), isFalse);
    });
  });

  group('occursOn', () {
    test('an all-day event ending the next day covers only its day', () {
      final e = _e(
        'Day',
        DateTime(2026, 12, 8),
        DateTime(2026, 12, 9),
        allDay: true,
      );
      expect(occursOn(e, day), isTrue);
      expect(occursOn(e, DateTime(2026, 12, 9)), isFalse);
    });

    test('a multi-day all-day event covers each of its days', () {
      final e = _e(
        'Trip',
        DateTime(2026, 12, 8),
        DateTime(2026, 12, 11),
        allDay: true,
      );
      expect(occursOn(e, DateTime(2026, 12, 10)), isTrue);
      expect(occursOn(e, DateTime(2026, 12, 11)), isFalse);
    });

    test('an event past midnight shows on both days', () {
      final e = _e(
        'Party',
        DateTime(2026, 12, 8, 22),
        DateTime(2026, 12, 9, 1),
      );
      expect(occursOn(e, day), isTrue);
      expect(occursOn(e, DateTime(2026, 12, 9)), isTrue);
      expect(occursOn(e, DateTime(2026, 12, 10)), isFalse);
    });

    test('an event ending exactly at midnight stays on its own day', () {
      final e = _e('Film', DateTime(2026, 12, 8, 22), DateTime(2026, 12, 9));
      expect(occursOn(e, DateTime(2026, 12, 9)), isFalse);
    });
  });

  group('eventsOn and upcomingToday', () {
    final events = [
      _e('Dentist', DateTime(2026, 12, 8, 9), DateTime(2026, 12, 8, 10)),
      _e(
        'Birthday',
        DateTime(2026, 12, 8),
        DateTime(2026, 12, 9),
        allDay: true,
      ),
      _e('Football', DateTime(2026, 12, 8, 18), DateTime(2026, 12, 8, 19)),
      _e('Other day', DateTime(2026, 12, 9, 9), DateTime(2026, 12, 9, 10)),
    ];

    test('all-day first, then by start', () {
      expect(eventsOn(events, day).map((e) => e.title), [
        'Birthday',
        'Dentist',
        'Football',
      ]);
    });

    test('upcoming drops finished events and limits the count', () {
      final now = DateTime(2026, 12, 8, 11);
      expect(upcomingToday(events, now).map((e) => e.title), [
        'Birthday',
        'Football',
      ]);
      expect(upcomingToday(events, now, max: 1).length, 1);
    });

    test('a running event still counts', () {
      final now = DateTime(2026, 12, 8, 9, 30);
      expect(
        upcomingToday(events, now).map((e) => e.title),
        contains('Dentist'),
      );
    });
  });

  group('month grid and defaults', () {
    test('six Monday-first weeks around the month', () {
      final grid = monthGrid(DateTime(2026, 12, 15));
      expect(grid.length, 42);
      expect(grid.first, DateTime(2026, 11, 30)); // 1 Dec 2026 is a Tuesday
      expect(grid.first.weekday, DateTime.monday);
      expect(grid.last, DateTime(2027, 1, 10));
    });

    test('a month starting on Monday begins on the 1st', () {
      expect(monthGrid(DateTime(2026, 6)).first, DateTime(2026, 6, 1));
    });

    test('new event: next full hour today, 09:00 other days', () {
      final now = DateTime(2026, 12, 8, 14, 10);
      expect(defaultStart(now, now), DateTime(2026, 12, 8, 15));
      expect(
        defaultStart(now, DateTime(2026, 12, 8, 14, 40)),
        DateTime(2026, 12, 8, 16),
      );
      expect(
        defaultStart(DateTime(2026, 12, 9), now),
        DateTime(2026, 12, 9, 9),
      );
      final late = DateTime(2026, 12, 8, 23, 10);
      expect(defaultStart(late, late), DateTime(2026, 12, 8, 9));
    });
  });
}
