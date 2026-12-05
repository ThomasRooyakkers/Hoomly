// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calendar_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The phone's calendar. Overridden in tests.

@ProviderFor(calendarGateway)
final calendarGatewayProvider = CalendarGatewayProvider._();

/// The phone's calendar. Overridden in tests.

final class CalendarGatewayProvider
    extends
        $FunctionalProvider<CalendarGateway, CalendarGateway, CalendarGateway>
    with $Provider<CalendarGateway> {
  /// The phone's calendar. Overridden in tests.
  CalendarGatewayProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'calendarGatewayProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calendarGatewayHash();

  @$internal
  @override
  $ProviderElement<CalendarGateway> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CalendarGateway create(Ref ref) {
    return calendarGateway(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CalendarGateway value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CalendarGateway>(value),
    );
  }
}

String _$calendarGatewayHash() => r'e5c06e0fb9efad6e9d6f10e2fdff76092927fd4e';

/// Whether Hoomly may read the phone's calendars. Nothing is asked until the
/// user turns the calendar on (a button on the Calendar screen).

@ProviderFor(CalendarPermission)
final calendarPermissionProvider = CalendarPermissionProvider._();

/// Whether Hoomly may read the phone's calendars. Nothing is asked until the
/// user turns the calendar on (a button on the Calendar screen).
final class CalendarPermissionProvider
    extends $NotifierProvider<CalendarPermission, CalendarAccess> {
  /// Whether Hoomly may read the phone's calendars. Nothing is asked until the
  /// user turns the calendar on (a button on the Calendar screen).
  CalendarPermissionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'calendarPermissionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calendarPermissionHash();

  @$internal
  @override
  CalendarPermission create() => CalendarPermission();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CalendarAccess value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CalendarAccess>(value),
    );
  }
}

String _$calendarPermissionHash() =>
    r'25ae19baa8cca84a850b9a4391ff0ea21cc123a8';

/// Whether Hoomly may read the phone's calendars. Nothing is asked until the
/// user turns the calendar on (a button on the Calendar screen).

abstract class _$CalendarPermission extends $Notifier<CalendarAccess> {
  CalendarAccess build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CalendarAccess, CalendarAccess>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CalendarAccess, CalendarAccess>,
              CalendarAccess,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Whether the phone's calendar can be read now.

@ProviderFor(calendarReadable)
final calendarReadableProvider = CalendarReadableProvider._();

/// Whether the phone's calendar can be read now.

final class CalendarReadableProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether the phone's calendar can be read now.
  CalendarReadableProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'calendarReadableProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calendarReadableHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return calendarReadable(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$calendarReadableHash() => r'd95bf9d829986a9aeb694beb0cbfa69f6f3dd738';

/// The calendars of the phone the user chose to show; `null` means all.

@ProviderFor(ChosenCalendars)
final chosenCalendarsProvider = ChosenCalendarsProvider._();

/// The calendars of the phone the user chose to show; `null` means all.
final class ChosenCalendarsProvider
    extends $NotifierProvider<ChosenCalendars, Set<String>?> {
  /// The calendars of the phone the user chose to show; `null` means all.
  ChosenCalendarsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chosenCalendarsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chosenCalendarsHash();

  @$internal
  @override
  ChosenCalendars create() => ChosenCalendars();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Set<String>? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Set<String>?>(value),
    );
  }
}

String _$chosenCalendarsHash() => r'1dc601d282536f54fe1cc41f2cfeae3c8928b84e';

/// The calendars of the phone the user chose to show; `null` means all.

abstract class _$ChosenCalendars extends $Notifier<Set<String>?> {
  Set<String>? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Set<String>?, Set<String>?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Set<String>?, Set<String>?>,
              Set<String>?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// The phone's calendars, for the picker.

@ProviderFor(deviceCalendars)
final deviceCalendarsProvider = DeviceCalendarsProvider._();

/// The phone's calendars, for the picker.

final class DeviceCalendarsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<DeviceCalendarInfo>>,
          List<DeviceCalendarInfo>,
          FutureOr<List<DeviceCalendarInfo>>
        >
    with
        $FutureModifier<List<DeviceCalendarInfo>>,
        $FutureProvider<List<DeviceCalendarInfo>> {
  /// The phone's calendars, for the picker.
  DeviceCalendarsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deviceCalendarsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deviceCalendarsHash();

  @$internal
  @override
  $FutureProviderElement<List<DeviceCalendarInfo>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<DeviceCalendarInfo>> create(Ref ref) {
    return deviceCalendars(ref);
  }
}

String _$deviceCalendarsHash() => r'911c2dd6724a21bb17fe06802654c3d441dbcd0b';

/// Bumped when the app returns to the front or the user pulls to refresh,
/// so appointments added in the calendar app show up.

@ProviderFor(CalendarRefresh)
final calendarRefreshProvider = CalendarRefreshProvider._();

/// Bumped when the app returns to the front or the user pulls to refresh,
/// so appointments added in the calendar app show up.
final class CalendarRefreshProvider
    extends $NotifierProvider<CalendarRefresh, int> {
  /// Bumped when the app returns to the front or the user pulls to refresh,
  /// so appointments added in the calendar app show up.
  CalendarRefreshProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'calendarRefreshProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calendarRefreshHash();

  @$internal
  @override
  CalendarRefresh create() => CalendarRefresh();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$calendarRefreshHash() => r'1600c4b1d587bb6e7dd5d640d9f53a0b2b6aa9ff';

/// Bumped when the app returns to the front or the user pulls to refresh,
/// so appointments added in the calendar app show up.

abstract class _$CalendarRefresh extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// The phone's events in `[from, to)` for the chosen calendars; empty when
/// the calendar cannot be read.

@ProviderFor(calendarEvents)
final calendarEventsProvider = CalendarEventsFamily._();

/// The phone's events in `[from, to)` for the chosen calendars; empty when
/// the calendar cannot be read.

final class CalendarEventsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CalendarEvent>>,
          List<CalendarEvent>,
          FutureOr<List<CalendarEvent>>
        >
    with
        $FutureModifier<List<CalendarEvent>>,
        $FutureProvider<List<CalendarEvent>> {
  /// The phone's events in `[from, to)` for the chosen calendars; empty when
  /// the calendar cannot be read.
  CalendarEventsProvider._({
    required CalendarEventsFamily super.from,
    required (DateTime, DateTime) super.argument,
  }) : super(
         retry: null,
         name: r'calendarEventsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$calendarEventsHash();

  @override
  String toString() {
    return r'calendarEventsProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<List<CalendarEvent>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CalendarEvent>> create(Ref ref) {
    final argument = this.argument as (DateTime, DateTime);
    return calendarEvents(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is CalendarEventsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$calendarEventsHash() => r'8228cd7839afa29b518709e4443056264dd5c56a';

/// The phone's events in `[from, to)` for the chosen calendars; empty when
/// the calendar cannot be read.

final class CalendarEventsFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<List<CalendarEvent>>,
          (DateTime, DateTime)
        > {
  CalendarEventsFamily._()
    : super(
        retry: null,
        name: r'calendarEventsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The phone's events in `[from, to)` for the chosen calendars; empty when
  /// the calendar cannot be read.

  CalendarEventsProvider call(DateTime from, DateTime to) =>
      CalendarEventsProvider._(argument: (from, to), from: this);

  @override
  String toString() => r'calendarEventsProvider';
}
