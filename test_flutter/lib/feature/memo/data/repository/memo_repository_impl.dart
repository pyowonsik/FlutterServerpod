import 'package:test_client/test_client.dart' as pod;
import '../../domain/repository/memo_repository.dart';
import '../datasource/memo_remote_datasource.dart';

/// 메모 Repository 구현
/// Data Layer: 원격 데이터 소스를 사용하여 Repository 인터페이스 구현
class MemoRepositoryImpl implements MemoRepository {
  final MemoRemoteDataSource remoteDataSource;

  MemoRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<pod.Memo>> getMemos() async {
    return await remoteDataSource.getMemos();
  }

  @override
  Future<pod.Memo> createMemo(pod.Memo memo) async {
    return await remoteDataSource.createMemo(memo);
  }

  @override
  Future<pod.Memo> updateMemo(pod.Memo memo) async {
    return await remoteDataSource.updateMemo(memo);
  }

  @override
  Future<bool> deleteMemo(int id) async {
    return await remoteDataSource.deleteMemo(id);
  }

  @override
  Future<pod.Memo?> getMemo(int id) async {
    return await remoteDataSource.getMemo(id);
  }
}
