import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/di/providers.dart';
import '../data/datasource/memo_remote_datasource.dart';
import '../data/repository/memo_repository_impl.dart';
import '../domain/repository/memo_repository.dart';
import '../domain/usecase/create_memo_usecase.dart';
import '../domain/usecase/delete_memo_usecase.dart';
import '../domain/usecase/get_memos_usecase.dart';
import '../domain/usecase/update_memo_usecase.dart';
import '../presentation/provider/memo_notifier.dart';
import '../presentation/provider/memo_state.dart';

/// Memo Remote DataSource Provider
final memoRemoteDataSourceProvider = Provider<MemoRemoteDataSource>((ref) {
  final client = ref.watch(clientProvider);
  return MemoRemoteDataSource(client);
});

/// Memo Repository Provider
final memoRepositoryProvider = Provider<MemoRepository>((ref) {
  final remoteDataSource = ref.watch(memoRemoteDataSourceProvider);
  return MemoRepositoryImpl(remoteDataSource);
});

/// Get Memos UseCase Provider
final getMemosUseCaseProvider = Provider<GetMemosUseCase>((ref) {
  final repository = ref.watch(memoRepositoryProvider);
  return GetMemosUseCase(repository);
});

/// Create Memo UseCase Provider
final createMemoUseCaseProvider = Provider<CreateMemoUseCase>((ref) {
  final repository = ref.watch(memoRepositoryProvider);
  return CreateMemoUseCase(repository);
});

/// Update Memo UseCase Provider
final updateMemoUseCaseProvider = Provider<UpdateMemoUseCase>((ref) {
  final repository = ref.watch(memoRepositoryProvider);
  return UpdateMemoUseCase(repository);
});

/// Delete Memo UseCase Provider
final deleteMemoUseCaseProvider = Provider<DeleteMemoUseCase>((ref) {
  final repository = ref.watch(memoRepositoryProvider);
  return DeleteMemoUseCase(repository);
});

/// Memo Notifier Provider
final memoNotifierProvider =
    StateNotifierProvider<MemoNotifier, MemoState>((ref) {
  final getMemosUseCase = ref.watch(getMemosUseCaseProvider);
  final createMemoUseCase = ref.watch(createMemoUseCaseProvider);
  final updateMemoUseCase = ref.watch(updateMemoUseCaseProvider);
  final deleteMemoUseCase = ref.watch(deleteMemoUseCaseProvider);

  return MemoNotifier(
    getMemosUseCase,
    createMemoUseCase,
    updateMemoUseCase,
    deleteMemoUseCase,
  );
});
