import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test_client/test_client.dart' as pod;
import '../provider/memo_state.dart';
import '../../di/memo_providers.dart';

/// 메모 목록 화면
class MemoListScreen extends ConsumerStatefulWidget {
  const MemoListScreen({super.key});

  @override
  ConsumerState<MemoListScreen> createState() => _MemoListScreenState();
}

class _MemoListScreenState extends ConsumerState<MemoListScreen> {
  @override
  void initState() {
    super.initState();
    // 화면 진입 시 메모 목록 로드
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(memoNotifierProvider.notifier).loadMemos();
    });
  }

  @override
  Widget build(BuildContext context) {
    final memoState = ref.watch(memoNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('메모'),
      ),
      body: _buildBody(memoState),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCreateMemoDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildBody(MemoState state) {
    return switch (state) {
      MemoInitial() => const Center(child: CircularProgressIndicator()),
      MemoLoading() when state.memos.isEmpty => const Center(
          child: CircularProgressIndicator(),
        ),
      MemoLoading() => _buildMemoList(state.memos),
      MemoLoaded() when state.memos.isEmpty => _buildEmptyState(),
      MemoLoaded() => _buildMemoList(state.memos),
      MemoLoadError(:final error) => _buildErrorState(error),
      MemoCreating() => _buildMemoList(state.memos),
      MemoCreated() => _buildMemoList(state.memos),
      MemoCreateError(:final error) => _buildErrorState(error),
      MemoUpdating() => _buildMemoList(state.memos),
      MemoUpdated() => _buildMemoList(state.memos),
      MemoUpdateError(:final error) => _buildErrorState(error),
      MemoDeleting() => _buildMemoList(state.memos),
      MemoDeleted() => _buildMemoList(state.memos),
      MemoDeleteError(:final error) => _buildErrorState(error),
    };
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.note_outlined,
            size: 64,
            color: Colors.grey.shade300,
          ),
          const SizedBox(height: 16),
          Text(
            '메모가 없습니다',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String error) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            Text(
              '에러 발생',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade800,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              error,
              style: const TextStyle(color: Colors.red),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                ref.read(memoNotifierProvider.notifier).loadMemos();
              },
              child: const Text('다시 시도'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMemoList(List<pod.Memo> memos) {
    return RefreshIndicator(
      onRefresh: () async {
        await ref.read(memoNotifierProvider.notifier).loadMemos();
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: memos.length,
        itemBuilder: (context, index) {
          final memo = memos[index];
          return _MemoCard(
            memo: memo,
            onTap: () => _showEditMemoDialog(context, memo),
            onDelete: () => _showDeleteConfirmDialog(context, memo),
          );
        },
      ),
    );
  }

  void _showCreateMemoDialog(BuildContext context) {
    final titleController = TextEditingController();
    final contentController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('메모 작성'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: '제목',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: contentController,
              decoration: const InputDecoration(
                labelText: '내용',
                border: OutlineInputBorder(),
              ),
              maxLines: 5,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('취소'),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.trim().isNotEmpty) {
                ref.read(memoNotifierProvider.notifier).createMemo(
                      title: titleController.text.trim(),
                      content: contentController.text.trim(),
                    );
                Navigator.of(context).pop();
              }
            },
            child: const Text('저장'),
          ),
        ],
      ),
    );
  }

  void _showEditMemoDialog(BuildContext context, pod.Memo memo) {
    final titleController = TextEditingController(text: memo.title);
    final contentController = TextEditingController(text: memo.content);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('메모 수정'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: '제목',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: contentController,
              decoration: const InputDecoration(
                labelText: '내용',
                border: OutlineInputBorder(),
              ),
              maxLines: 5,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('취소'),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.trim().isNotEmpty) {
                final updatedMemo = memo.copyWith(
                  title: titleController.text.trim(),
                  content: contentController.text.trim(),
                );
                ref.read(memoNotifierProvider.notifier).updateMemo(updatedMemo);
                Navigator.of(context).pop();
              }
            },
            child: const Text('저장'),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmDialog(BuildContext context, pod.Memo memo) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('메모 삭제'),
        content: Text('"${memo.title}" 메모를 삭제하시겠습니까?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('취소'),
          ),
          ElevatedButton(
            onPressed: () {
              final memoId = memo.id;
              if (memoId != null) {
                ref.read(memoNotifierProvider.notifier).deleteMemo(memoId);
                Navigator.of(context).pop();
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('삭제'),
          ),
        ],
      ),
    );
  }
}

/// 메모 카드 위젯
class _MemoCard extends StatelessWidget {
  final pod.Memo memo;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const _MemoCard({
    required this.memo,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(
          memo.title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (memo.content.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                memo.content,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            const SizedBox(height: 8),
            if (memo.createdAt != null)
              Text(
                _formatDateTime(memo.createdAt!),
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
          ],
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline),
          onPressed: onDelete,
          color: Colors.red,
        ),
        onTap: onTap,
      ),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays == 0) {
      if (difference.inHours == 0) {
        if (difference.inMinutes == 0) {
          return '방금 전';
        }
        return '${difference.inMinutes}분 전';
      }
      return '${difference.inHours}시간 전';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}일 전';
    } else {
      return '${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')}';
    }
  }
}
