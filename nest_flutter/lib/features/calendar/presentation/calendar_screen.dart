import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:nest_shared/nest_shared.dart';

import '../../../app/router.dart';
import '../../../l10n/app_localizations.dart';
import '../../seasonal/presentation/seasonal_background.dart';
import '../../tasks/presentation/task_providers.dart';
import '../data/calendar_gateway.dart';
import '../domain/calendar_logic.dart';
import 'add_to_calendar.dart';
import 'calendar_providers.dart';
import 'calendar_widgets.dart';

/// Browse the phone's calendar: a month grid with a dot on the days that
/// have something, and the chosen day's appointments underneath. Opened from
/// the More tab. Read-only; adding and editing happen in the phone's own
/// calendar screens.
class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  static const _maxWidth = 560.0;

  late DateTime _month;
  late DateTime _selected;

  @override
  void initState() {
    super.initState();
    final today = dayOf(ref.read(clockProvider)());
    _selected = today;
    _month = DateTime(today.year, today.month);
  }

  void _showMonth(DateTime month) {
    final first = DateTime(month.year, month.month);
    setState(() {
      _month = first;
      // Keep the same day number, or the last day of a shorter month.
      final last = DateTime(first.year, first.month + 1, 0).day;
      _selected = DateTime(
        first.year,
        first.month,
        _selected.day > last ? last : _selected.day,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final access = ref.watch(calendarPermissionProvider);
    final today = dayOf(ref.watch(clockProvider)());
    final width = MediaQuery.sizeOf(context).width;
    final side = width > _maxWidth + 2 * NestSpacing.screen
        ? (width - _maxWidth) / 2
        : NestSpacing.screen;

    final grid = monthGrid(_month);
    final events = access == CalendarAccess.full
        ? ref
              .watch(calendarEventsProvider(grid.first, addDays(grid.last, 1)))
              .value
        : null;

    return Scaffold(
      body: SeasonalBackground(
        child: SafeArea(
          bottom: false,
          child: RefreshIndicator(
            onRefresh: () async =>
                ref.read(calendarRefreshProvider.notifier).refresh(),
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                side,
                NestSpacing.screen,
                side,
                NestSpacing.screen + 90 + MediaQuery.paddingOf(context).bottom,
              ),
              children: [
                Row(
                  children: [
                    NestRoundButton(
                      tooltip: MaterialLocalizations.of(
                        context,
                      ).backButtonTooltip,
                      icon: LucideIcons.arrowLeft,
                      onPressed: () => context.canPop()
                          ? context.pop()
                          : context.go(Routes.home),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        l10n.calendarTitle,
                        style: textTheme.headlineMedium,
                      ),
                    ),
                    if (access == CalendarAccess.full) ...[
                      NestRoundButton(
                        tooltip: l10n.calendarChoose,
                        icon: LucideIcons.slidersHorizontal,
                        onPressed: () => showCalendarPicker(context),
                      ),
                      const SizedBox(width: 8),
                      NestRoundButton(
                        tooltip: l10n.calendarAddEvent,
                        icon: LucideIcons.calendarPlus,
                        onPressed: () => addToCalendar(
                          context,
                          ref,
                          start: defaultStart(_selected, today),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: NestSpacing.gap),
                if (access != CalendarAccess.full)
                  CalendarAccessCard(denied: access == CalendarAccess.denied)
                else ...[
                  NestCard(
                    padding: const EdgeInsets.fromLTRB(8, 8, 8, 12),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            IconButton(
                              tooltip: l10n.calendarPreviousMonth,
                              icon: const Icon(LucideIcons.chevronLeft),
                              onPressed: () => _showMonth(
                                DateTime(_month.year, _month.month - 1),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                toBeginningOfSentenceCase(
                                  DateFormat.yMMMM(locale).format(_month),
                                ),
                                textAlign: TextAlign.center,
                                style: textTheme.titleMedium,
                              ),
                            ),
                            IconButton(
                              tooltip: l10n.calendarNextMonth,
                              icon: const Icon(LucideIcons.chevronRight),
                              onPressed: () => _showMonth(
                                DateTime(_month.year, _month.month + 1),
                              ),
                            ),
                          ],
                        ),
                        MonthGrid(
                          days: grid,
                          month: _month,
                          today: today,
                          selected: _selected,
                          events: events ?? const [],
                          onSelect: (d) => setState(() => _selected = d),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: NestSpacing.gap),
                  Text(
                    toBeginningOfSentenceCase(
                      DateFormat.MMMMEEEEd(locale).format(_selected),
                    ),
                    style: textTheme.titleLarge,
                  ),
                  const SizedBox(height: NestSpacing.gapSmall),
                  if (events == null)
                    const Center(child: CircularProgressIndicator.adaptive())
                  else
                    DayAgenda(
                      events: eventsOn(events, _selected),
                      emptyLabel: l10n.calendarNothingPlanned,
                    ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
