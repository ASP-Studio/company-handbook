import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:asp_app/app_config.dart';

import 'helpers.dart';

Future<void> spinAndSettle(WidgetTester tester) async {
  await tester.tap(find.byKey(const Key('wheel')));
  await tester.pump();
  await tester.pump(const Duration(seconds: 5));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('main screen shows the wheel, the hint and the choices', (
    tester,
  ) async {
    await tester.pumpWidget(await buildTestApp());
    expect(find.text('Lunch ideas'), findsOneWidget);
    expect(find.text('Tap the wheel to spin'), findsOneWidget);
    expect(find.text('TAP'), findsOneWidget);
    expect(find.text('Pizza'), findsWidgets);
    expect(find.text('+ Add'), findsOneWidget);
  });

  testWidgets('tapping the wheel spins and shows the result sheet', (
    tester,
  ) async {
    await tester.pumpWidget(await buildTestApp());
    await tester.tap(find.byKey(const Key('wheel')));
    await tester.pump();
    // Still spinning: no result yet.
    await tester.pump(const Duration(seconds: 1));
    expect(find.byKey(const Key('result-sheet')), findsNothing);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('result-sheet')), findsOneWidget);
    const all = ['Pizza', 'Tacos', 'Sushi', 'Pasta', 'Salad', 'Curry'];
    final shown = tester
        .widget<Text>(find.byKey(const Key('result-name')))
        .data;
    expect(all, contains(shown));
    expect(find.text('Spin again'), findsOneWidget);
    expect(find.text('Remove it'), findsOneWidget);
  });

  testWidgets('"Spin again" closes the sheet and spins again', (tester) async {
    await tester.pumpWidget(await buildTestApp());
    await spinAndSettle(tester);
    await tester.tap(find.byKey(const Key('spin-again')));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byKey(const Key('result-sheet')), findsNothing);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('result-sheet')), findsOneWidget);
  });

  testWidgets('"Remove it" takes the winner off the wheel', (tester) async {
    await tester.pumpWidget(await buildTestApp());
    await spinAndSettle(tester);
    final winner = tester
        .widget<Text>(find.byKey(const Key('result-name')))
        .data!;
    await tester.tap(find.byKey(const Key('remove-it')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('result-sheet')), findsNothing);
    final tags = [
      for (var i = 0; i < 5; i++)
        tester
            .widget<Text>(
              find.descendant(
                of: find.byKey(Key('tag-$i')),
                matching: find.byType(Text),
              ),
            )
            .data,
    ];
    expect(tags, isNot(contains(winner)));
    expect(find.byKey(const Key('tag-5')), findsNothing);
  });

  testWidgets('add choices as tags, and edit or remove one', (tester) async {
    await tester.pumpWidget(await buildTestApp());
    await tester.tap(find.byKey(const Key('add-choice')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('choice-field')), 'Ramen');
    await tester.tap(find.byKey(const Key('choice-save')));
    await tester.pumpAndSettle();
    expect(find.text('1 choice added'), findsOneWidget);
    // Duplicates are refused with a message.
    await tester.enterText(find.byKey(const Key('choice-field')), 'ramen');
    await tester.tap(find.byKey(const Key('choice-save')));
    await tester.pumpAndSettle();
    expect(find.text('That choice is already on the wheel'), findsOneWidget);
    await tester.tap(find.byKey(const Key('choice-close')));
    await tester.pumpAndSettle();
    expect(find.text('Ramen'), findsWidgets);

    // Edit the new tag (seventh one), then remove it.
    await tester.tap(find.byKey(const Key('tag-6')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('choice-field')), 'Noodles');
    await tester.tap(find.byKey(const Key('choice-save')));
    await tester.pumpAndSettle();
    expect(find.text('Noodles'), findsWidgets);
    await tester.tap(find.byKey(const Key('tag-6')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('choice-remove')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('tag-6')), findsNothing);
  });

  testWidgets('a wheel with fewer than two choices explains itself', (
    tester,
  ) async {
    await tester.pumpWidget(
      await buildTestApp({
        'wheels': '[{"id":"a","name":"Tiny","choices":["Only"]}]',
      }),
    );
    await tester.tap(find.byKey(const Key('wheel')));
    await tester.pump();
    expect(find.text('Add at least 2 choices to spin'), findsOneWidget);
    expect(find.byKey(const Key('result-sheet')), findsNothing);
  });

  testWidgets('My wheels: create, switch, rename and delete', (tester) async {
    await tester.pumpWidget(await buildTestApp());
    await tester.tap(find.byKey(const Key('open-wheels')));
    await tester.pumpAndSettle();
    expect(find.text('My wheels'), findsOneWidget);
    expect(find.text('6 choices'), findsOneWidget);

    await tester.tap(find.byKey(const Key('new-wheel')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('text-prompt-field')),
      'Movie night',
    );
    await tester.tap(find.byKey(const Key('text-prompt-confirm')));
    await tester.pumpAndSettle();
    // The new wheel opens on the main screen, empty.
    expect(find.text('Movie night'), findsOneWidget);

    await tester.tap(find.byKey(const Key('open-wheels')));
    await tester.pumpAndSettle();
    expect(find.text('Lunch ideas'), findsOneWidget);
    expect(find.text('Movie night'), findsOneWidget);

    // Switch back to the lunch wheel.
    await tester.tap(find.text('Lunch ideas'));
    await tester.pumpAndSettle();
    expect(find.text('Tap the wheel to spin'), findsOneWidget);
    expect(find.text('Pizza'), findsWidgets);

    // Rename and delete the other wheel.
    await tester.tap(find.byKey(const Key('open-wheels')));
    await tester.pumpAndSettle();
    final menu = find.byWidgetPredicate(
      (w) =>
          w.key is ValueKey &&
          (w.key as ValueKey).value.toString().startsWith('menu-'),
    );
    expect(menu, findsNWidgets(2));
    await tester.tap(menu.last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Rename'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('text-prompt-field')), 'Films');
    await tester.tap(find.byKey(const Key('text-prompt-confirm')));
    await tester.pumpAndSettle();
    expect(find.text('Films'), findsOneWidget);
    await tester.tap(menu.last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('confirm-delete')));
    await tester.pumpAndSettle();
    expect(find.text('Films'), findsNothing);
    expect(menu, findsNWidgets(1));
  });

  testWidgets('saved wheels come back when the app is opened again', (
    tester,
  ) async {
    await tester.pumpWidget(
      await buildTestApp({
        'wheels': '[{"id":"a","name":"Chores","choices":["Dishes","Laundry"]}]',
        'hasSpun': true,
      }),
    );
    expect(find.text('Chores'), findsOneWidget);
    expect(find.text('Dishes'), findsWidgets);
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
  }, skip: !AppConfig.hasRemoveAdsPurchase);

  testWidgets('no purchase offered while the purchase is switched off',
      (tester) async {
    await tester.pumpWidget(await buildTestApp());
    await tester.tap(find.byKey(const Key('open-settings')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Remove ads'), findsNothing);
    expect(find.textContaining('Restore'), findsNothing);
  }, skip: AppConfig.hasRemoveAdsPurchase);

  testWidgets('largest font size still fits on a small phone', (tester) async {
    tester.view.physicalSize = const Size(720, 1280); // small phone
    tester.view.devicePixelRatio = 2.0;
    tester.platformDispatcher.textScaleFactorTestValue = 2.0;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(await buildTestApp());
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await spinAndSettle(tester);
    expect(find.byKey(const Key('result-sheet')), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(find.byKey(const Key('open-wheels')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('open-settings')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
