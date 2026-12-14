import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';

class SkeletonList extends StatelessWidget {
  const SkeletonList({super.key});

  @override
  Widget build(BuildContext context) {
    final space = Theme.of(context).extension<AppSpacing>()!;
    final color = Theme.of(context).colorScheme.surfaceContainerHighest;
    Widget box(double width, double height) => Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
    );

    return ListView.separated(
      padding: EdgeInsets.all(space.md),
      itemCount: 5,
      separatorBuilder: (_, _) => SizedBox(height: space.md),
      itemBuilder: (_, _) => Row(
        children: [
          box(48, 48),
          SizedBox(width: space.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                box(double.infinity, 14),
                SizedBox(height: space.sm),
                box(120, 12),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
