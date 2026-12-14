import 'package:material_ui/material_ui.dart';

class AppSpacing extends ThemeExtension<AppSpacing> {
  const AppSpacing({this.sm = 8, this.md = 16, this.lg = 24});
  final double sm, md, lg;

  @override
  AppSpacing copyWith({double? sm, double? md, double? lg}) =>
      AppSpacing(sm: sm ?? this.sm, md: md ?? this.md, lg: lg ?? this.lg);

  @override
  AppSpacing lerp(AppSpacing? other, double t) => other ?? this;
}

ThemeData buildTheme(Brightness brightness) {
  const primary = Color(0xFF0891B2);
  const ink = Color(0xFF0F2530);
  final isLight = brightness == Brightness.light;

  final scheme =
      ColorScheme.fromSeed(seedColor: primary, brightness: brightness).copyWith(
        primary: primary,
        primaryContainer: isLight ? const Color(0xFFE6F6FA) : null,
        onPrimaryContainer: isLight ? ink : null,
        error: const Color(0xFFE5484D),
        surface: isLight ? Colors.white : ink,
        onSurface: isLight ? ink : const Color(0xFFE6F6FA),
      );

  return ThemeData(colorScheme: scheme, extensions: const [AppSpacing()]);
}
