import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/notice.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.expanded,
    required this.onTap,
  });

  final Notice notice;
  final bool expanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final unread = !notice.isRead;

    return Opacity(
      opacity: unread || expanded ? 1 : 0.55,
      child: Card(
        margin: EdgeInsets.zero,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: unread
                ? theme.colorScheme.primary
                : theme.colorScheme.outlineVariant,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            ListTile(
              onTap: onTap,
              leading: Icon(_icon),
              title: Text(
                notice.title(context.locale.languageCode),
                style: TextStyle(
                  fontWeight: unread ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${_time(notice.publishedAt)} · '
                    '${'category.${notice.category}'.tr()}',
                  ),
                  if (notice.link != null)
                    Chip(
                      avatar: const Icon(Icons.attach_file),
                      label: Text('attachment'.tr()),
                      visualDensity: VisualDensity.compact,
                    ),
                ],
              ),
              trailing: unread
                  ? Text(
                      '● ${'new'.tr()}',
                      style: TextStyle(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  : null,
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 200),
              alignment: Alignment.topCenter,
              child: expanded
                  ? Padding(
                      padding: EdgeInsets.all(
                        theme.extension<AppSpacing>()!.md,
                      ),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(notice.body(context.locale.languageCode)),
                      ),
                    )
                  : const SizedBox(width: double.infinity),
            ),
          ],
        ),
      ),
    );
  }

  IconData get _icon => switch (notice.category) {
    'exams' => Icons.campaign_outlined,
    'classes' => Icons.videocam_outlined,
    _ => Icons.description_outlined,
  };

  String _time(DateTime date) {
    final now = DateTime.now();
    final days = DateTime.utc(
      now.year,
      now.month,
      now.day,
    ).difference(DateTime.utc(date.year, date.month, date.day)).inDays;

    if (days <= 0) {
      final ago = now.difference(date);
      if (ago.inMinutes < 1) return 'time.now'.tr();
      if (ago.inHours < 1) return 'time.minutes'.tr(args: ['${ago.inMinutes}']);
      return 'time.hours'.tr(args: ['${ago.inHours}']);
    }
    if (days == 1) return 'time.yesterday'.tr();
    if (days < 7) return 'weekday.${date.weekday}'.tr();
    return '${date.day}/${date.month}';
  }
}
