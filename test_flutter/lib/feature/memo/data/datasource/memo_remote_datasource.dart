import 'package:test_client/test_client.dart';
import 'package:test_client/test_client.dart' as pod;

/// 메모 원격 데이터 소스
/// Data Layer: Serverpod Client를 사용한 API 호출
class MemoRemoteDataSource {
  final Client client;

  MemoRemoteDataSource(this.client);

  /// 메모 목록 조회
  Future<List<pod.Memo>> getMemos() async {
    return await client.memo.getMemos();
  }

  /// 메모 생성
  Future<pod.Memo> createMemo(pod.Memo memo) async {
    final now = DateTime.now();
    final newMemo = memo.copyWith(
      createdAt: now,
      updatedAt: now,
    );
    return await client.memo.createMemo(newMemo);
  }

  /// 메모 수정
  Future<pod.Memo> updateMemo(pod.Memo memo) async {
    final updatedMemo = memo.copyWith(
      updatedAt: DateTime.now(),
    );
    return await client.memo.updateMemo(updatedMemo);
  }

  /// 메모 삭제
  Future<bool> deleteMemo(int id) async {
    return await client.memo.deleteMemo(id);
  }

  /// 메모 상세 조회
  Future<pod.Memo?> getMemo(int id) async {
    return await client.memo.getMemo(id);
  }
}
