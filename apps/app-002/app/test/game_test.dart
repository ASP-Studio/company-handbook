import 'dart:math';

import 'package:flutter_test/flutter_test.dart';

import 'package:asp_app/puzzle/game.dart';
import 'package:asp_app/puzzle/generator.dart';
import 'package:asp_app/puzzle/puzzle.dart';
import 'package:asp_app/puzzle/rules.dart';

Puzzle makePuzzle(int n, [int seed = 1]) =>
    PuzzleGenerator(Random(seed)).generate(n);

/// Index of the first tile the player can change.
int firstFree(PuzzleGame g) =>
    List.generate(g.cells.length, (i) => i).firstWhere((i) => !g.isGiven(i));

void main() {
  test('tapping goes empty, circle, diamond, empty', () {
    final g = PuzzleGame(makePuzzle(6));
    final i = firstFree(g);
    expect(g.cells[i], kEmpty);
    g.tap(i);
    expect(g.cells[i], kCircle);
    g.tap(i);
    expect(g.cells[i], kDiamond);
    g.tap(i);
    expect(g.cells[i], kEmpty);
  });

  test('given tiles cannot be changed', () {
    final g = PuzzleGame(makePuzzle(6));
    final given = List.generate(36, (i) => i).firstWhere(g.isGiven);
    final before = g.cells[given];
    g.tap(given);
    expect(g.cells[given], before);
    expect(g.canUndo, isFalse);
  });

  test('undo and redo walk back and forward through every move', () {
    final g = PuzzleGame(makePuzzle(8));
    final free = [
      for (var i = 0; i < 64; i++)
        if (!g.isGiven(i)) i,
    ];
    final snapshots = <List<int>>[List.of(g.cells)];
    // Far more moves than any fixed limit would allow.
    for (var m = 0; m < 600; m++) {
      g.tap(free[m % free.length]);
      snapshots.add(List.of(g.cells));
    }
    for (var m = 599; m >= 0; m--) {
      g.undo();
      expect(g.cells, snapshots[m], reason: 'undo to $m');
    }
    expect(g.canUndo, isFalse);
    for (var m = 1; m <= 600; m++) {
      g.redo();
      expect(g.cells, snapshots[m], reason: 'redo to $m');
    }
    expect(g.canRedo, isFalse);
  });

  test('a new move clears what could be redone', () {
    final g = PuzzleGame(makePuzzle(6));
    final i = firstFree(g);
    g.tap(i);
    g.undo();
    expect(g.canRedo, isTrue);
    g.tap(i);
    expect(g.canRedo, isFalse);
  });

  test('undo and redo with nothing to do change nothing', () {
    final g = PuzzleGame(makePuzzle(4));
    final before = List.of(g.cells);
    g.undo();
    g.redo();
    expect(g.cells, before);
  });

  test(
    'reset clears the player\'s tiles, keeps the fixed ones, and can be undone',
    () {
      final g = PuzzleGame(makePuzzle(6));
      for (var i = 0; i < 36; i++) {
        if (!g.isGiven(i)) g.tap(i);
      }
      final filled = List.of(g.cells);
      expect(g.hasProgress, isTrue);
      g.reset();
      expect(g.cells, g.puzzle.givens);
      expect(g.hasProgress, isFalse);
      g.undo();
      expect(g.cells, filled);
    },
  );

  test('reset on an untouched puzzle does nothing', () {
    final g = PuzzleGame(makePuzzle(6));
    g.reset();
    expect(g.canUndo, isFalse);
  });

  test('check marks exactly the wrong tiles and leaves the tiles alone', () {
    final g = PuzzleGame(makePuzzle(6));
    final free = [
      for (var i = 0; i < 36; i++)
        if (!g.isGiven(i)) i,
    ];
    final right = free[0];
    final wrong = free[1];
    final unfilled = free[2];
    while (g.cells[right] != g.puzzle.solution[right]) {
      g.tap(right);
    }
    while (g.cells[wrong] == g.puzzle.solution[wrong] ||
        g.cells[wrong] == kEmpty) {
      g.tap(wrong);
    }
    final before = List.of(g.cells);
    expect(g.check(), 1);
    expect(g.wrongTiles, {wrong});
    expect(g.wrongTiles.contains(unfilled), isFalse);
    expect(g.cells, before);
    // The next move clears the marks.
    g.tap(unfilled);
    expect(g.wrongTiles, isEmpty);
  });

  test('check on a clean board finds nothing', () {
    final g = PuzzleGame(makePuzzle(6));
    expect(g.check(), 0);
  });

  test('filling in the solution solves the puzzle and freezes the board', () {
    final g = PuzzleGame(makePuzzle(4, 3));
    for (var i = 0; i < 16; i++) {
      while (g.cells[i] != g.puzzle.solution[i]) {
        g.tap(i);
      }
    }
    expect(g.solved, isTrue);
    final done = List.of(g.cells);
    g.tap(firstFree(g));
    expect(g.cells, done);
    expect(g.canUndo, isFalse);
  });

  test('a full but wrong board is not solved', () {
    final g = PuzzleGame(makePuzzle(4, 3));
    for (var i = 0; i < 16; i++) {
      if (!g.isGiven(i)) g.tap(i); // everything circles
    }
    expect(g.solved, isFalse);
  });

  test('a game saves to text and loads back', () {
    final g = PuzzleGame(makePuzzle(8));
    g.tap(firstFree(g));
    final back = PuzzleGame.fromJson(g.toJson())!;
    expect(back.cells, g.cells);
    expect(back.puzzle.fingerprint, g.puzzle.fingerprint);
  });

  test('an old save that still has a time loads fine; the time is ignored', () {
    final g = PuzzleGame(makePuzzle(4));
    g.tap(firstFree(g));
    final old = {...g.toJson(), 'elapsed': 123};
    final back = PuzzleGame.fromJson(old)!;
    expect(back.cells, g.cells);
    final odd = {...g.toJson(), 'elapsed': 'junk'};
    expect(PuzzleGame.fromJson(odd)!.cells, g.cells);
  });

  test('damaged saved games are refused', () {
    final g = PuzzleGame(makePuzzle(4));
    final json = Map<String, Object?>.of(g.toJson());
    expect(PuzzleGame.fromJson({...json, 'cells': 'x'}), isNull);
    expect(
      PuzzleGame.fromJson({...json, 'cells': '2' * 16}),
      isNull,
      reason: 'a fixed tile was changed',
    );
    expect(PuzzleGame.fromJson(<String, Object?>{}), isNull);
  });
}
