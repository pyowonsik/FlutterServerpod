import '../../../../core/domain/failure/failure.dart';

/// 메모 실패 추상 클래스
abstract class MemoFailure extends Failure {
  /// MemoFailure 생성자
  const MemoFailure(super.message, {super.exception, super.stackTrace});

  @override
  String toString() => 'MemoFailure: $message';
}

/// 메모 목록 조회 실패
class GetMemosFailure extends MemoFailure {
  /// GetMemosFailure 생성자
  const GetMemosFailure(super.message, {super.exception, super.stackTrace});

  @override
  String toString() => 'GetMemosFailure: $message';
}

/// 메모 생성 실패
class CreateMemoFailure extends MemoFailure {
  /// CreateMemoFailure 생성자
  const CreateMemoFailure(super.message, {super.exception, super.stackTrace});

  @override
  String toString() => 'CreateMemoFailure: $message';
}

/// 메모 수정 실패
class UpdateMemoFailure extends MemoFailure {
  /// UpdateMemoFailure 생성자
  const UpdateMemoFailure(super.message, {super.exception, super.stackTrace});

  @override
  String toString() => 'UpdateMemoFailure: $message';
}

/// 메모 삭제 실패
class DeleteMemoFailure extends MemoFailure {
  /// DeleteMemoFailure 생성자
  const DeleteMemoFailure(super.message, {super.exception, super.stackTrace});

  @override
  String toString() => 'DeleteMemoFailure: $message';
}
