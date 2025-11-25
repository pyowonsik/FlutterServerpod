import 'package:test_client/test_client.dart' as pod;

/// 메모 Repository 인터페이스
/// Domain Layer: 비즈니스 로직과 데이터 소스 분리
abstract class MemoRepository {
  /// 메모 목록 조회
  Future<List<pod.Memo>> getMemos();

  /// 메모 생성
  Future<pod.Memo> createMemo(pod.Memo memo);

  /// 메모 수정
  Future<pod.Memo> updateMemo(pod.Memo memo);

  /// 메모 삭제
  Future<bool> deleteMemo(int id);

  /// 메모 상세 조회
  Future<pod.Memo?> getMemo(int id);
}
