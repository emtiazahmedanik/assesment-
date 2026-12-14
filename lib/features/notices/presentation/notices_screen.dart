import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_theme.dart';
import '../domain/notice.dart';
import 'notices_providers.dart';
import 'widgets/notice_card.dart';
import 'widgets/skeleton_list.dart';
import 'widgets/state_view.dart';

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
            Text('notices'.tr()),
            if (unreadCount > 0) ...[
              SizedBox(width: Theme.of(context).extension<AppSpacing>()!.sm),
              Badge(label: Text('$unreadCount')),
            ],
          ],
        ),
      ),
      body: switch (notices) {
        AsyncValue(:final value?) => _Content(value),
        AsyncValue(hasError: true, isLoading: false) => StateView(
          icon: Icons.warning_amber_rounded,
          title: 'error.title'.tr(),
          message: 'error.message'.tr(),
          isError: true,
          onRetry: () => ref.invalidate(noticesProvider),
        ),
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
    final visible = unreadOnly ? all.where((n) => !n.isRead).toList() : all;

    Future<void> refresh() async {
      final messenger = ScaffoldMessenger.of(context);
      final message = 'error.refresh'.tr();
      try {
        ref.invalidate(noticesProvider);
        await ref.read(noticesProvider.future);
      } catch (_) {
        messenger.showSnackBar(SnackBar(content: Text(message)));
      }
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
                  onSelected: (_) =>
                      ref.read(unreadOnlyProvider.notifier).set(value),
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
                    ),
                  ),
          ),
        ),
      ],
    );
  }
}
