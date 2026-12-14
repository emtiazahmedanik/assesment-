import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/notice.dart';
import '../domain/notice_repository.dart';

part 'notices_providers.g.dart';

@Riverpod(keepAlive: true)
class Notices extends _$Notices {
  @override
  Future<List<Notice>> build() =>
      ref.watch(noticeRepositoryProvider).fetchNotices();
}

@riverpod
class UnreadOnly extends _$UnreadOnly {
  @override
  bool build() => false;

  void set(bool value) => state = value;
}
