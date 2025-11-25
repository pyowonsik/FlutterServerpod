import 'package:dartz/dartz.dart';
import 'package:test_client/test_client.dart' as pod;
import '../../../../core/domain/usecase/usecase.dart';
import '../domain.dart';

/// 메모 수정 파라미터
class UpdateMemoParams {
  final pod.Memo memo;

  const UpdateMemoParams({
    required this.memo,
  });
}

/// 메모 수정 UseCase
class UpdateMemoUseCase
    implements UseCase<pod.Memo, UpdateMemoParams, MemoRepository> {
  final MemoRepository repository;

  const UpdateMemoUseCase(this.repository);

  @override
  MemoRepository get repo => repository;

  @override
  Future<Either<Failure, pod.Memo>> call(UpdateMemoParams param) async {
    try {
      final result = await repository.updateMemo(param.memo);
      return Right(result);
    } on Exception catch (e) {
      return Left(
        UpdateMemoFailure(
          '메모 수정에 실패했습니다.',
          exception: e,
        ),
      );
    }
  }
}


