import 'package:dartz/dartz.dart';
import 'package:test_client/test_client.dart' as pod;
import '../../../../core/domain/usecase/usecase.dart';
import '../domain.dart';

/// 메모 생성 파라미터
class CreateMemoParams {
  final pod.Memo memo;

  const CreateMemoParams({
    required this.memo,
  });
}

/// 메모 생성 UseCase
class CreateMemoUseCase
    implements UseCase<pod.Memo, CreateMemoParams, MemoRepository> {
  final MemoRepository repository;

  const CreateMemoUseCase(this.repository);

  @override
  MemoRepository get repo => repository;

  @override
  Future<Either<Failure, pod.Memo>> call(CreateMemoParams param) async {
    try {
      final result = await repository.createMemo(param.memo);
      return Right(result);
    } on Exception catch (e) {
      return Left(
        CreateMemoFailure(
          '메모 생성에 실패했습니다.',
          exception: e,
        ),
      );
    }
  }
}


