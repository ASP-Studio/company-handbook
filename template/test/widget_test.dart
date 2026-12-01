import 'package:asp_template/app.dart';
import 'package:asp_template/app_config.dart';
import 'package:asp_template/widgets/app_frame.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fakes.dart';

void main() {
  group('AppFrame', () {
    testWidgets('shows title, settings button and body; banner is below body',
        (tester) async {
      var tapped = false;
      await tester.pumpWidget(MaterialApp(
        home: AppFrame(
          title: 'Hi',
          onSettings: () => tapped = true,
          body: const Text('BODY'),
          banner: const SizedBox(key: Key('ad'), height: 50, width: 320),
        ),
      ));
      expect(find.text('Hi'), findsOneWidget);
      expect(find.text('BODY'), findsOneWidget);
      await tester.tap(find.byTooltip('Settings'));
      expect(tapped, isTrue);
      final bodyBottom = tester.getBottomLeft(find.text('BODY')).dy;
      final adTop = tester.getTopLeft(find.byKey(const Key('ad'))).dy;
      expect(adTop, greaterThanOrEqualTo(bodyBottom));
    });
  });

  group('App', () {
    testWidgets('first session shows no banner', (tester) async {
      final c = await makeController();
      await tester.pumpWidget(App(controller: c));
      expect(find.text('Hello'), findsOneWidget);
      expect(find.byKey(const Key('fake_banner')), findsNothing);
    });

    testWidgets('later session shows the banner', (tester) async {
      final c = await makeController(prefs: {'sessions_started': 1});
      await tester.pumpWidget(App(controller: c));
      expect(find.byKey(const Key('fake_banner')), findsOneWidget);
    });

    testWidgets('ad-free hides the banner', (tester) async {
      final c = await makeController(
          prefs: {'sessions_started': 1, 'ad_free': true});
      await tester.pumpWidget(App(controller: c));
      expect(find.byKey(const Key('fake_banner')), findsNothing);
    });
  });

  group('Settings', () {
    Future<void> openSettings(WidgetTester t, dynamic c) async {
      await t.pumpWidget(App(controller: c));
      await t.tap(find.byTooltip('Settings'));
      await t.pumpAndSettle();
    }

    testWidgets('shows all entries including purchase with store price',
        (tester) async {
      final c = await makeController();
      await openSettings(tester, c);
      expect(find.text('System'), findsOneWidget);
      expect(find.text('Remove ads'), findsOneWidget);
      expect(find.textContaining(r'$2.99'), findsWidgets);
      expect(find.text('Restore purchase'), findsOneWidget);
      expect(find.text('Privacy policy'), findsOneWidget);
      expect(find.text('Open-source licences'), findsOneWidget);
      expect(find.text('Version'), findsOneWidget);
    });

    testWidgets('purchase section is hidden when the feature is off',
        (tester) async {
      final c = await makeController(
        config: const AppConfig(
          appName: 'Ads only',
          seedColor: Colors.teal,
          privacyPolicyUrl: 'https://example.invalid',
          adFreePurchaseEnabled: false,
        ),
      );
      await openSettings(tester, c);
      expect(find.text('Remove ads'), findsNothing);
      expect(find.text('Restore purchase'), findsNothing);
      expect(find.text('Privacy policy'), findsOneWidget);
    });

    testWidgets('tapping buy shows ads removed', (tester) async {
      final c = await makeController(prefs: {'sessions_started': 1});
      await openSettings(tester, c);
      await tester.tap(find.byType(FilledButton));
      await tester.pumpAndSettle();
      expect(find.text('Ads removed'), findsOneWidget);
    });

    testWidgets('no price available disables buy', (tester) async {
      final c = await makeController(purchases: FakePurchaseService(price: null));
      await openSettings(tester, c);
      final b = tester.widget<FilledButton>(find.byType(FilledButton));
      expect(b.onPressed, isNull);
    });

    testWidgets('choosing Dark switches the theme', (tester) async {
      final c = await makeController();
      await openSettings(tester, c);
      await tester.tap(find.text('Dark'));
      await tester.pumpAndSettle();
      expect(
          Theme.of(tester.element(find.byType(Scaffold).first)).brightness,
          Brightness.dark);
    });

    testWidgets('privacy choices entry only when required', (tester) async {
      final c = await makeController(ads: FakeAdService(privacyRequired: true));
      await openSettings(tester, c);
      expect(find.text('Ad privacy choices'), findsOneWidget);
    });
  });
}
