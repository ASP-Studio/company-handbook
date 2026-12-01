import 'package:material_ui/material_ui.dart';

import '../app_config.dart';

/// House style: Material Design 3, one accent colour, neutral backgrounds.
ThemeData buildTheme(Brightness brightness) {
  final scheme = ColorScheme.fromSeed(
    seedColor: AppConfig.accentColor,
    brightness: brightness,
  );
  return ThemeData(
    colorScheme: scheme,
    useMaterial3: true,
    // Large, easy touch targets everywhere.
    materialTapTargetSize: MaterialTapTargetSize.padded,
    visualDensity: VisualDensity.standard,
  );
}
