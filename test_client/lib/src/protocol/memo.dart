/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _i1;

/// 메모 모델
abstract class Memo implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// 제목
  String title;

  /// 내용
  String content;

  /// 생성일시
  DateTime? createdAt;

  /// 수정일시
  DateTime? updatedAt;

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
