import 'package:material_ui/material_ui.dart';

import '../app_config.dart';

/// House style: Material Design 3, one accent colour, neutral backgrounds.
///
/// Fair Spin sets its exact warm coral colours (design option B) on top of
/// the colours Material makes from the accent, so the buttons and
/// backgrounds match the approved pictures.
ThemeData buildTheme(Brightness brightness) {
  final dark = brightness == Brightness.dark;
  final generated = ColorScheme.fromSeed(
    seedColor: AppConfig.accentColor,
    brightness: brightness,
  );
  final scheme = generated.copyWith(
    primary: dark ? const Color(0xFFFB923C) : AppConfig.accentColor,
    onPrimary: dark ? const Color(0xFF3A2218) : const Color(0xFFFFFFFF),
    surface: dark ? const Color(0xFF1C1210) : const Color(0xFFFFF8F4),
    surfaceContainerLow: dark
        ? const Color(0xFF2A1D19)
        : const Color(0xFFFFFFFF),
    secondaryContainer: dark
        ? const Color(0xFF3A2A24)
        : const Color(0xFFFFE8DD),
    onSecondaryContainer: dark
        ? const Color(0xFFFFF1EA)
        : const Color(0xFF3A2218),
  );
  return ThemeData(
    colorScheme: scheme,
    useMaterial3: true,
    scaffoldBackgroundColor: scheme.surface,
    // Large, easy touch targets everywhere.
    materialTapTargetSize: MaterialTapTargetSize.padded,
    visualDensity: VisualDensity.standard,
  );
}
