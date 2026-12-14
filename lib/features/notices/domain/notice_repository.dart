import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'notice.dart';

part 'notice_repository.g.dart';

abstract interface class NoticeRepository {
  Future<List<Notice>> fetchNotices({bool unreadOnly = false});
  Future<void> markRead(String id);
  Future<void> markAllRead();
}

/// Overridden in main.dart, so screens never import the data layer.
@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) => throw UnimplementedError();
