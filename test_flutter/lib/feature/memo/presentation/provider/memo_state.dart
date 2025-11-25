import 'package:test_client/test_client.dart' as pod;

/// 메모 상태
sealed class MemoState {
  /// MemoState 생성자
  ///
  /// [memos]는 메모 목록입니다.
  const MemoState({required this.memos});

  /// 메모 목록
  final List<pod.Memo> memos;
}

/// 초기 상태
class MemoInitial extends MemoState {
  /// MemoInitial 생성자
  const MemoInitial() : super(memos: const []);
}

/// 로딩 중 상태
class MemoLoading extends MemoState {
  /// MemoLoading 생성자
  ///
  /// [memos]는 기존 메모 목록입니다.
  const MemoLoading({required super.memos});
}

/// 로드 성공 상태
class MemoLoaded extends MemoState {
  /// MemoLoaded 생성자
  ///
  /// [memos]는 로드된 메모 목록입니다.
  const MemoLoaded({required super.memos});
}

/// 로드 실패 상태
class MemoLoadError extends MemoState {
  /// MemoLoadError 생성자
  ///
  /// [memos]는 기존 메모 목록입니다.
  /// [error]는 로드 실패 메시지입니다.
  const MemoLoadError({
    required super.memos,
    required this.error,
  });

  /// 로드 실패 메시지
  final String error;
}

/// 생성 중 상태
class MemoCreating extends MemoState {
  /// MemoCreating 생성자
  ///
  /// [memos]는 기존 메모 목록입니다.
  const MemoCreating({required super.memos});
}

/// 생성 성공 상태
class MemoCreated extends MemoState {
  /// MemoCreated 생성자
  ///
  /// [memos]는 생성 후 메모 목록입니다.
  const MemoCreated({required super.memos});
}

/// 생성 실패 상태
class MemoCreateError extends MemoState {
  /// MemoCreateError 생성자
  ///
  /// [memos]는 기존 메모 목록입니다.
  /// [error]는 생성 실패 메시지입니다.
  const MemoCreateError({
    required super.memos,
    required this.error,
  });

  /// 생성 실패 메시지
  final String error;
}

/// 수정 중 상태
class MemoUpdating extends MemoState {
  /// MemoUpdating 생성자
  ///
  /// [memos]는 기존 메모 목록입니다.
  const MemoUpdating({required super.memos});
}

/// 수정 성공 상태
class MemoUpdated extends MemoState {
  /// MemoUpdated 생성자
  ///
  /// [memos]는 수정 후 메모 목록입니다.
  const MemoUpdated({required super.memos});
}

/// 수정 실패 상태
class MemoUpdateError extends MemoState {
  /// MemoUpdateError 생성자
  ///
  /// [memos]는 기존 메모 목록입니다.
  /// [error]는 수정 실패 메시지입니다.
  const MemoUpdateError({
    required super.memos,
    required this.error,
  });

  /// 수정 실패 메시지
  final String error;
}

/// 삭제 중 상태
class MemoDeleting extends MemoState {
  /// MemoDeleting 생성자
  ///
  /// [memos]는 기존 메모 목록입니다.
  const MemoDeleting({required super.memos});
}

/// 삭제 성공 상태
class MemoDeleted extends MemoState {
  /// MemoDeleted 생성자
  ///
  /// [memos]는 삭제 후 메모 목록입니다.
  const MemoDeleted({required super.memos});
}

/// 삭제 실패 상태
class MemoDeleteError extends MemoState {
  /// MemoDeleteError 생성자
  ///
  /// [memos]는 기존 메모 목록입니다.
  /// [error]는 삭제 실패 메시지입니다.
  const MemoDeleteError({
    required super.memos,
    required this.error,
  });

  /// 삭제 실패 메시지
  final String error;
}

