import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';

/// Empty, caught-up and error views. Scrollable so pull to refresh works.
class StateView extends StatelessWidget {
  const StateView({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.isError = false,
    this.onRetry,
  });

  final IconData icon;
  final String title;
  final String message;
  final bool isError;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final space = theme.extension<AppSpacing>()!;
    final accent = isError
        ? theme.colorScheme.error
        : theme.colorScheme.primary;

    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Container(
          constraints: BoxConstraints(
            minHeight: constraints.maxHeight,
            minWidth: constraints.maxWidth,
          ),
          padding: EdgeInsets.all(space.lg),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: accent.withValues(alpha: 0.12),
                child: Icon(icon, size: 36, color: accent),
              ),
              SizedBox(height: space.md),
              Text(title, style: theme.textTheme.titleMedium),
              SizedBox(height: space.sm),
              Text(message, textAlign: TextAlign.center),
              if (onRetry != null) ...[
                SizedBox(height: space.md),
                FilledButton(onPressed: onRetry, child: Text('retry'.tr())),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
