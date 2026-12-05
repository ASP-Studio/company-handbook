import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:asp_app/core/check_ads.dart';
import 'package:asp_app/puzzle/generator.dart';
import 'package:asp_app/puzzle/puzzle.dart';
import 'package:asp_app/puzzle/rules.dart';

import 'helpers.dart';

/// Shows the app and waits for the first puzzle.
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
  testWidgets('main screen shows sizes, grid and the four buttons', (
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
    for (final label in ['Back', 'Forward', 'Reset', 'Check']) {
      expect(find.text(label), findsOneWidget);
    }
    expect(find.text('Even Grid'), findsOneWidget);
    expect(find.byKey(const Key('stopwatch')), findsNothing);
    expect(find.byKey(const Key('toggle-timer')), findsNothing);
    expect(find.text('Hint'), findsNothing);
    expect(find.byKey(const Key('btn-hint')), findsNothing);
    expect(find.byKey(const Key('open-rules')), findsOneWidget);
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
      find.bySemanticsLabel(
        RegExp('Row ${i ~/ 6 + 1}, column ${i % 6 + 1}, circle'),
      ),
      findsOneWidget,
    );
  });

  testWidgets(
    'reset asks first; "Cancel" keeps the tiles, "Start again" clears',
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
      expect(
        find.bySemanticsLabel(RegExp('column ${i % 6 + 1}, circle')),
        findsWidgets,
      );
      await tester.tap(find.byKey(const Key('btn-reset')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('confirm-yes')));
      await tester.pumpAndSettle();
      expect(find.text('Start this puzzle again?'), findsNothing);
      // Undo brings the tile back: reset was one undoable step.
      await tester.tap(find.byKey(const Key('btn-back')));
      await tester.pump();
      expect(
        find.bySemanticsLabel(
          RegExp('Row ${i ~/ 6 + 1}, column ${i % 6 + 1}, circle'),
        ),
        findsOneWidget,
      );
    },
  );

  testWidgets('check (after one ad) marks wrong tiles and says how many', (
    tester,
  ) async {
    final t = await buildTestApp({'eg.size': 6});
    await open(tester, t);
    final p = firstPuzzle(6, 1);
    final i = firstFreeTile(p);
    // Put the wrong shape on one tile.
    await tapTile(tester, i, p.solution[i] == kCircle ? 2 : 1);
    await check(tester);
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
    await check(tester);
    expect(find.text('No mistakes so far.'), findsOneWidget);
  });

  testWidgets('check asks first, plays one ad, then marks the wrong tiles', (
    tester,
  ) async {
    final t = await buildTestApp({'eg.size': 4});
    await open(tester, t);
    final p = firstPuzzle(4, 1);
    final i = firstFreeTile(p);
    await tapTile(tester, i, p.solution[i] == kCircle ? 2 : 1);
    await tester.tap(find.byKey(const Key('btn-check')));
    await tester.pumpAndSettle();
    expect(find.text('Watch a short ad to check your tiles?'), findsOneWidget);
    expect(t.ads.shown, 0, reason: 'no ad before the player agrees');
    expect(find.textContaining('is wrong'), findsNothing);
    await tester.tap(find.byKey(const Key('confirm-yes')));
    await tester.pumpAndSettle();
    expect(t.ads.shown, 1);
    expect(find.text('1 tile is wrong. It is marked in red.'), findsOneWidget);
  });

  testWidgets('check: "Not now" shows no ad and no check', (tester) async {
    final t = await buildTestApp({'eg.size': 4});
    await open(tester, t);
    await tester.tap(find.byKey(const Key('btn-check')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Not now'));
    await tester.pumpAndSettle();
    expect(t.ads.shown, 0);
    expect(find.textContaining('mistakes'), findsNothing);
  });

  testWidgets('check: no ad gives no check, and explains the internet need', (
    tester,
  ) async {
    final t = await buildTestApp({'eg.size': 4});
    t.ads.outcome = CheckAdOutcome.unavailable;
    await open(tester, t);
    final p = firstPuzzle(4, 1);
    await tapTile(
      tester,
      firstFreeTile(p),
      p.solution[firstFreeTile(p)] == kCircle ? 2 : 1,
    );
    await check(tester);
    expect(find.byKey(const Key('check-offline-dialog')), findsOneWidget);
    expect(find.text('Check needs an internet connection'), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.textContaining('is wrong'), findsNothing);
    expect(find.textContaining('No mistakes'), findsNothing);
  });

  testWidgets('check: closing the ad early gives no check', (tester) async {
    final t = await buildTestApp({'eg.size': 4});
    t.ads.outcome = CheckAdOutcome.skipped;
    await open(tester, t);
    final p = firstPuzzle(4, 1);
    await tapTile(
      tester,
      firstFreeTile(p),
      p.solution[firstFreeTile(p)] == kCircle ? 2 : 1,
    );
    await check(tester);
    expect(
      find.text('Watch the whole ad to check your tiles.'),
      findsOneWidget,
    );
    expect(find.textContaining('is wrong'), findsNothing);
    expect(find.byKey(const Key('check-offline-dialog')), findsNothing);
  });

  testWidgets('the Rules button opens the rules screen and back returns', (
    tester,
  ) async {
    final t = await buildTestApp({'eg.size': 4});
    await open(tester, t);
    tester.view.physicalSize = const Size(1080, 4800); // tall: all text built
    await tester.tap(find.byKey(const Key('open-rules')));
    await tester.pumpAndSettle();
    expect(find.text('Rules'), findsWidgets);
    expect(find.text('1. Equal numbers'), findsOneWidget);
    expect(find.text('2. No three in a row'), findsOneWidget);
    expect(find.text('3. No twins'), findsOneWidget);
    expect(find.text('How to play'), findsOneWidget);
    expect(find.textContaining('Tap a tile to change it'), findsOneWidget);
    expect(find.textContaining('cannot be changed'), findsOneWidget);
    expect(find.textContaining('Back and Forward'), findsOneWidget);
    expect(find.textContaining('Reset clears'), findsOneWidget);
    expect(find.textContaining('Check marks'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('tile-0')), findsOneWidget);
  });

  testWidgets('the Rules screen builds in dark mode at the largest font', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(720, 1280);
    tester.view.devicePixelRatio = 2.0;
    tester.platformDispatcher.textScaleFactorTestValue = 2.0;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final t = await buildTestApp({'eg.size': 4, 'themeMode': 'dark'});
    await open(tester, t, phone: false);
    await tester.tap(find.byKey(const Key('open-rules')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.drag(
      find.byKey(const Key('rules-list')),
      const Offset(0, -2000),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('a size button starts a new puzzle of that size', (tester) async {
    final t = await buildTestApp({'eg.size': 6});
    await open(tester, t);
    await tester.tap(find.byKey(const Key('size-8')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('tile-63')), findsOneWidget);
    expect(find.byKey(const Key('tile-64')), findsNothing);
    expect(t.source.asked, [6, 8]);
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

  testWidgets(
    'when a size is used up, the list restarts and the player is told',
    (tester) async {
      final t = await buildTestApp({'eg.size': 4});
      t.source.forceExhausted = true;
      await open(tester, t);
      expect(find.textContaining('start again now'), findsOneWidget);
      expect(t.puzzles.playedCount(4), 1);
    },
  );

  testWidgets('solving the puzzle is noticed by itself, with no ad', (
    tester,
  ) async {
    final t = await buildTestApp({'eg.size': 4});
    await open(tester, t);
    final p = firstPuzzle(4, 1);
    await solveByTaps(tester, p);
    expect(find.byKey(const Key('solved-dialog')), findsOneWidget);
    expect(t.ads.shown, 0);
    expect(find.textContaining('time'), findsNothing);
    expect(t.puzzles.loadGame(), isNull, reason: 'finished game not kept');
    await tester.tap(find.byKey(const Key('solved-new')));
    await tester.pumpAndSettle();
    expect(t.source.asked, [4, 4]);
  });

  testWidgets('a puzzle left unfinished comes back after reopening', (
    tester,
  ) async {
    final t = await buildTestApp({'eg.size': 6});
    await open(tester, t);
    final p = firstPuzzle(6, 1);
    final i = firstFreeTile(p);
    await tapTile(tester, i, 2);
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
    expect(find.textContaining('hint'), findsNothing);
    expect(find.textContaining('best times'), findsNothing);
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
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('open-rules')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('the banner slot sits below the buttons, clear of the grid', (
    tester,
  ) async {
    final t = await buildTestApp({'eg.size': 8});
    await open(tester, t);
    final grid = tester.getRect(find.byKey(const Key('tile-63')));
    final checkBtn = tester.getRect(find.byKey(const Key('btn-check')));
    final screen = tester.view.physicalSize / tester.view.devicePixelRatio;
    expect(checkBtn.top, greaterThan(grid.bottom));
    expect(checkBtn.bottom, lessThanOrEqualTo(screen.height));
  });
}
