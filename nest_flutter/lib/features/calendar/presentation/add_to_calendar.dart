import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/app_localizations.dart';
import 'calendar_providers.dart';

/// Opens the phone's own "new event" screen with these fields filled in. The
/// user checks it and saves it there, in the calendar they choose; Hoomly
/// keeps nothing. Shows a short message if the screen cannot be opened.
Future<void> addToCalendar(
  BuildContext context,
  WidgetRef ref, {
  String? title,
  required DateTime start,
  DateTime? end,
  bool isAllDay = false,
  String? description,
}) async {
  final messenger = ScaffoldMessenger.maybeOf(context);
  final message = AppLocalizations.of(context).calendarOpenFailed;
  try {
    await ref
        .read(calendarGatewayProvider)
        .showNewEvent(
          title: title,
          start: start,
          end: end,
          isAllDay: isAllDay,
          description: description,
        );
  } on Object {
    messenger?.showSnackBar(SnackBar(content: Text(message)));
    return;
  }
  // The event may have been saved: show it in the calendar views.
  ref.read(calendarRefreshProvider.notifier).refresh();
}
