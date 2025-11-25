/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _i1;

/// 메모 모델
abstract class Memo implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Memo._({
    this.id,
    required this.title,
    required this.content,
    this.createdAt,
    this.updatedAt,
  });

  factory Memo({
    int? id,
    required String title,
    required String content,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _MemoImpl;

  factory Memo.fromJson(Map<String, dynamic> jsonSerialization) {
    return Memo(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      content: jsonSerialization['content'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = MemoTable();

  static const db = MemoRepository._();

  @override
  int? id;

  /// 제목
  String title;

  /// 내용
  String content;

  /// 생성일시
  DateTime? createdAt;

  /// 수정일시
  DateTime? updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Memo]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Memo copyWith({
    int? id,
    String? title,
    String? content,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'content': content,
      if (createdAt != null) 'createdAt': createdAt?.toJson(),
      if (updatedAt != null) 'updatedAt': updatedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'content': content,
      if (createdAt != null) 'createdAt': createdAt?.toJson(),
      if (updatedAt != null) 'updatedAt': updatedAt?.toJson(),
    };
  }

  static MemoInclude include() {
    return MemoInclude._();
  }

  static MemoIncludeList includeList({
    _i1.WhereExpressionBuilder<MemoTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<MemoTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<MemoTable>? orderByList,
    MemoInclude? include,
  }) {
    return MemoIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Memo.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Memo.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MemoImpl extends Memo {
  _MemoImpl({
    int? id,
    required String title,
    required String content,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
          id: id,
          title: title,
          content: content,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  /// Returns a shallow copy of this [Memo]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Memo copyWith({
    Object? id = _Undefined,
    String? title,
    String? content,
    Object? createdAt = _Undefined,
    Object? updatedAt = _Undefined,
  }) {
    return Memo(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      createdAt: createdAt is DateTime? ? createdAt : this.createdAt,
      updatedAt: updatedAt is DateTime? ? updatedAt : this.updatedAt,
    );
  }
}

class MemoTable extends _i1.Table<int?> {
  MemoTable({super.tableRelation}) : super(tableName: 'memo') {
    title = _i1.ColumnString(
      'title',
      this,
    );
    content = _i1.ColumnString(
      'content',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _i1.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  /// 제목
  late final _i1.ColumnString title;

  /// 내용
  late final _i1.ColumnString content;

  /// 생성일시
  late final _i1.ColumnDateTime createdAt;

  /// 수정일시
  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
        id,
        title,
        content,
        createdAt,
        updatedAt,
      ];
}

class MemoInclude extends _i1.IncludeObject {
  MemoInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => Memo.t;
}

class MemoIncludeList extends _i1.IncludeList {
  MemoIncludeList._({
    _i1.WhereExpressionBuilder<MemoTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Memo.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Memo.t;
}

class MemoRepository {
  const MemoRepository._();

  /// Returns a list of [Memo]s matching the given query parameters.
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
  Future<List<Memo>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<MemoTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<MemoTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<MemoTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<Memo>(
      where: where?.call(Memo.t),
      orderBy: orderBy?.call(Memo.t),
      orderByList: orderByList?.call(Memo.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [Memo] matching the given query parameters.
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
  Future<Memo?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<MemoTable>? where,
    int? offset,
    _i1.OrderByBuilder<MemoTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<MemoTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<Memo>(
      where: where?.call(Memo.t),
      orderBy: orderBy?.call(Memo.t),
      orderByList: orderByList?.call(Memo.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [Memo] by its [id] or null if no such row exists.
  Future<Memo?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<Memo>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [Memo]s in the list and returns the inserted rows.
  ///
  /// The returned [Memo]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<Memo>> insert(
    _i1.Session session,
    List<Memo> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Memo>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [Memo] and returns the inserted row.
  ///
  /// The returned [Memo] will have its `id` field set.
  Future<Memo> insertRow(
    _i1.Session session,
    Memo row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Memo>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Memo]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Memo>> update(
    _i1.Session session,
    List<Memo> rows, {
    _i1.ColumnSelections<MemoTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Memo>(
      rows,
      columns: columns?.call(Memo.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Memo]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Memo> updateRow(
    _i1.Session session,
    Memo row, {
    _i1.ColumnSelections<MemoTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Memo>(
      row,
      columns: columns?.call(Memo.t),
      transaction: transaction,
    );
  }

  /// Deletes all [Memo]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Memo>> delete(
    _i1.Session session,
    List<Memo> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Memo>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Memo].
  Future<Memo> deleteRow(
    _i1.Session session,
    Memo row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Memo>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Memo>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<MemoTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Memo>(
      where: where(Memo.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<MemoTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Memo>(
      where: where?.call(Memo.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
