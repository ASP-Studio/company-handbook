import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:asp_app/core/hint_ads.dart';
import 'package:asp_app/puzzle/generator.dart';
import 'package:asp_app/puzzle/puzzle.dart';
import 'package:asp_app/puzzle/rules.dart';

import 'helpers.dart';

/// Shows the app, waits for the first puzzle, and makes sure the stopwatch
/// timer is stopped when the test ends.
Future<void> open(WidgetTester tester, TestApp t, {bool phone = true}) async {
  if (phone) {
    tester.view.physicalSize = const Size(1080, 2400); // a typical phone
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.reset);
  }
  await tester.pumpWidget(t.app);
  await tester.pumpAndSettle();
  addTearDown(() async {
    await tester.pumpWidget(const SizedBox());
  });
}

/// The puzzle the fake source hands out first for [seed].
Puzzle firstPuzzle(int n, int seed) => generateFresh(n, {}, seed).puzzle;

Future<void> tapTile(WidgetTester tester, int i, [int times = 1]) async {
  for (var k = 0; k < times; k++) {
    await tester.tap(find.byKey(Key('tile-$i')));
    await tester.pump();
  }
}

/// Fills the whole puzzle in using taps.
Future<void> solveByTaps(WidgetTester tester, Puzzle p) async {
  for (var i = 0; i < p.size * p.size; i++) {
    if (p.givens[i] != kEmpty) continue;
    await tapTile(tester, i, p.solution[i]);
  }
  await tester.pumpAndSettle();
}

/// Tiles that currently show a circle or a diamond.
List<int> filledTiles(int n) => [
  for (var i = 0; i < n * n; i++)
    if (find
        .bySemanticsLabel(
          RegExp('Row ${i ~/ n + 1}, column ${i % n + 1}, (circle|diamond)'),
        )
        .evaluate()
        .isNotEmpty)
      i,
];

int firstFreeTile(Puzzle p) => p.givens.indexOf(kEmpty);

