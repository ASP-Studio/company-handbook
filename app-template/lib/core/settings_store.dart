import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../app_config.dart';

/// Saved app-wide settings: theme, ad-free status and launch count.
class SettingsStore extends ChangeNotifier {
  SettingsStore(this._prefs);

  final SharedPreferences _prefs;

  static const _themeKey = 'themeMode';
  static const _adFreeKey = 'adFree';
  static const _launchKey = 'launchCount';

  static Future<SettingsStore> load() async =>
      SettingsStore(await SharedPreferences.getInstance());

  ThemeMode get themeMode {
    final saved = _prefs.getString(_themeKey);
    return ThemeMode.values.firstWhere(
      (m) => m.name == saved,
      orElse: () => ThemeMode.system,
    );
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    await _prefs.setString(_themeKey, mode.name);
    notifyListeners();
  }

  /// True once the user has bought (or restored) the ad-free option.
  bool get adFree => _prefs.getBool(_adFreeKey) ?? false;

  Future<void> setAdFree(bool value) async {
    if (value == adFree) return;
    await _prefs.setBool(_adFreeKey, value);
    notifyListeners();
  }

  int get launchCount => _prefs.getInt(_launchKey) ?? 0;

  /// Call once per app start, before the first screen.
  Future<void> recordLaunch() => _prefs.setInt(_launchKey, launchCount + 1);

  /// Ads appear only if the app has ads, the user has not removed them,
  /// and this is not the very first launch (quality checklist rule).
  bool get showAds => AppConfig.hasAds && !adFree && launchCount > 1;
}
