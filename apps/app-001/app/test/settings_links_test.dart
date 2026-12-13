import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:asp_app/app_config.dart';
import 'package:asp_app/core/purchases.dart';
import 'package:asp_app/core/settings_store.dart';
import 'package:asp_app/screens/settings_screen.dart';

class FakeLinks extends StoreLinks {
  int rated = 0;
  int shared = 0;

  @override
  Future<void> rate() async => rated++;

  @override
  Future<void> share() async => shared++;
}

Future<FakeLinks> pumpSettings(WidgetTester tester) async {
  SharedPreferences.setMockInitialValues({});
  final settings = SettingsStore(await SharedPreferences.getInstance());
  final links = FakeLinks();
  await tester.pumpWidget(
    MaterialApp(
      home: SettingsScreen(
        settings: settings,
        purchases: PurchaseService(settings),
        links: links,
      ),
    ),
  );
  return links;
}

void main() {
  testWidgets('settings show "Rate this app" and "Share this app"', (
    tester,
  ) async {
    await pumpSettings(tester);
    expect(find.text('Rate this app'), findsOneWidget);
    expect(find.text('Share this app'), findsOneWidget);
    expect(find.text('Privacy policy'), findsOneWidget);
  });

  testWidgets('tapping the rows calls rate and share', (tester) async {
    final links = await pumpSettings(tester);
    await tester.tap(find.byKey(const Key('rate-app')));
    await tester.tap(find.byKey(const Key('share-app')));
    expect(links.rated, 1);
    expect(links.shared, 1);
  });

  test('store links point at the Fair Spin Play page', () {
    expect(AppConfig.storeMarketUrl,
        'market://details?id=com.aspstudio.fairspin');
    expect(AppConfig.storeWebUrl,
        'https://play.google.com/store/apps/details?id=com.aspstudio.fairspin');
    expect(AppConfig.shareText, endsWith(AppConfig.storeWebUrl));
  });
}
