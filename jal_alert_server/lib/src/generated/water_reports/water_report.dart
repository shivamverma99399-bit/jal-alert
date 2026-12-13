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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

/// A community water-supply status report.
abstract class WaterReport
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  WaterReport._({
    this.id,
    required this.locality,
    this.landmark,
    required this.status,
    this.description,
    required this.createdAt,
  });

  factory WaterReport({
    int? id,
    required String locality,
    String? landmark,
    required String status,
    String? description,
    required DateTime createdAt,
  }) = _WaterReportImpl;

  factory WaterReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return WaterReport(
      id: jsonSerialization['id'] as int?,
      locality: jsonSerialization['locality'] as String,
      landmark: jsonSerialization['landmark'] as String?,
      status: jsonSerialization['status'] as String,
      description: jsonSerialization['description'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = WaterReportTable();

  static const db = WaterReportRepository._();

  @override
  int? id;

  /// Name of the locality or neighborhood (required).
  String locality;

  /// Optional nearby landmark.
  String? landmark;

  /// Water status: Available, No Water, Low Pressure, Dirty Water, or Leakage.
  String status;

  /// Optional short description of the issue.
  String? description;

  /// UTC timestamp when the report was submitted.
  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [WaterReport]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  WaterReport copyWith({
    int? id,
    String? locality,
    String? landmark,
    String? status,
    String? description,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WaterReport',
      if (id != null) 'id': id,
      'locality': locality,
      if (landmark != null) 'landmark': landmark,
      'status': status,
      if (description != null) 'description': description,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WaterReport',
      if (id != null) 'id': id,
      'locality': locality,
      if (landmark != null) 'landmark': landmark,
      'status': status,
      if (description != null) 'description': description,
      'createdAt': createdAt.toJson(),
    };
  }

  static WaterReportInclude include() {
    return WaterReportInclude._();
  }

  static WaterReportIncludeList includeList({
    _is.WhereExpressionBuilder<WaterReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WaterReportTable>? orderBy,
    _is.OrderByListBuilder<WaterReportTable>? orderByList,
    WaterReportInclude? include,
  }) {
    return WaterReportIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(WaterReport.t),
      orderByList: orderByList?.call(WaterReport.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WaterReportImpl extends WaterReport {
  _WaterReportImpl({
    int? id,
    required String locality,
    String? landmark,
    required String status,
    String? description,
    required DateTime createdAt,
  }) : super._(
         id: id,
         locality: locality,
         landmark: landmark,
         status: status,
         description: description,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [WaterReport]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  WaterReport copyWith({
    Object? id = _Undefined,
    String? locality,
    Object? landmark = _Undefined,
    String? status,
    Object? description = _Undefined,
    DateTime? createdAt,
  }) {
    return WaterReport(
      id: id is int? ? id : this.id,
      locality: locality ?? this.locality,
      landmark: landmark is String? ? landmark : this.landmark,
      status: status ?? this.status,
      description: description is String? ? description : this.description,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class WaterReportUpdateTable extends _is.UpdateTable<WaterReportTable> {
  WaterReportUpdateTable(super.table);

  _is.ColumnValue<String, String> locality(String value) => _is.ColumnValue(
    table.locality,
    value,
  );

  _is.ColumnValue<String, String> landmark(String? value) => _is.ColumnValue(
    table.landmark,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> description(String? value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class WaterReportTable extends _is.Table<int?> {
  WaterReportTable({super.tableRelation}) : super(tableName: 'water_report') {
    updateTable = WaterReportUpdateTable(this);
    locality = _is.ColumnString(
      'locality',
      this,
    );
    landmark = _is.ColumnString(
      'landmark',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final WaterReportUpdateTable updateTable;

  /// Name of the locality or neighborhood (required).
  late final _is.ColumnString locality;

  /// Optional nearby landmark.
  late final _is.ColumnString landmark;

  /// Water status: Available, No Water, Low Pressure, Dirty Water, or Leakage.
  late final _is.ColumnString status;

  /// Optional short description of the issue.
  late final _is.ColumnString description;

  /// UTC timestamp when the report was submitted.
  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    locality,
    landmark,
    status,
    description,
    createdAt,
  ];
}

class WaterReportInclude extends _is.IncludeObject {
  WaterReportInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => WaterReport.t;
}

class WaterReportIncludeList extends _is.IncludeList {
  WaterReportIncludeList._({
    _is.WhereExpressionBuilder<WaterReportTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(WaterReport.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => WaterReport.t;
}

class WaterReportRepository {
  const WaterReportRepository._();

  /// Returns a list of [WaterReport]s matching the given query parameters.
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
  Future<List<WaterReport>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WaterReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WaterReportTable>? orderBy,
    _is.OrderByListBuilder<WaterReportTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<WaterReport>(
      where: where?.call(WaterReport.t),
      orderBy: orderBy?.call(WaterReport.t),
      orderByList: orderByList?.call(WaterReport.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [WaterReport]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `WaterReport.t`.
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
  _ida.Stream<List<WaterReport>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WaterReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WaterReportTable>? orderBy,
    _is.OrderByListBuilder<WaterReportTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<WaterReport>(
      where: where?.call(WaterReport.t),
      orderBy: orderBy?.call(WaterReport.t),
      orderByList: orderByList?.call(WaterReport.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [WaterReport] matching the given query parameters.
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
  Future<WaterReport?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WaterReportTable>? where,
    int? offset,
    _is.OrderByBuilder<WaterReportTable>? orderBy,
    _is.OrderByListBuilder<WaterReportTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<WaterReport>(
      where: where?.call(WaterReport.t),
      orderBy: orderBy?.call(WaterReport.t),
      orderByList: orderByList?.call(WaterReport.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [WaterReport] by its [id] or null if no such row exists.
  Future<WaterReport?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<WaterReport>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [WaterReport]s in the list and returns the inserted rows.
  ///
  /// The returned [WaterReport]s will have their `id` fields set.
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
  Future<List<WaterReport>> insert(
    _is.DatabaseSession session,
    List<WaterReport> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<WaterReport>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [WaterReport] and returns the inserted row.
  ///
  /// The returned [WaterReport] will have its `id` field set.
  Future<WaterReport> insertRow(
    _is.DatabaseSession session,
    WaterReport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<WaterReport>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [WaterReport]s in the list and returns the resulting rows.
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
  /// The returned [WaterReport]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WaterReport>> upsert(
    _is.DatabaseSession session,
    List<WaterReport> rows, {
    required _is.ColumnSelections<WaterReportTable> conflictColumns,
    _is.ColumnSelections<WaterReportTable>? updateColumns,
    _is.WhereExpressionBuilder<WaterReportTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<WaterReport>(
      rows,
      conflictColumns: conflictColumns(WaterReport.t),
      updateColumns: updateColumns?.call(WaterReport.t),
      updateWhere: updateWhere?.call(WaterReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [WaterReport] and returns the resulting row.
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
  /// The returned [WaterReport] will have its `id` field set.
  Future<WaterReport?> upsertRow(
    _is.DatabaseSession session,
    WaterReport row, {
    required _is.ColumnSelections<WaterReportTable> conflictColumns,
    _is.ColumnSelections<WaterReportTable>? updateColumns,
    _is.WhereExpressionBuilder<WaterReportTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<WaterReport>(
      row,
      conflictColumns: conflictColumns(WaterReport.t),
      updateColumns: updateColumns?.call(WaterReport.t),
      updateWhere: updateWhere?.call(WaterReport.t),
      transaction: transaction,
    );
  }

  /// Updates all [WaterReport]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WaterReport>> update(
    _is.DatabaseSession session,
    List<WaterReport> rows, {
    _is.ColumnSelections<WaterReportTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<WaterReport>(
      rows,
      columns: columns?.call(WaterReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [WaterReport]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<WaterReport> updateRow(
    _is.DatabaseSession session,
    WaterReport row, {
    _is.ColumnSelections<WaterReportTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<WaterReport>(
      row,
      columns: columns?.call(WaterReport.t),
      transaction: transaction,
    );
  }

  /// Updates a single [WaterReport] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<WaterReport?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<WaterReportUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<WaterReport>(
      id,
      columnValues: columnValues(WaterReport.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [WaterReport]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<WaterReport>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<WaterReportUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<WaterReportTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WaterReportTable>? orderBy,
    _is.OrderByListBuilder<WaterReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<WaterReport>(
      columnValues: columnValues(WaterReport.t.updateTable),
      where: where(WaterReport.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(WaterReport.t),
      orderByList: orderByList?.call(WaterReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [WaterReport]s in the list and returns the deleted rows.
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
  Future<List<WaterReport>> delete(
    _is.DatabaseSession session,
    List<WaterReport> rows, {
    _is.OrderByBuilder<WaterReportTable>? orderBy,
    _is.OrderByListBuilder<WaterReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<WaterReport>(
      rows,
      orderBy: orderBy?.call(WaterReport.t),
      orderByList: orderByList?.call(WaterReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [WaterReport].
  Future<WaterReport> deleteRow(
    _is.DatabaseSession session,
    WaterReport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<WaterReport>(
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
  Future<List<WaterReport>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WaterReportTable> where,
    _is.OrderByBuilder<WaterReportTable>? orderBy,
    _is.OrderByListBuilder<WaterReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<WaterReport>(
      where: where(WaterReport.t),
      orderBy: orderBy?.call(WaterReport.t),
      orderByList: orderByList?.call(WaterReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WaterReportTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<WaterReport>(
      where: where?.call(WaterReport.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [WaterReport] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WaterReportTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<WaterReport>(
      where: where(WaterReport.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
