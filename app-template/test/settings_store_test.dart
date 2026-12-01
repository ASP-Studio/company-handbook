import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:asp_app/core/settings_store.dart';

Future<SettingsStore> store([Map<String, Object> saved = const {}]) async {
  SharedPreferences.setMockInitialValues(saved);
  return SettingsStore(await SharedPreferences.getInstance());
}

void main() {
  test('theme follows the system until the user picks one', () async {
    final s = await store();
    expect(s.themeMode, ThemeMode.system);
    await s.setThemeMode(ThemeMode.dark);
    expect(s.themeMode, ThemeMode.dark);
  });

  test('a damaged saved theme falls back to system', () async {
    final s = await store({'themeMode': 'purple'});
    expect(s.themeMode, ThemeMode.system);
  });

  test('settings survive closing and reopening the app', () async {
    final first = await store();
    await first.setThemeMode(ThemeMode.light);
    await first.setAdFree(true);
    final reopened = SettingsStore(await SharedPreferences.getInstance());
    expect(reopened.themeMode, ThemeMode.light);
    expect(reopened.adFree, isTrue);
  });

  test('no ads on the very first launch', () async {
    final s = await store();
    await s.recordLaunch();
    expect(s.launchCount, 1);
    expect(s.showAds, isFalse);
  });

  test('ads from the second launch on', () async {
    final s = await store({'launchCount': 1});
    await s.recordLaunch();
    expect(s.showAds, isTrue);
  });

  test('buying ad-free removes ads straight away', () async {
    final s = await store({'launchCount': 5});
    var notified = false;
    s.addListener(() => notified = true);
    await s.setAdFree(true);
    expect(s.showAds, isFalse);
    expect(notified, isTrue);
  });
}
