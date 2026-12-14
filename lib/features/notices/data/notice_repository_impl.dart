import 'package:dio/dio.dart';

import '../domain/notice.dart';
import '../domain/notice_repository.dart';
import 'mock_api_adapter.dart';
import 'read_store.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl()
    : _dio = Dio(BaseOptions(baseUrl: 'https://mock.local')) {
    _dio.httpClientAdapter = MockApiAdapter(ReadStore());
  }

  final Dio _dio;

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/notices',
      queryParameters: unreadOnly ? {'filter': 'unread'} : null,
    );
    return (response.data!['notices'] as List)
        .map((json) => Notice.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> markRead(String id) => _dio.post<void>('/notices/$id/read');

  @override
  Future<void> markAllRead() => _dio.post<void>('/notices/read-all');
}
