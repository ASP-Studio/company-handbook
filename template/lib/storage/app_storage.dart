import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Thin wrapper over shared_preferences. Add an app's own keys here.
class AppStorage {
  AppStorage(this._prefs);

  final SharedPreferences _prefs;

  static const _themeKey = 'theme_mode';
  static const _adFreeKey = 'ad_free';
  static const _sessionsKey = 'sessions_started';

  static Future<AppStorage> open() async =>
      AppStorage(await SharedPreferences.getInstance());

  ThemeMode get themeMode {
    final name = _prefs.getString(_themeKey);
    return ThemeMode.values.firstWhere(
      (m) => m.name == name,
      orElse: () => ThemeMode.system,
    );
  }

  Future<void> setThemeMode(ThemeMode mode) =>
      _prefs.setString(_themeKey, mode.name);

  bool get adFree => _prefs.getBool(_adFreeKey) ?? false;
  Future<void> setAdFree(bool value) => _prefs.setBool(_adFreeKey, value);

  int get sessionsStarted => _prefs.getInt(_sessionsKey) ?? 0;

  /// Call once per app start. Returns this session's number (1 = first ever).
  Future<int> registerSessionStart() async {
    final n = sessionsStarted + 1;
    await _prefs.setInt(_sessionsKey, n);
    return n;
  }

  // Generic helpers for app data.
  String? getString(String key) => _prefs.getString(key);
  Future<void> setString(String key, String value) =>
      _prefs.setString(key, value);
  int? getInt(String key) => _prefs.getInt(key);
  Future<void> setInt(String key, int value) => _prefs.setInt(key, value);
}
