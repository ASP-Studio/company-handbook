import 'package:shared_preferences/shared_preferences.dart';

import 'package:asp_app/app.dart';
import 'package:asp_app/core/purchases.dart';
import 'package:asp_app/core/settings_store.dart';
import 'package:asp_app/example/tally_store.dart';

/// Builds the whole app on top of fake saved data. Ads and Google Play
/// are never started in tests.
Future<AspApp> buildTestApp([Map<String, Object> saved = const {}]) async {
  SharedPreferences.setMockInitialValues(saved);
  final prefs = await SharedPreferences.getInstance();
  final settings = SettingsStore(prefs);
  return AspApp(
    settings: settings,
    purchases: PurchaseService(settings),
    tally: TallyStore(prefs),
  );
}
