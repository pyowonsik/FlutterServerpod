import 'generated/protocol.dart';
import 'package:serverpod/serverpod.dart';

/// 메모 엔드포인트
class MemoEndpoint extends Endpoint {
  /// 메모 목록 조회
  Future<List<Memo>> getMemos(Session session) async {
    return await Memo.db.find(session);
  }

  /// 메모 생성
  Future<Memo> createMemo(Session session, Memo memo) async {
    final now = DateTime.now();
    final newMemo = memo.copyWith(
      createdAt: now,
      updatedAt: now,
    );
    return await Memo.db.insertRow(session, newMemo);
  }

  /// 메모 수정
  Future<Memo> updateMemo(Session session, Memo memo) async {
    final updatedMemo = memo.copyWith(
      updatedAt: DateTime.now(),
    );
    return await Memo.db.updateRow(session, updatedMemo);
  }

  /// 메모 삭제
  Future<bool> deleteMemo(Session session, int id) async {
    final deleted = await Memo.db.deleteWhere(
      session,
      where: (t) => t.id.equals(id),
    );
    return deleted.isNotEmpty;
  }

  /// 메모 상세 조회
  Future<Memo?> getMemo(Session session, int id) async {
    return await Memo.db.findById(session, id);
  }
}

