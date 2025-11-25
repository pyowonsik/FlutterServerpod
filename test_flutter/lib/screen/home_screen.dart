import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// 홈 화면 - 시연용 메뉴
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Serverpod 시연'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _DemoButton(
            title: 'Memo',
            description: '메모 CRUD 기능',
            onTap: () => context.go('/memo'),
          ),
          const SizedBox(height: 12),
          _DemoButton(
            title: 'S3',
            description: 'S3 파일 업로드 기능',
            onTap: () => context.go('/s3'),
          ),
          const SizedBox(height: 12),
          _DemoButton(
            title: 'MixIn',
            description: 'MixIn 패턴 예제',
            onTap: () => context.go('/mixin'),
          ),
        ],
      ),
    );
  }
}

/// 데모 버튼 위젯
class _DemoButton extends StatelessWidget {
  final String title;
  final String description;
  final VoidCallback onTap;

  const _DemoButton({
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                size: 20,
                color: Color(0xFF9CA3AF),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


