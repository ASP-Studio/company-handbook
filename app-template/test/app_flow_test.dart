import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  testWidgets('main screen does its job', (tester) async {
    await tester.pumpWidget(await buildTestApp());
    expect(find.text('0'), findsOneWidget);
    await tester.tap(find.byKey(const Key('tally-plus')));
    await tester.pumpAndSettle();
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('settings: switch to dark mode', (tester) async {
    await tester.pumpWidget(await buildTestApp());
    await tester.tap(find.byKey(const Key('open-settings')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
  });

  testWidgets('settings lead to the privacy screen', (tester) async {
    await tester.pumpWidget(await buildTestApp());
    await tester.tap(find.byKey(const Key('open-settings')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('open-privacy')));
    await tester.pumpAndSettle();
    expect(find.text('Read the full privacy policy'), findsOneWidget);
  });

  testWidgets('ad-free users see "Ads removed"', (tester) async {
    await tester.pumpWidget(await buildTestApp({'adFree': true}));
    await tester.tap(find.byKey(const Key('open-settings')));
    await tester.pumpAndSettle();
    expect(find.text('Ads removed'), findsOneWidget);
  });

  testWidgets('largest font size still fits on a small phone', (tester) async {
    tester.view.physicalSize = const Size(720, 1280); // small phone
    tester.view.devicePixelRatio = 2.0;
    tester.platformDispatcher.textScaleFactorTestValue = 2.0;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(await buildTestApp());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.tap(find.byKey(const Key('open-settings')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
