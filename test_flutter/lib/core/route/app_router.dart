import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../screen/home_screen.dart';
import '../../screen/placeholder_screen.dart';
import '../../feature/memo/presentation/screen/memo_list_screen.dart';

/// 라우터 설정
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      // 홈 화면
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      // 메모 화면
      GoRoute(
        path: '/memo',
        name: 'memo',
        builder: (context, state) => const MemoListScreen(),
      ),
      // S3 화면 (추후 구현)
      GoRoute(
        path: '/s3',
        name: 's3',
        builder: (context, state) => const PlaceholderScreen(title: 'S3'),
      ),
      // MixIn 화면 (추후 구현)
      GoRoute(
        path: '/mixin',
        name: 'mixin',
        builder: (context, state) => const PlaceholderScreen(title: 'MixIn'),
      ),
    ],
  );
});
