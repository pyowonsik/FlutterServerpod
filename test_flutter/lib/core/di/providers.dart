import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:test_client/test_client.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Serverpod Client Provider
/// 전역에서 사용하는 Serverpod Client를 제공합니다.
final clientProvider = Provider<Client>((ref) {
  final baseUrl = dotenv.env['BASE_URL'];
  if (baseUrl == null || baseUrl.isEmpty) {
    throw Exception('BASE_URL is not set in .env file');
  }

  // URL이 슬래시로 끝나지 않으면 추가
  final serverUrl = baseUrl.endsWith('/') ? baseUrl : '$baseUrl/';

  return Client(serverUrl)..connectivityMonitor = FlutterConnectivityMonitor();
});
