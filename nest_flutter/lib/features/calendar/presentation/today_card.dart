import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:nest_shared/nest_shared.dart';

import '../../../app/router.dart';
import '../../../l10n/app_localizations.dart';
import '../data/calendar_gateway.dart';
import '../domain/calendar_logic.dart';
import 'calendar_providers.dart';
import 'calendar_widgets.dart';

/// The dashboard card with today's appointments from the phone's calendar:
/// up to three that are not over yet. Before calendar access is given it is
/// a one-line invitation; after a refusal it is hidden. Tapping the title
/// opens the Calendar.
class TodayCalendarCard extends ConsumerWidget {
  const TodayCalendarCard({
    super.key,
    required this.now,
    this.max = 3,
    this.tasksDue = 0,
    this.onTasks,
  });

  final DateTime now;
  final int max;

  /// Open tasks due today; a small line at the bottom when above zero.
  final int tasksDue;
  final VoidCallback? onTasks;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = NestColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final access = ref.watch(calendarPermissionProvider);
    if (access == CalendarAccess.denied) return const SizedBox.shrink();

    final today = dayOf(now);
    final events = access == CalendarAccess.full
        ? ref.watch(calendarEventsProvider(today, addDays(today, 1))).value
        : null;
    final upcoming = events == null
        ? const <CalendarEvent>[]
        : upcomingToday(events, now, max: max);
    // Everything of today is over: still show it (dimmed) so it is not lost.
    final earlier = events == null || upcoming.isNotEmpty
        ? const <CalendarEvent>[]
        : eventsOn(events, now).take(max).toList();
    final more = events == null
        ? 0
        : eventsOn(
                events,
                now,
              ).where((e) => e.isAllDay || e.end.isAfter(now)).length -
              upcoming.length;

    return NestCard(
      padding: const EdgeInsets.fromLTRB(
        NestSpacing.screen,
        8,
        NestSpacing.screen,
        NestSpacing.screen - 4,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(NestRadii.badge),
            onTap: () => context.push(Routes.calendar),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Row(
                children: [
                  Icon(
                    LucideIcons.calendarDays,
                    size: 20,
                    color: colors.accentDark,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      access == CalendarAccess.full
                          ? l10n.homeCalendarToday
                          : l10n.homeCalendarConnect,
                      style: textTheme.titleMedium,
                    ),
                  ),
                  Icon(LucideIcons.chevronRight, color: colors.inkMuted),
                ],
              ),
            ),
          ),
          if (access == CalendarAccess.full && events != null)
            if (upcoming.isEmpty && earlier.isNotEmpty) ...[
              Text(
                l10n.homeCalendarDone,
                style: textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
              ),
              Opacity(
                opacity: 0.55,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final e in earlier) EventRow(event: e, dense: true),
                  ],
                ),
              ),
            ] else if (upcoming.isEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  l10n.homeCalendarNothing,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.inkMuted,
                  ),
                ),
              )
            else ...[
              for (final e in upcoming) EventRow(event: e, dense: true),
              if (more > 0)
                Text(
                  l10n.calendarMoreCount(more),
                  style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
                ),
            ],
          if (tasksDue > 0 && access == CalendarAccess.full)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: InkWell(
                borderRadius: BorderRadius.circular(NestRadii.badge),
                onTap: onTasks,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 44),
                  child: Row(
                    children: [
                      Icon(
                        LucideIcons.listChecks,
                        size: 18,
                        color: colors.apricotInk,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        l10n.dashboardTasksToday(tasksDue),
                        style: textTheme.bodyMedium?.copyWith(
                          color: colors.apricotInk,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
