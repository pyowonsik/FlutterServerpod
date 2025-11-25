import 'package:dartz/dartz.dart';
import 'package:test_client/test_client.dart' as pod;
import '../../../../core/domain/usecase/usecase.dart';
import '../domain.dart';

/// 메모 목록 조회 UseCase
/// Domain Layer: 단일 책임 비즈니스 로직
class GetMemosUseCase implements UseCase<List<pod.Memo>, void, MemoRepository> {
  final MemoRepository repository;

  const GetMemosUseCase(this.repository);

  @override
  MemoRepository get repo => repository;

  @override
  Future<Either<Failure, List<pod.Memo>>> call(void param) async {
    try {
      final result = await repository.getMemos();
      return Right(result);
    } on Exception catch (e, stackTrace) {
      return Left(
        GetMemosFailure(
          '메모 목록을 불러올 수 없습니다: ${e.toString()}',
          exception: e,
          stackTrace: stackTrace,
        ),
      );
    } catch (e, stackTrace) {
      return Left(
        GetMemosFailure(
          '메모 목록을 불러올 수 없습니다: ${e.toString()}',
          exception: Exception(e.toString()),
          stackTrace: stackTrace,
        ),
      );
    }
  }
}
