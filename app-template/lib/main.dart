import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/ads.dart';
import 'core/purchases.dart';
import 'core/settings_store.dart';
import 'example/tally_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final settings = SettingsStore(prefs);
  await settings.recordLaunch();
  final purchases = PurchaseService(settings);

  runApp(
    AspApp(settings: settings, purchases: purchases, tally: TallyStore(prefs)),
  );

  unawaited(purchases.start());
  if (settings.showAds) unawaited(AdsService.init());
}
