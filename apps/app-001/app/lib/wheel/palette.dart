import 'package:material_ui/material_ui.dart';

/// Warm coral slice colours (design option B). Soft tones only: no gold,
/// no casino look.
class WheelPalette {
  WheelPalette._();

  static const _light = [
    Color(0xFFC2410C),
    Color(0xFFF59E6E),
    Color(0xFFFFD8BF),
    Color(0xFFB5501E),
    Color(0xFFFBBF93),
    Color(0xFF8B3A1B),
  ];

  static const _dark = [
    Color(0xFFFB923C),
    Color(0xFF9A4A24),
    Color(0xFFFFC8A2),
    Color(0xFFA84A1C),
    Color(0xFFFDBA8C),
    Color(0xFF6B3319),
  ];

  /// Colour of slice [index] out of [count]; never the same as a neighbour.
  static Color sliceColor(int index, int count, Brightness brightness) {
    final list = brightness == Brightness.dark ? _dark : _light;
    var i = index % list.length;
    if (count > 1 && index == count - 1 && i == 0) i = list.length ~/ 2;
    return list[i];
  }

  /// Text colour that stays readable on [background].
  static Color textOn(Color background) =>
      ThemeData.estimateBrightnessForColor(background) == Brightness.dark
      ? const Color(0xFFFFF8F4)
      : const Color(0xFF3A2218);

  static Color ring(Brightness b) =>
      b == Brightness.dark ? _dark.first : _light.first;
}
