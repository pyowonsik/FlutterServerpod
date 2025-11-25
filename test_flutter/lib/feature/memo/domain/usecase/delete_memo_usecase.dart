import 'package:dartz/dartz.dart';
import '../../../../core/domain/usecase/usecase.dart';
import '../domain.dart';

/// 메모 삭제 파라미터
class DeleteMemoParams {
  final int id;

  const DeleteMemoParams({
    required this.id,
  });
}

/// 메모 삭제 UseCase
class DeleteMemoUseCase
    implements UseCase<bool, DeleteMemoParams, MemoRepository> {
  final MemoRepository repository;

  const DeleteMemoUseCase(this.repository);

  @override
  MemoRepository get repo => repository;

  @override
  Future<Either<Failure, bool>> call(DeleteMemoParams param) async {
    try {
      final result = await repository.deleteMemo(param.id);
      return Right(result);
    } on Exception catch (e) {
      return Left(
        DeleteMemoFailure(
          '메모 삭제에 실패했습니다.',
          exception: e,
        ),
      );
    }
  }
}


