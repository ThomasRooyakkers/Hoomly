/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// The signed-in user's notification switches as the app sees them.
abstract class NotificationSettings
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NotificationSettings._({
    required this.taskAssigned,
    required this.shoppingAdded,
    bool? taskDue,
  }) : taskDue = taskDue ?? true;

  factory NotificationSettings({
    required bool taskAssigned,
    required bool shoppingAdded,
    bool? taskDue,
  }) = _NotificationSettingsImpl;

  factory NotificationSettings.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return NotificationSettings(
      taskAssigned: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['taskAssigned'],
      ),
      shoppingAdded: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['shoppingAdded'],
      ),
      taskDue: jsonSerialization['taskDue'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['taskDue']),
    );
  }

  bool taskAssigned;

  bool shoppingAdded;

  /// Reminders for tasks that are due today or overdue (API level 17). An
  /// older app leaves it out, which counts as on.
  bool taskDue;

  /// Returns a shallow copy of this [NotificationSettings]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NotificationSettings copyWith({
    bool? taskAssigned,
    bool? shoppingAdded,
    bool? taskDue,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NotificationSettings',
      'taskAssigned': taskAssigned,
      'shoppingAdded': shoppingAdded,
      'taskDue': taskDue,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NotificationSettings',
      'taskAssigned': taskAssigned,
      'shoppingAdded': shoppingAdded,
      'taskDue': taskDue,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _NotificationSettingsImpl extends NotificationSettings {
  _NotificationSettingsImpl({
    required bool taskAssigned,
    required bool shoppingAdded,
    bool? taskDue,
  }) : super._(
         taskAssigned: taskAssigned,
         shoppingAdded: shoppingAdded,
         taskDue: taskDue,
       );

  /// Returns a shallow copy of this [NotificationSettings]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NotificationSettings copyWith({
    bool? taskAssigned,
    bool? shoppingAdded,
    bool? taskDue,
  }) {
    return NotificationSettings(
      taskAssigned: taskAssigned ?? this.taskAssigned,
      shoppingAdded: shoppingAdded ?? this.shoppingAdded,
      taskDue: taskDue ?? this.taskDue,
    );
  }
}