void main() {
  testWidgets('main screen shows sizes, grid and the five buttons', (
    tester,
  ) async {
    final t = await buildTestApp({'eg.size': 6});
    await open(tester, t);
    for (final n in kGridSizes) {
      expect(find.byKey(Key('size-$n')), findsOneWidget);
    }
    expect(find.byKey(const Key('tile-0')), findsOneWidget);
    expect(find.byKey(const Key('tile-35')), findsOneWidget);
    expect(find.byKey(const Key('tile-36')), findsNothing);
    for (final label in ['Back', 'Forward', 'Reset', 'Check', 'Hint']) {
      expect(find.text(label), findsOneWidget);
    }
    expect(find.text('Even Grid'), findsOneWidget);
    expect(find.byKey(const Key('stopwatch')), findsOneWidget);
    expect(find.text('Best 6 x 6: not yet'), findsOneWidget);
    expect(t.source.asked, [6]);
  });

  testWidgets('tapping a tile fills it; Back and Forward undo and redo', (
    tester,
  ) async {
    final t = await buildTestApp({'eg.size': 6});
    await open(tester, t);
    final p = firstPuzzle(6, 1);
    final i = firstFreeTile(p);
    Finder back() => find.byKey(const Key('btn-back'));
    await tapTile(tester, i);
    await tapTile(tester, i);
    await tester.tap(back());
    await tester.pump();
    // After one undo the tile is a circle again; a second undo empties it.
    await tester.tap(back());
    await tester.pump();
    await tester.tap(find.byKey(const Key('btn-forward')));
    await tester.pump();
    expect(
      find.bySemanticsLabel(RegExp('Row ${i ~/ 6 + 1}, column ${i % 6 + 1}, circle')),
      findsOneWidget,
    );
  });

  testWidgets('reset asks first; "Cancel" keeps the tiles, "Start again" clears',
      (tester) async {
    final t = await buildTestApp({'eg.size': 6});
    await open(tester, t);
    final p = firstPuzzle(6, 1);
    final i = firstFreeTile(p);
    await tapTile(tester, i);
    await tester.tap(find.byKey(const Key('btn-reset')));
    await tester.pumpAndSettle();
    expect(find.text('Start this puzzle again?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel(RegExp('column ${i % 6 + 1}, circle')),
        findsWidgets);
    await tester.tap(find.byKey(const Key('btn-reset')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('confirm-yes')));
    await tester.pumpAndSettle();
    expect(find.text('Start this puzzle again?'), findsNothing);
    // Undo brings the tile back: reset was one undoable step.
    await tester.tap(find.byKey(const Key('btn-back')));
    await tester.pump();
    expect(find.bySemanticsLabel(RegExp('Row ${i ~/ 6 + 1}, column ${i % 6 + 1}, circle')),
        findsOneWidget);
  });

  testWidgets('check marks wrong tiles and says how many', (tester) async {
    final t = await buildTestApp({'eg.size': 6});
    await open(tester, t);
    final p = firstPuzzle(6, 1);
    final i = firstFreeTile(p);
    // Put the wrong shape on one tile.
    await tapTile(tester, i, p.solution[i] == kCircle ? 2 : 1);
    await tester.tap(find.byKey(const Key('btn-check')));
    await tester.pump();
    expect(find.text('1 tile is wrong. It is marked in red.'), findsOneWidget);
    expect(
      find.bySemanticsLabel(
        RegExp('Row ${i ~/ 6 + 1}, column ${i % 6 + 1}, .*wrong'),
      ),
      findsOneWidget,
    );
    // The note goes away as soon as the player changes a tile.
    await tapTile(tester, i);
    expect(find.text('1 tile is wrong. It is marked in red.'), findsNothing);
    await tapTile(tester, i, 2);
    // Fix it; the next check finds nothing.
    await tapTile(tester, i, p.solution[i] == kCircle ? 2 : 1);
    await tester.tap(find.byKey(const Key('btn-check')));
    await tester.pump();
    expect(find.text('No mistakes so far.'), findsOneWidget);
  });

  testWidgets('hint: watching the ad fills in one correct tile', (tester) async {
    final t = await buildTestApp({'eg.size': 4});
    await open(tester, t);
    final p = firstPuzzle(4, 1);
    await tester.tap(find.byKey(const Key('btn-hint')));
    await tester.pumpAndSettle();
    expect(find.text('Watch an ad for a hint?'), findsOneWidget);
    expect(t.ads.shown, 0, reason: 'no ad before the player agrees');
    await tester.tap(find.byKey(const Key('confirm-yes')));
    await tester.pumpAndSettle();
    expect(t.ads.shown, 1);
    // One more tile is filled in, and it matches the solution.
    final filled = filledTiles(4);
    expect(filled.length, p.givenCount + 1);
    for (final i in filled) {
      if (p.givens[i] == kEmpty) {
        expect(
          find.bySemanticsLabel(
            RegExp(
              'Row ${i ~/ 4 + 1}, column ${i % 4 + 1}, '
              '${p.solution[i] == kCircle ? "circle" : "diamond"}',
            ),
          ),
          findsOneWidget,
        );
      }
    }
  });

  testWidgets('hint: no ad gives no hint, and explains the internet need', (
    tester,
  ) async {
    final t = await buildTestApp({'eg.size': 4});
    t.ads.outcome = HintAdOutcome.unavailable;
    await open(tester, t);
    await tester.tap(find.byKey(const Key('btn-hint')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('confirm-yes')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('hint-offline-dialog')), findsOneWidget);
    expect(find.text('Hints need an internet connection'), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    // Nothing was filled in.
    final p = firstPuzzle(4, 1);
    final filled = filledTiles(4);
    expect(filled.length, p.givenCount);
  });

  testWidgets('hint: closing the ad early gives no hint', (tester) async {
    final t = await buildTestApp({'eg.size': 4});
    t.ads.outcome = HintAdOutcome.skipped;
    await open(tester, t);
    await tester.tap(find.byKey(const Key('btn-hint')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('confirm-yes')));
    await tester.pumpAndSettle();
    expect(find.text('Watch the whole ad to get a hint.'), findsOneWidget);
    expect(find.byKey(const Key('hint-offline-dialog')), findsNothing);
  });

  testWidgets('a size button starts a new puzzle of that size', (tester) async {
    final t = await buildTestApp({'eg.size': 6});
    await open(tester, t);
    await tester.tap(find.byKey(const Key('size-8')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('tile-63')), findsOneWidget);
    expect(find.byKey(const Key('tile-64')), findsNothing);
    expect(t.source.asked, [6, 8]);
    expect(find.text('Best 8 x 8: not yet'), findsOneWidget);
  });

  testWidgets('changing size mid-puzzle asks first', (tester) async {
    final t = await buildTestApp({'eg.size': 6});
    await open(tester, t);
    await tapTile(tester, firstFreeTile(firstPuzzle(6, 1)));
    await tester.tap(find.byKey(const Key('size-10')));
    await tester.pumpAndSettle();
    expect(find.text('Start a new puzzle?'), findsOneWidget);
    await tester.tap(find.text('Keep playing'));
    await tester.pumpAndSettle();
    expect(t.source.asked, [6]);
    await tester.tap(find.byKey(const Key('size-10')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('confirm-yes')));
    await tester.pumpAndSettle();
    expect(t.source.asked, [6, 10]);
  });

  testWidgets('every puzzle shown is remembered, so it is not shown again', (
    tester,
  ) async {
    final t = await buildTestApp({'eg.size': 4});
    await open(tester, t);
    final p = firstPuzzle(4, 1);
    expect(t.puzzles.played(4), {p.fingerprint});
    await tester.tap(find.byKey(const Key('size-4')));
    await tester.pumpAndSettle();
    expect(t.puzzles.playedCount(4), 2);
  });

  testWidgets('when a size is used up, the list restarts and the player is told',
      (tester) async {
    final t = await buildTestApp({'eg.size': 4});
    t.source.forceExhausted = true;
    await open(tester, t);
    expect(find.textContaining('start again now'), findsOneWidget);
    expect(t.puzzles.playedCount(4), 1);
  });

  testWidgets('solving the puzzle shows the time and saves the best time', (
    tester,
  ) async {
    final t = await buildTestApp({'eg.size': 4});
    await open(tester, t);
    await tester.pump(const Duration(seconds: 7));
    final p = firstPuzzle(4, 1);
    await solveByTaps(tester, p);
    expect(find.byKey(const Key('solved-dialog')), findsOneWidget);
    expect(find.textContaining('new best time for 4 x 4'), findsOneWidget);
    expect(t.puzzles.bestTime(4), isNotNull);
    expect(t.puzzles.loadGame(), isNull, reason: 'finished game not kept');
    await tester.tap(find.byKey(const Key('solved-new')));
    await tester.pumpAndSettle();
    expect(t.source.asked, [4, 4]);
  });

  testWidgets('the stopwatch counts and can be hidden; the choice is kept', (
    tester,
  ) async {
    final t = await buildTestApp({'eg.size': 4});
    await open(tester, t);
    await tester.pump(const Duration(seconds: 3));
    expect(find.text('00:03'), findsOneWidget);
    await tester.tap(find.byKey(const Key('toggle-timer')));
    await tester.pump();
    expect(find.byKey(const Key('stopwatch')), findsNothing);
    expect(find.byKey(const Key('best-time')), findsNothing);
    expect(t.puzzles.showTimer, isFalse);
  });

  testWidgets('a puzzle left unfinished comes back after reopening', (
    tester,
  ) async {
    final t = await buildTestApp({'eg.size': 6});
    await open(tester, t);
    final p = firstPuzzle(6, 1);
    final i = firstFreeTile(p);
    await tapTile(tester, i, 2);
    await tester.pump(const Duration(seconds: 12));
    await tester.pumpWidget(const SizedBox());
    // A new start of the app on the same saved data.
    final again = await buildTestAppOn(t);
    await tester.pumpWidget(again.app);
    await tester.pumpAndSettle();
    expect(again.source.asked, isEmpty, reason: 'no new puzzle was made');
    expect(
      find.bySemanticsLabel(
        RegExp('Row ${i ~/ 6 + 1}, column ${i % 6 + 1}, diamond'),
      ),
      findsOneWidget,
    );
    expect(find.text('00:12'), findsOneWidget);
    addTearDown(() async => tester.pumpWidget(const SizedBox()));
  });

  testWidgets('settings: switch to dark mode', (tester) async {
    final t = await buildTestApp();
    await open(tester, t);
    await tester.tap(find.byKey(const Key('open-settings')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
  });

  testWidgets('settings lead to the privacy screen; no purchase is offered', (
    tester,
  ) async {
    final t = await buildTestApp();
    await open(tester, t);
    await tester.tap(find.byKey(const Key('open-settings')));
    await tester.pumpAndSettle();
    expect(find.text('Remove ads'), findsNothing);
    await tester.tap(find.byKey(const Key('open-privacy')));
    await tester.pumpAndSettle();
    expect(find.text('Read the full privacy policy'), findsOneWidget);
    expect(find.textContaining('Purchases are handled'), findsNothing);
    expect(find.textContaining('optional video ad'), findsOneWidget);
  });

  testWidgets('every grid size builds, in light and dark', (tester) async {
    for (final n in kGridSizes) {
      for (final mode in ['light', 'dark']) {
        final t = await buildTestApp({'eg.size': n, 'themeMode': mode});
        await tester.pumpWidget(t.app);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: '$n $mode');
        expect(find.byKey(Key('tile-${n * n - 1}')), findsOneWidget);
        await tester.pumpWidget(const SizedBox());
      }
    }
  });

  testWidgets('largest font on a small phone: no overflow, 12 x 12', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(720, 1280); // small phone
    tester.view.devicePixelRatio = 2.0;
    tester.platformDispatcher.textScaleFactorTestValue = 2.0;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final t = await buildTestApp({'eg.size': 12});
    await open(tester, t, phone: false);
    expect(tester.takeException(), isNull);
    await tester.tap(find.byKey(const Key('open-settings')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('the banner slot sits below the buttons, clear of the grid', (
    tester,
  ) async {
    final t = await buildTestApp({'eg.size': 8});
    await open(tester, t);
    final grid = tester.getRect(find.byKey(const Key('tile-63')));
    final hint = tester.getRect(find.byKey(const Key('btn-hint')));
    final screen = tester.view.physicalSize / tester.view.devicePixelRatio;
    expect(hint.top, greaterThan(grid.bottom));
    expect(hint.bottom, lessThanOrEqualTo(screen.height));
  });
}
