/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:nest_server/src/generated/protocol.dart' as _imc1swab;
import 'package:serverpod/serverpod.dart' as _is;
import '../push/task_reminder_kind.dart' as _ihfqgosd;
import '../tasks/task.dart' as _if91w2qc;

/// A task due/overdue push that was already sent, so it is sent once only
/// (API level 17). Not exposed to apps. A task whose due day or time is
/// changed gets a new [dueKey], so it can remind again.
abstract class TaskReminder
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  TaskReminder._({
    this.id,
    required this.taskId,
    this.task,
    required this.kind,
    required this.dueKey,
    DateTime? sentAt,
  }) : sentAt = sentAt ?? DateTime.now();

  factory TaskReminder({
    int? id,
    required int taskId,
    _if91w2qc.Task? task,
    required _ihfqgosd.TaskReminderKind kind,
    required String dueKey,
    DateTime? sentAt,
  }) = _TaskReminderImpl;

  factory TaskReminder.fromJson(Map<String, dynamic> jsonSerialization) {
    return TaskReminder(
      id: jsonSerialization['id'] as int?,
      taskId: jsonSerialization['taskId'] as int,
      task: jsonSerialization['task'] == null
          ? null
          : _imc1swab.Protocol().deserialize<_if91w2qc.Task>(
              jsonSerialization['task'],
            ),
      kind: _ihfqgosd.TaskReminderKind.fromJson(
        (jsonSerialization['kind'] as String),
      ),
      dueKey: jsonSerialization['dueKey'] as String,
      sentAt: jsonSerialization['sentAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['sentAt']),
    );
  }

  static final t = TaskReminderTable();

  static const db = TaskReminderRepository._();

  @override
  int? id;

  int taskId;

  _if91w2qc.Task? task;

  _ihfqgosd.TaskReminderKind kind;

  /// The due day and time the reminder was for.
  String dueKey;

  DateTime sentAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [TaskReminder]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TaskReminder copyWith({
    int? id,
    int? taskId,
    _if91w2qc.Task? task = const _UndefinedTaskReminder$task(),
    _ihfqgosd.TaskReminderKind? kind,
    String? dueKey,
    DateTime? sentAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TaskReminder',
      if (id != null) 'id': id,
      'taskId': taskId,
      if (task != null) 'task': task?.toJson(),
      'kind': kind.toJson(),
      'dueKey': dueKey,
      'sentAt': sentAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static TaskReminderInclude include({_if91w2qc.TaskInclude? task}) {
    return TaskReminderInclude._(task: task);
  }

  static TaskReminderIncludeList includeList({
    _is.WhereExpressionBuilder<TaskReminderTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TaskReminderTable>? orderBy,
    _is.OrderByListBuilder<TaskReminderTable>? orderByList,
    TaskReminderInclude? include,
  }) {
    return TaskReminderIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TaskReminder.t),
      orderByList: orderByList?.call(TaskReminder.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedTaskReminder$task extends _is.UndefinedSentinel
    implements _if91w2qc.Task {
  const _UndefinedTaskReminder$task();
}

class _TaskReminderImpl extends TaskReminder {
  _TaskReminderImpl({
    int? id,
    required int taskId,
    _if91w2qc.Task? task,
    required _ihfqgosd.TaskReminderKind kind,
    required String dueKey,
    DateTime? sentAt,
  }) : super._(
         id: id,
         taskId: taskId,
         task: task,
         kind: kind,
         dueKey: dueKey,
         sentAt: sentAt,
       );

  /// Returns a shallow copy of this [TaskReminder]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TaskReminder copyWith({
    Object? id = _Undefined,
    int? taskId,
    _if91w2qc.Task? task = const _UndefinedTaskReminder$task(),
    _ihfqgosd.TaskReminderKind? kind,
    String? dueKey,
    DateTime? sentAt,
  }) {
    return TaskReminder(
      id: id is int? ? id : this.id,
      taskId: taskId ?? this.taskId,
      task: task is _is.UndefinedSentinel ? this.task?.copyWith() : task,
      kind: kind ?? this.kind,
      dueKey: dueKey ?? this.dueKey,
      sentAt: sentAt ?? this.sentAt,
    );
  }
}

class TaskReminderUpdateTable extends _is.UpdateTable<TaskReminderTable> {
  TaskReminderUpdateTable(super.table);

  _is.ColumnValue<int, int> taskId(int value) => _is.ColumnValue(
    table.taskId,
    value,
  );

  _is.ColumnValue<_ihfqgosd.TaskReminderKind, _ihfqgosd.TaskReminderKind> kind(
    _ihfqgosd.TaskReminderKind value,
  ) => _is.ColumnValue(
    table.kind,
    value,
  );

  _is.ColumnValue<String, String> dueKey(String value) => _is.ColumnValue(
    table.dueKey,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> sentAt(DateTime value) => _is.ColumnValue(
    table.sentAt,
    value,
  );
}

class TaskReminderTable extends _is.Table<int?> {
  TaskReminderTable({super.tableRelation}) : super(tableName: 'task_reminder') {
    updateTable = TaskReminderUpdateTable(this);
    taskId = _is.ColumnInt(
      'taskId',
      this,
    );
    kind = _is.ColumnEnum(
      'kind',
      this,
      _is.EnumSerialization.byName,
    );
    dueKey = _is.ColumnString(
      'dueKey',
      this,
    );
    sentAt = _is.ColumnDateTime(
      'sentAt',
      this,
      hasDefault: true,
    );
  }

  late final TaskReminderUpdateTable updateTable;

  late final _is.ColumnInt taskId;

  _if91w2qc.TaskTable? _task;

  late final _is.ColumnEnum<_ihfqgosd.TaskReminderKind> kind;

  /// The due day and time the reminder was for.
  late final _is.ColumnString dueKey;

  late final _is.ColumnDateTime sentAt;

  _if91w2qc.TaskTable get task {
    if (_task != null) return _task!;
    _task = _is.createRelationTable(
      relationFieldName: 'task',
      field: TaskReminder.t.taskId,
      foreignField: _if91w2qc.Task.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _if91w2qc.TaskTable(tableRelation: foreignTableRelation),
    );
    return _task!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    taskId,
    kind,
    dueKey,
    sentAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'task') {
      return task;
    }
    return null;
  }
}

class TaskReminderInclude extends _is.IncludeObject {
  TaskReminderInclude._({_if91w2qc.TaskInclude? task}) {
    _task = task;
  }

  _if91w2qc.TaskInclude? _task;

  @override
  Map<String, _is.Include?> get includes => {'task': _task};

  @override
  _is.Table<int?> get table => TaskReminder.t;
}

class TaskReminderIncludeList extends _is.IncludeList {
  TaskReminderIncludeList._({
    _is.WhereExpressionBuilder<TaskReminderTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TaskReminder.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => TaskReminder.t;
}

class TaskReminderRepository {
  const TaskReminderRepository._();

  final attachRow = const TaskReminderAttachRowRepository._();

  /// Returns a list of [TaskReminder]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<TaskReminder>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TaskReminderTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TaskReminderTable>? orderBy,
    _is.OrderByListBuilder<TaskReminderTable>? orderByList,
    _is.Transaction? transaction,
    TaskReminderInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TaskReminder>(
      where: where?.call(TaskReminder.t),
      orderBy: orderBy?.call(TaskReminder.t),
      orderByList: orderByList?.call(TaskReminder.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [TaskReminder]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `TaskReminder.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<TaskReminder>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TaskReminderTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TaskReminderTable>? orderBy,
    _is.OrderByListBuilder<TaskReminderTable>? orderByList,
    TaskReminderInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<TaskReminder>(
      where: where?.call(TaskReminder.t),
      orderBy: orderBy?.call(TaskReminder.t),
      orderByList: orderByList?.call(TaskReminder.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [TaskReminder] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<TaskReminder?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TaskReminderTable>? where,
    int? offset,
    _is.OrderByBuilder<TaskReminderTable>? orderBy,
    _is.OrderByListBuilder<TaskReminderTable>? orderByList,
    _is.Transaction? transaction,
    TaskReminderInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TaskReminder>(
      where: where?.call(TaskReminder.t),
      orderBy: orderBy?.call(TaskReminder.t),
      orderByList: orderByList?.call(TaskReminder.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TaskReminder] by its [id] or null if no such row exists.
  Future<TaskReminder?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    TaskReminderInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TaskReminder>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TaskReminder]s in the list and returns the inserted rows.
  ///
  /// The returned [TaskReminder]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TaskReminder>> insert(
    _is.DatabaseSession session,
    List<TaskReminder> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TaskReminder>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TaskReminder] and returns the inserted row.
  ///
  /// The returned [TaskReminder] will have its `id` field set.
  Future<TaskReminder> insertRow(
    _is.DatabaseSession session,
    TaskReminder row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TaskReminder>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TaskReminder]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [TaskReminder]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TaskReminder>> upsert(
    _is.DatabaseSession session,
    List<TaskReminder> rows, {
    required _is.ColumnSelections<TaskReminderTable> conflictColumns,
    _is.ColumnSelections<TaskReminderTable>? updateColumns,
    _is.WhereExpressionBuilder<TaskReminderTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TaskReminder>(
      rows,
      conflictColumns: conflictColumns(TaskReminder.t),
      updateColumns: updateColumns?.call(TaskReminder.t),
      updateWhere: updateWhere?.call(TaskReminder.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TaskReminder] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [TaskReminder] will have its `id` field set.
  Future<TaskReminder?> upsertRow(
    _is.DatabaseSession session,
    TaskReminder row, {
    required _is.ColumnSelections<TaskReminderTable> conflictColumns,
    _is.ColumnSelections<TaskReminderTable>? updateColumns,
    _is.WhereExpressionBuilder<TaskReminderTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TaskReminder>(
      row,
      conflictColumns: conflictColumns(TaskReminder.t),
      updateColumns: updateColumns?.call(TaskReminder.t),
      updateWhere: updateWhere?.call(TaskReminder.t),
      transaction: transaction,
    );
  }

  /// Updates all [TaskReminder]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TaskReminder>> update(
    _is.DatabaseSession session,
    List<TaskReminder> rows, {
    _is.ColumnSelections<TaskReminderTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TaskReminder>(
      rows,
      columns: columns?.call(TaskReminder.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TaskReminder]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TaskReminder> updateRow(
    _is.DatabaseSession session,
    TaskReminder row, {
    _is.ColumnSelections<TaskReminderTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TaskReminder>(
      row,
      columns: columns?.call(TaskReminder.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TaskReminder] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TaskReminder?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TaskReminderUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TaskReminder>(
      id,
      columnValues: columnValues(TaskReminder.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TaskReminder]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TaskReminder>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TaskReminderUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<TaskReminderTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TaskReminderTable>? orderBy,
    _is.OrderByListBuilder<TaskReminderTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TaskReminder>(
      columnValues: columnValues(TaskReminder.t.updateTable),
      where: where(TaskReminder.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TaskReminder.t),
      orderByList: orderByList?.call(TaskReminder.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TaskReminder]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TaskReminder>> delete(
    _is.DatabaseSession session,
    List<TaskReminder> rows, {
    _is.OrderByBuilder<TaskReminderTable>? orderBy,
    _is.OrderByListBuilder<TaskReminderTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TaskReminder>(
      rows,
      orderBy: orderBy?.call(TaskReminder.t),
      orderByList: orderByList?.call(TaskReminder.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TaskReminder].
  Future<TaskReminder> deleteRow(
    _is.DatabaseSession session,
    TaskReminder row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TaskReminder>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TaskReminder>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TaskReminderTable> where,
    _is.OrderByBuilder<TaskReminderTable>? orderBy,
    _is.OrderByListBuilder<TaskReminderTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TaskReminder>(
      where: where(TaskReminder.t),
      orderBy: orderBy?.call(TaskReminder.t),
      orderByList: orderByList?.call(TaskReminder.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TaskReminderTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TaskReminder>(
      where: where?.call(TaskReminder.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TaskReminder] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TaskReminderTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TaskReminder>(
      where: where(TaskReminder.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class TaskReminderAttachRowRepository {
  const TaskReminderAttachRowRepository._();

  /// Creates a relation between the given [TaskReminder] and [Task]
  /// by setting the [TaskReminder]'s foreign key `taskId` to refer to the [Task].
  Future<void> task(
    _is.DatabaseSession session,
    TaskReminder taskReminder,
    _if91w2qc.Task task, {
    _is.Transaction? transaction,
  }) async {
    if (taskReminder.id == null) {
      throw ArgumentError.notNull('taskReminder.id');
    }
    if (task.id == null) {
      throw ArgumentError.notNull('task.id');
    }

    var $taskReminder = taskReminder.copyWith(taskId: task.id);
    await session.db.updateRow<TaskReminder>(
      $taskReminder,
      columns: [TaskReminder.t.taskId],
      transaction: transaction,
    );
  }
}
