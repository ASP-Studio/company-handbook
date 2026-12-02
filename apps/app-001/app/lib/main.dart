import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/ads.dart';
import 'core/purchases.dart';
import 'core/settings_store.dart';
import 'wheel/wheel_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final settings = SettingsStore(prefs);
  await settings.recordLaunch();
  final purchases = PurchaseService(settings);

  runApp(
    AspApp(
      settings: settings,
      purchases: purchases,
      wheels: WheelStore(prefs),
      random: Random.secure(),
    ),
  );

  unawaited(purchases.start());
  if (settings.showAds) unawaited(AdsService.init());
}
