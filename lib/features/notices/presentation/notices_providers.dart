import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/notice.dart';
import '../domain/notice_repository.dart';

part 'notices_providers.g.dart';

@Riverpod(keepAlive: true)
class Notices extends _$Notices {
  /// Ids with a save in progress, to ignore double taps.
  final _saving = <String>{};

  @override
  Future<List<Notice>> build() =>
      ref.watch(noticeRepositoryProvider).fetchNotices();

  /// Returns false if the save failed and was rolled back.
  Future<bool> markRead(String id) =>
      _save({id}, () => ref.read(noticeRepositoryProvider).markRead(id));

  Future<bool> markAllRead() => _save({
    for (final n in state.value ?? <Notice>[]) n.id,
  }, () => ref.read(noticeRepositoryProvider).markAllRead());

  Future<bool> _save(Set<String> ids, Future<void> Function() request) async {
    final targets = {
      for (final n in state.value ?? <Notice>[])
        if (ids.contains(n.id) && !n.isRead && !_saving.contains(n.id)) n.id,
    };
    if (targets.isEmpty) return true;

    _saving.addAll(targets);
    _setRead(targets, true); // optimistic update
    try {
      await request();
      return true;
    } catch (_) {
      _setRead(targets, false); // roll back
      return false;
    } finally {
      _saving.removeAll(targets);
    }
  }

  void _setRead(Set<String> ids, bool isRead) {
    state = AsyncData([
      for (final n in state.value!)
        ids.contains(n.id) ? n.copyWith(isRead: isRead) : n,
    ]);
  }
}

enum NoticeFilter { all, unread, exams, classes, general }

@riverpod
class SelectedFilter extends _$SelectedFilter {
  @override
  NoticeFilter build() => NoticeFilter.all;

  void set(NoticeFilter value) => state = value;
}

/// The one card that is open, if any.
@riverpod
class ExpandedId extends _$ExpandedId {
  @override
  String? build() => null;

  void toggle(String id) => state = state == id ? null : id;

  void close() => state = null;
}
