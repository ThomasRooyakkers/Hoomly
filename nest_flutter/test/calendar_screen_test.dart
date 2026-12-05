import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nest_flutter/features/calendar/data/calendar_gateway.dart';
import 'package:nest_flutter/features/calendar/domain/calendar_logic.dart';

import 'support/fake_meal_plan_server.dart';
import 'support/fake_recipe_server.dart';
import 'support/fake_task_server.dart';
import 'support/fakes.dart';

void main() {
  // Wednesday 28 October 2026, 12:00.
  DateTime now() => DateTime(2026, 10, 28, 12);

  CalendarEvent event(
    String title,
    int day,
    int hour, {
    int minutes = 60,
    bool allDay = false,
  }) {
    final start = allDay
        ? DateTime(2026, 10, day)
        : DateTime(2026, 10, day, hour);
    return CalendarEvent(
      id: '$title-$day',
      title: title,
      start: start,
      end: allDay
          ? DateTime(2026, 10, day + 1)
          : start.add(Duration(minutes: minutes)),
      isAllDay: allDay,
    );
  }

  Finder tab(String label) => find.byWidgetPredicate(
    (w) => w is Text && w.data == label && w.maxLines == 1,
  );

  Future<void> openCalendar(
    WidgetTester tester,
    FakeCalendarGateway calendar, {
    Locale? locale,
    double textScale = 1,
  }) async {
    await pumpNestApp(
      tester,
      calendar: calendar,
      clock: now,
      deviceLocale: locale,
      textScale: textScale,
      user: testUser(locale: locale?.languageCode ?? 'en'),
    );
    final nl = locale?.languageCode == 'nl';
    await tester.tap(tab(nl ? 'Meer' : 'More'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(nl ? 'Agenda' : 'Calendar'));
    await tester.pumpAndSettle();
  }

  testWidgets('the More tab lists Calendar, Watchlist and Settings', (
    tester,
  ) async {
    await pumpNestApp(tester, clock: now);
    await tester.tap(tab('More'));
    await tester.pumpAndSettle();
    expect(find.text('Calendar'), findsOneWidget);
    expect(find.text('Watchlist'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });

  testWidgets('before access: explains, asks, then shows the month', (
    tester,
  ) async {
    final calendar = FakeCalendarGateway(
      events: [event('Dentist', 28, 9), event('Football', 30, 18)],
    );
    await openCalendar(tester, calendar);
    expect(find.text('See your day at a glance'), findsOneWidget);
    expect(find.textContaining('never shared'), findsOneWidget);

    await tester.tap(find.text('Allow calendar access'));
    await tester.pumpAndSettle();

    expect(find.text('October 2026'), findsOneWidget);
    // Today is selected: its appointments show underneath.
    expect(find.text('Wednesday, October 28'), findsOneWidget);
    expect(find.text('Dentist'), findsOneWidget);
    expect(find.text('Football'), findsNothing);

    await tester.tap(find.bySemanticsLabel('Friday, October 30'));
    await tester.pumpAndSettle();
    expect(find.text('Football'), findsOneWidget);
    expect(find.text('Dentist'), findsNothing);
  });

  testWidgets('after a refusal it points to the phone settings', (
    tester,
  ) async {
    final calendar = FakeCalendarGateway(initial: CalendarAccess.denied);
    await openCalendar(tester, calendar);
    expect(find.textContaining('Calendar access is off'), findsOneWidget);
    await tester.tap(find.text('Open settings'));
    expect(calendar.settingsOpened, 1);
  });

  testWidgets('adding opens the phone\'s new-event screen on that day', (
    tester,
  ) async {
    final calendar = FakeCalendarGateway(initial: CalendarAccess.full);
    await openCalendar(tester, calendar);
    await tester.tap(find.bySemanticsLabel('Friday, October 30'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Add event'));
    await tester.pumpAndSettle();
    expect(calendar.created.single.start, DateTime(2026, 10, 30, 9));
  });

  testWidgets('tapping an appointment opens it in the phone\'s calendar', (
    tester,
  ) async {
    final calendar = FakeCalendarGateway(
      initial: CalendarAccess.full,
      events: [event('Dentist', 28, 9)],
    );
    await openCalendar(tester, calendar);
    await tester.tap(find.text('Dentist'));
    await tester.pumpAndSettle();
    expect(calendar.opened, ['Dentist-28']);
  });

  testWidgets('Dutch with large text fits', (tester) async {
    final calendar = FakeCalendarGateway(
      initial: CalendarAccess.full,
      events: [
        event('Tandarts', 28, 9),
        event('Verjaardag', 28, 0, allDay: true),
      ],
    );
    await openCalendar(
      tester,
      calendar,
      locale: const Locale('nl'),
      textScale: 2,
    );
    expect(find.text('Oktober 2026'), findsOneWidget);
    expect(find.text('Tandarts'), findsOneWidget);
    expect(find.text('Hele dag'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  group('home', () {
    testWidgets('shows what is left of today, hides finished ones', (
      tester,
    ) async {
      final calendar = FakeCalendarGateway(
        initial: CalendarAccess.full,
        events: [
          event('Dentist', 28, 9),
          event('Football', 28, 18),
          event('Birthday', 28, 0, allDay: true),
        ],
      );
      await pumpNestApp(tester, calendar: calendar, clock: now);
      expect(find.text('Today in your calendar'), findsOneWidget);
      expect(find.text('Birthday'), findsOneWidget);
      expect(find.text('Football'), findsOneWidget);
      expect(find.text('Dentist'), findsNothing);
      expect(find.text('Nothing more today'), findsNothing);
    });

    testWidgets('when today is over, the finished ones show dimmed', (
      tester,
    ) async {
      final calendar = FakeCalendarGateway(
        initial: CalendarAccess.full,
        events: [event('Dentist', 28, 9)],
      );
      await pumpNestApp(tester, calendar: calendar, clock: now);
      expect(find.text('Nothing more today'), findsOneWidget);
      expect(find.text('Dentist'), findsOneWidget);
      expect(find.text('Nothing in your calendar today'), findsNothing);
    });

    testWidgets('a line tells how many tasks are due today', (tester) async {
      final calendar = FakeCalendarGateway(
        initial: CalendarAccess.full,
        events: [event('Football', 28, 18)],
      );
      await pumpNestApp(
        tester,
        calendar: calendar,
        taskServer: FakeTaskServer()
          ..add('Bins out', dueDate: DateTime.utc(2026, 10, 28)),
        clock: now,
      );
      // Once in the card and once in the Tasks tile.
      expect(find.text('1 task today'), findsNWidgets(2));
    });

    testWidgets('invites before access, disappears after a refusal', (
      tester,
    ) async {
      await pumpNestApp(tester, clock: now);
      expect(find.text('Show today\'s appointments'), findsOneWidget);
    });

    testWidgets('hidden after a refusal', (tester) async {
      await pumpNestApp(
        tester,
        calendar: FakeCalendarGateway(initial: CalendarAccess.denied),
        clock: now,
      );
      expect(find.text('Show today\'s appointments'), findsNothing);
      expect(find.text('Today in your calendar'), findsNothing);
    });
  });

  group('meal plan', () {
    late FakeMealPlanServer meals;

    setUp(() {
      meals = FakeMealPlanServer()
        ..add(DateTime.utc(2026, 10, 28), freeText: 'Pasta')
        ..add(DateTime.utc(2026, 10, 29), freeText: 'Pizza night');
    });

    Future<FakeCalendarGateway> openMeals(WidgetTester tester) async {
      final calendar = FakeCalendarGateway(
        initial: CalendarAccess.full,
        events: [
          event('Football', 28, 18, minutes: 90),
          event('Run', 28, 19, minutes: 30),
          event('Lunch', 29, 12),
        ],
      );
      await pumpNestApp(
        tester,
        calendar: calendar,
        mealPlanServer: meals,
        recipeServer: FakeRecipeServer(),
        taskServer: FakeTaskServer(),
        clock: now,
      );
      await tester.tap(tab('Meals'));
      await tester.pumpAndSettle();
      return calendar;
    }

    testWidgets('marks only the busy evenings', (tester) async {
      await openMeals(tester);
      expect(
        find.textContaining('Busy evening: Football 18:00'),
        findsOneWidget,
      );
      expect(find.text('+1 more'), findsNothing); // inside the same line
      expect(find.textContaining('Busy evening'), findsOneWidget);
    });

    testWidgets('tapping a busy evening lists its appointments', (
      tester,
    ) async {
      await openMeals(tester);
      await tester.tap(find.textContaining('Busy evening: Football'));
      await tester.pumpAndSettle();
      expect(find.text('Evening of Wednesday, October 28'), findsOneWidget);
      expect(find.text('Run'), findsOneWidget);
    });

    testWidgets('a meal can be added to the phone\'s calendar', (tester) async {
      final calendar = await openMeals(tester);
      await tester.tap(find.text('Pizza night'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Add to calendar'));
      await tester.pumpAndSettle();
      final created = calendar.created.single;
      expect(created.title, 'Dinner: Pizza night');
      expect(created.start, DateTime(2026, 10, 29, 18));
    });
  });
}
