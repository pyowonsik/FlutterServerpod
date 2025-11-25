import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test_client/test_client.dart' as pod;
import '../../domain/domain.dart';
import 'memo_state.dart';

/// 메모 Notifier
class MemoNotifier extends StateNotifier<MemoState> {
  final GetMemosUseCase getMemosUseCase;
  final CreateMemoUseCase createMemoUseCase;
  final UpdateMemoUseCase updateMemoUseCase;
  final DeleteMemoUseCase deleteMemoUseCase;

  MemoNotifier(
    this.getMemosUseCase,
    this.createMemoUseCase,
    this.updateMemoUseCase,
    this.deleteMemoUseCase,
  ) : super(const MemoInitial());

  /// 메모 목록 로드
  Future<void> loadMemos() async {
    final currentMemos = state.memos;
    state = MemoLoading(memos: currentMemos);

    final result = await getMemosUseCase(null);

    result.fold(
      (failure) {
        state = MemoLoadError(
          memos: currentMemos,
          error: failure.message,
        );
      },
      (memos) {
        state = MemoLoaded(memos: memos);
      },
    );
  }

  /// 메모 생성
  Future<void> createMemo({
    required String title,
    required String content,
  }) async {
    final currentMemos = state.memos;
    state = MemoCreating(memos: currentMemos);

    final newMemo = pod.Memo(
      title: title,
      content: content,
    );

    final result = await createMemoUseCase(CreateMemoParams(memo: newMemo));

    result.fold(
      (failure) {
        state = MemoCreateError(
          memos: currentMemos,
          error: failure.message,
        );
      },
      (memo) {
        state = MemoCreated(memos: [memo, ...currentMemos]);
      },
    );
  }

  /// 메모 수정
  Future<void> updateMemo(pod.Memo memo) async {
    final currentMemos = state.memos;
    state = MemoUpdating(memos: currentMemos);

    final result = await updateMemoUseCase(UpdateMemoParams(memo: memo));

    result.fold(
      (failure) {
        state = MemoUpdateError(
          memos: currentMemos,
          error: failure.message,
        );
      },
      (updatedMemo) {
        final updatedMemos = currentMemos.map((m) {
          return m.id == updatedMemo.id ? updatedMemo : m;
        }).toList();

        state = MemoUpdated(memos: updatedMemos);
      },
    );
  }

  /// 메모 삭제
  Future<void> deleteMemo(int id) async {
    final currentMemos = state.memos;
    state = MemoDeleting(memos: currentMemos);

    final result = await deleteMemoUseCase(DeleteMemoParams(id: id));

    result.fold(
      (failure) {
        state = MemoDeleteError(
          memos: currentMemos,
          error: failure.message,
        );
      },
      (success) {
        if (success) {
          state = MemoDeleted(
            memos: currentMemos.where((m) => m.id != id).toList(),
          );
        } else {
          state = MemoDeleteError(
            memos: currentMemos,
            error: '메모 삭제에 실패했습니다.',
          );
        }
      },
    );
  }
}
