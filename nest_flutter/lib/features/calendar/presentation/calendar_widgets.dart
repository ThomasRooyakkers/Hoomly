import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:nest_shared/nest_shared.dart';

import '../../../l10n/app_localizations.dart';
import '../data/calendar_gateway.dart';
import '../domain/calendar_logic.dart';
import 'calendar_providers.dart';

/// The `#RRGGBB` colour of a calendar or event, or `null`.
Color? colorFromHex(String? hex) {
  if (hex == null) return null;
  final value = int.tryParse(hex.replaceFirst('#', ''), radix: 16);
  return value == null || hex.replaceFirst('#', '').length != 6
      ? null
      : Color(0xFF000000 | value);
}

/// "18:30" or "18:30–19:30" in the user's locale; "All day" for all-day.
String eventTimeLabel(
  AppLocalizations l10n,
  String locale,
  CalendarEvent event,
) {
  if (event.isAllDay) return l10n.calendarAllDay;
  final f = DateFormat.Hm(locale);
  return '${f.format(event.start)}–${f.format(event.end)}';
}

/// One appointment: a colour bar, the time and the title. Tapping opens it
/// in the phone's calendar app.
class EventRow extends ConsumerWidget {
  const EventRow({super.key, required this.event, this.dense = false});

  final CalendarEvent event;

  /// Smaller, for cards that show a few lines.
  final bool dense;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = NestColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final bar = colorFromHex(event.colorHex) ?? colors.accent;
    final time = eventTimeLabel(l10n, locale, event);
    final title = event.title.isEmpty ? '–' : event.title;

