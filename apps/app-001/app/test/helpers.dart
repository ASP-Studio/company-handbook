import 'dart:math';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:asp_app/app.dart';
import 'package:asp_app/core/purchases.dart';
import 'package:asp_app/core/settings_store.dart';
import 'package:asp_app/wheel/wheel_store.dart';

/// Builds the whole app on top of fake saved data. Ads and Google Play
/// are never started in tests.
Future<AspApp> buildTestApp([
  Map<String, Object> saved = const {},
  int seed = 7,
]) async {
  SharedPreferences.setMockInitialValues(saved);
  final prefs = await SharedPreferences.getInstance();
  final settings = SettingsStore(prefs);
  return AspApp(
    settings: settings,
    purchases: PurchaseService(settings),
    wheels: WheelStore(prefs),
    random: Random(seed),
  );
}
