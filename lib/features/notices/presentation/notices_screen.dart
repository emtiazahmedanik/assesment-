import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/debug/debug_switch.dart';
import '../../../core/theme/app_theme.dart';
import '../domain/notice.dart';
import 'notices_providers.dart';
import 'widgets/notice_card.dart';
import 'widgets/skeleton_list.dart';
import 'widgets/state_view.dart';

/// Runs a save and offers Retry if it fails. No raw errors are shown.
Future<void> _trySave(
  ScaffoldMessengerState messenger,
  Future<bool> Function() save,
  String message,
  String retry,
) async {
  if (await save()) return;
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        action: SnackBarAction(
          label: retry,
          onPressed: () => _trySave(messenger, save, message, retry),
        ),
      ),
    );
}

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    context.locale; // rebuild when the language changes
    final notices = ref.watch(noticesProvider);
    final unreadCount = notices.value?.where((n) => !n.isRead).length ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(child: Text('notices'.tr())),
            if (unreadCount > 0) ...[
              SizedBox(width: Theme.of(context).extension<AppSpacing>()!.sm),
              Badge(label: Text('$unreadCount')),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: unreadCount == 0
                ? null
                : () => _trySave(
                    ScaffoldMessenger.of(context),
                    ref.read(noticesProvider.notifier).markAllRead,
                    'error.mark_all'.tr(),
                    'retry'.tr(),
                  ),
            child: Text('mark_all_read'.tr()),
          ),
          if (kDebugMode)
            PopupMenuButton<VoidCallback>(
              icon: const Icon(Icons.bug_report_outlined),
              onSelected: (action) => action(),
              itemBuilder: (_) => [
                PopupMenuItem(
                  value: () => debugSwitch.failNextLoad = true,
                  child: Text('debug.load'.tr()),
                ),
                PopupMenuItem(
                  value: () => debugSwitch.failNextSave = true,
                  child: Text('debug.save'.tr()),
                ),
              ],
            ),
        ],
      ),
      body: switch (notices) {
        AsyncValue(hasError: true, isLoading: true) => const SkeletonList(),
        AsyncValue(hasError: true) => StateView(
          icon: Icons.warning_amber_rounded,
          title: 'error.title'.tr(),
          message: 'error.message'.tr(),
          isError: true,
          onRetry: () => ref.invalidate(noticesProvider),
        ),
        AsyncValue(:final value?) => _Content(value),
        _ => const SkeletonList(),
      },
    );
  }
}

class _Content extends ConsumerWidget {
  const _Content(this.all);

  final List<Notice> all;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final space = Theme.of(context).extension<AppSpacing>()!;
    final unreadOnly = ref.watch(unreadOnlyProvider);
    final expandedId = ref.watch(expandedIdProvider);
    // An open card stays in the Unread list until it is closed.
    final visible = unreadOnly
        ? all.where((n) => !n.isRead || n.id == expandedId).toList()
        : all;

    Future<void> refresh() async {
      ref.invalidate(noticesProvider);
      try {
        await ref.read(noticesProvider.future);
      } catch (_) {
        // The error view is shown by the screen.
      }
    }

    void open(Notice notice) {
      final opening = expandedId != notice.id;
      ref.read(expandedIdProvider.notifier).toggle(notice.id);
      if (!opening) return;
      final notifier = ref.read(noticesProvider.notifier);
      _trySave(
        ScaffoldMessenger.of(context),
        () => notifier.markRead(notice.id),
        'error.mark_read'.tr(),
        'retry'.tr(),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: space.md),
          child: Wrap(
            spacing: space.sm,
            children: [
              for (final value in [false, true])
                ChoiceChip(
                  label: Text((value ? 'filter.unread' : 'filter.all').tr()),
                  selected: unreadOnly == value,
                  onSelected: (_) {
                    ref.read(expandedIdProvider.notifier).close();
                    ref.read(unreadOnlyProvider.notifier).set(value);
                  },
                ),
            ],
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: refresh,
            child: visible.isEmpty
                ? StateView(
                    icon: unreadOnly ? Icons.done_all : Icons.campaign_outlined,
                    title: (unreadOnly ? 'caught_up.title' : 'empty.title')
                        .tr(),
                    message:
                        (unreadOnly ? 'caught_up.message' : 'empty.message')
                            .tr(),
                  )
                : ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.all(space.md),
                    itemCount: visible.length,
                    separatorBuilder: (_, _) => SizedBox(height: space.sm),
                    itemBuilder: (_, i) => NoticeCard(
                      key: ValueKey(visible[i].id),
                      notice: visible[i],
                      expanded: visible[i].id == expandedId,
                      onTap: () => open(visible[i]),
                    ),
                  ),
          ),
        ),
      ],
    );
  }
}