    return Semantics(
      button: true,
      label: '$time, $title',
      excludeSemantics: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(NestRadii.tile),
        onTap: () async {
          try {
            await ref.read(calendarGatewayProvider).showEvent(event.id);
          } on Object {
            // The event was removed meanwhile; the next refresh drops it.
          }
          ref.read(calendarRefreshProvider.notifier).refresh();
        },
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: dense ? 44 : 56),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                Container(
                  width: 4,
                  height: dense ? 30 : 38,
                  decoration: BoxDecoration(
                    color: bar,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleSmall,
                      ),
                      Text(
                        event.location == null || event.location!.isEmpty
                            ? time
                            : '$time · ${event.location}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The appointments of one day in a card, or [emptyLabel].
class DayAgenda extends StatelessWidget {
  const DayAgenda({super.key, required this.events, required this.emptyLabel});

  final List<CalendarEvent> events;
  final String emptyLabel;

  @override
  Widget build(BuildContext context) {
    final colors = NestColors.of(context);
    return NestCard(
      child: events.isEmpty
          ? Text(
              emptyLabel,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [for (final e in events) EventRow(event: e)],
            ),
    );
  }
}

/// The month grid: weekday initials, then six weeks of days. A dot marks the
/// days with appointments; the selected day is filled, today is outlined.
class MonthGrid extends StatelessWidget {
  const MonthGrid({
    super.key,
    required this.days,
    required this.month,
    required this.today,
    required this.selected,
    required this.events,
    required this.onSelect,
  });

  final List<DateTime> days;
  final DateTime month;
  final DateTime today;
  final DateTime selected;
  final List<CalendarEvent> events;
  final ValueChanged<DateTime> onSelect;

  @override
  Widget build(BuildContext context) {
    final colors = NestColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final weekdays = DateFormat.E(locale);

    // The grid cells are a fixed size; large text scales only a little
    // here (the day's appointments below scale fully).
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.2,
      child: Column(
        children: [
          Row(
            children: [
              for (final d in days.take(7))
                Expanded(
                  child: Center(
                    child: ExcludeSemantics(
                      child: Text(
                        toBeginningOfSentenceCase(weekdays.format(d)).substring(
                          0,
                          1,
                        ),
                        style: textTheme.labelMedium,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          for (var week = 0; week < 6; week++)
            Row(
              children: [
                for (final day in days.skip(week * 7).take(7))
                  Expanded(
                    child: _DayCell(
                      day: day,
                      inMonth: day.month == month.month,
                      isToday: day == today,
                      isSelected: day == selected,
                      hasEvents: events.any((e) => occursOn(e, day)),
                      colors: colors,
                      onTap: () => onSelect(day),
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.inMonth,
    required this.isToday,
    required this.isSelected,
    required this.hasEvents,
    required this.colors,
    required this.onTap,
  });

  final DateTime day;
  final bool inMonth;
  final bool isToday;
  final bool isSelected;
  final bool hasEvents;
  final NestColors colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final ink = isSelected
        ? colors.surface
        : inMonth
        ? colors.ink
        : colors.inkMuted;
    return Semantics(
      button: true,
      selected: isSelected,
      label: DateFormat.MMMMEEEEd(locale).format(day),
      excludeSemantics: true,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          height: 48,
          child: Center(
            child: Container(
              width: 40,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? colors.accentDark : null,
                border: isToday && !isSelected
                    ? Border.all(color: colors.accentDark, width: 1.5)
                    : null,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${day.day}',
                    style: textTheme.bodyMedium?.copyWith(
                      color: ink,
                      fontWeight: isToday ? FontWeight.w700 : null,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Container(
                    width: 5,
                    height: 5,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: hasEvents
                          ? (isSelected ? colors.surface : colors.accent)
                          : null,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Asks for calendar access (first time) or points to the phone's settings
/// (after a refusal). Shown instead of the calendar until access is given.
class CalendarAccessCard extends ConsumerWidget {
  const CalendarAccessCard({super.key, required this.denied});

  final bool denied;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    return NestCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.calendarConnectTitle, style: textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(
            denied ? l10n.calendarDeniedBody : l10n.calendarConnectBody,
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: NestSpacing.gap),
          FilledButton(
            onPressed: denied
                ? () => ref.read(calendarGatewayProvider).openSystemSettings()
                : () => ref.read(calendarPermissionProvider.notifier).request(),
            child: Text(
              denied ? l10n.calendarOpenSettings : l10n.calendarConnectButton,
            ),
          ),
        ],
      ),
    );
  }
}

/// A sheet to choose which of the phone's calendars Hoomly shows.
Future<void> showCalendarPicker(BuildContext context) => showModalBottomSheet(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (_) => const _CalendarPicker(),
);

class _CalendarPicker extends ConsumerWidget {
  const _CalendarPicker();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final calendars = ref.watch(deviceCalendarsProvider).value ?? const [];
    final chosen = ref.watch(chosenCalendarsProvider);
    final all = [for (final c in calendars) c.id];

    bool isOn(DeviceCalendarInfo c) => chosen == null || chosen.contains(c.id);

    void toggle(DeviceCalendarInfo c, bool on) {
      final next = {...(chosen ?? all.toSet())};
      on ? next.add(c.id) : next.remove(c.id);
      // Everything on again is stored as "all", so new calendars show too.
      ref
          .read(chosenCalendarsProvider.notifier)
          .set(next.length == all.length ? null : next);
    }

    return SafeArea(
      child: ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.fromLTRB(
          NestSpacing.screen,
          0,
          NestSpacing.screen,
          NestSpacing.screen,
        ),
        children: [
          Text(l10n.calendarChoose, style: textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(l10n.calendarChooseHint, style: textTheme.bodyMedium),
          const SizedBox(height: 8),
          for (final c in calendars)
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              secondary: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color:
                      colorFromHex(c.colorHex) ?? NestColors.of(context).accent,
                  shape: BoxShape.circle,
                ),
              ),
              title: Text(c.name),
              subtitle: c.accountName == null ? null : Text(c.accountName!),
              value: isOn(c),
              onChanged: (on) => toggle(c, on),
            ),
        ],
      ),
    );
  }
}

/// A line on a meal plan day: "Busy evening: Football 18:30" (+ how many
/// more). Tapping lists that evening's appointments.
class BusyEveningChip extends StatelessWidget {
  const BusyEveningChip({super.key, required this.day, required this.events});

  /// The day (date part only).
  final DateTime day;

  /// The timed events of its evening, in order; not empty.
  final List<CalendarEvent> events;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = NestColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final first = events.first;
    final label = l10n.calendarBusyEveningAt(
      first.title.isEmpty ? l10n.calendarBusyEvening : first.title,
      DateFormat.Hm(locale).format(first.start),
    );
    final more = events.length - 1;

    return Semantics(
      button: true,
      label: more > 0 ? '$label, ${l10n.calendarMoreCount(more)}' : label,
      excludeSemantics: true,
      child: Material(
        color: colors.rose,
        borderRadius: BorderRadius.circular(NestRadii.badge * 2),
        child: InkWell(
          borderRadius: BorderRadius.circular(NestRadii.badge * 2),
          onTap: () => showModalBottomSheet<void>(
            context: context,
            showDragHandle: true,
            isScrollControlled: true,
            builder: (_) => _EveningSheet(day: day, events: events),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Row(
                children: [
                  Icon(
                    LucideIcons.calendarClock,
                    size: 18,
                    color: colors.roseInk,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      more > 0
                          ? '$label  ${l10n.calendarMoreCount(more)}'
                          : label,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colors.roseInk,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _EveningSheet extends StatelessWidget {
  const _EveningSheet({required this.day, required this.events});

  final DateTime day;
  final List<CalendarEvent> events;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    return SafeArea(
      child: ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.fromLTRB(
          NestSpacing.screen,
          0,
          NestSpacing.screen,
          NestSpacing.screen,
        ),
        children: [
          Text(
            l10n.calendarEveningOf(
              toBeginningOfSentenceCase(
                DateFormat.MMMMEEEEd(locale).format(day),
              ),
            ),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          for (final e in events) EventRow(event: e),
        ],
      ),
    );
  }
}
