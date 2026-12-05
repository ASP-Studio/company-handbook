import 'package:material_ui/material_ui.dart';

import '../app_config.dart';

/// House style: Material Design 3, one accent colour, neutral backgrounds.
///
/// Even Grid sets its exact Calm Teal colours (design option A) on top of
/// the colours Material makes from the accent, so the screens match the
/// approved pictures.
ThemeData buildTheme(Brightness brightness) {
  final dark = brightness == Brightness.dark;
  final generated = ColorScheme.fromSeed(
    seedColor: AppConfig.accentColor,
    brightness: brightness,
  );
  final scheme = generated.copyWith(
    primary: dark ? const Color(0xFF5CC8C0) : AppConfig.accentColor,
    onPrimary: dark ? const Color(0xFF06201E) : const Color(0xFFFFFFFF),
    surface: dark ? const Color(0xFF111A19) : const Color(0xFFF5F6F3),
    onSurface: dark ? const Color(0xFFE3EDEB) : const Color(0xFF1B2B2A),
    onSurfaceVariant: dark ? const Color(0xFFA9BAB7) : const Color(0xFF5B6B69),
    outlineVariant: dark ? const Color(0xFF3A4A47) : const Color(0xFFD5DAD6),
    secondaryContainer: dark
        ? const Color(0xFF1F3B38)
        : const Color(0xFFE3F1EF),
    onSecondaryContainer: dark
        ? const Color(0xFFD7F1EE)
        : const Color(0xFF10302E),
  );
  return ThemeData(
    colorScheme: scheme,
    useMaterial3: true,
    scaffoldBackgroundColor: scheme.surface,
    // Large, easy touch targets everywhere.
    materialTapTargetSize: MaterialTapTargetSize.padded,
    visualDensity: VisualDensity.standard,
    extensions: [TileColors(dark: dark)],
  );
}

/// Colours of the grid tiles. Every state also has its own shape (circle,
/// diamond), so colour is never the only clue.
class TileColors extends ThemeExtension<TileColors> {
  const TileColors({required this.dark});

  final bool dark;

  Color get board => dark ? const Color(0xFF2A3836) : const Color(0xFFC9D0CB);
  Color get emptyFill => dark ? const Color(0xFF1B2725) : const Color(0xFFFFFFFF);
  Color get emptyBorder => dark ? const Color(0xFF3A4A47) : const Color(0xFFC9D0CB);
  Color get circleFill => dark ? const Color(0xFF2E9C94) : const Color(0xFF1F7A74);
  Color get circleMark => dark ? const Color(0xFF0B1F1E) : const Color(0xFFFFFFFF);
  Color get diamondFill => dark ? const Color(0xFFD9BC7A) : const Color(0xFFF0D9A6);
  Color get diamondMark => dark ? const Color(0xFF2B2208) : const Color(0xFF5A4510);
  Color get givenFrame => dark ? const Color(0xFFE3EDEB) : const Color(0xFF10302E);
  Color get wrong => dark ? const Color(0xFFFF8A80) : const Color(0xFFC62828);
  Color get hintRing => dark ? const Color(0xFFFFD54F) : const Color(0xFFB26A00);

  @override
  TileColors copyWith({bool? dark}) => TileColors(dark: dark ?? this.dark);

  @override
  TileColors lerp(TileColors? other, double t) => t < 0.5 ? this : (other ?? this);
}
