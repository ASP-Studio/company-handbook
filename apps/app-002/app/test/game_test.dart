import 'dart:math';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';

import 'package:asp_app/puzzle/game.dart';
import 'package:asp_app/puzzle/generator.dart';
import 'package:asp_app/puzzle/puzzle.dart';
import 'package:asp_app/puzzle/rules.dart';
import 'package:asp_app/puzzle/solver.dart';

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

  test('reset clears the player\'s tiles, keeps the fixed ones, and can be undone',
      () {
    final g = PuzzleGame(makePuzzle(6), elapsedSeconds: 42);
    for (var i = 0; i < 36; i++) {
      if (!g.isGiven(i)) g.tap(i);
    }
    final filled = List.of(g.cells);
    expect(g.hasProgress, isTrue);
    g.reset();
    expect(g.cells, g.puzzle.givens);
    expect(g.hasProgress, isFalse);
    expect(g.elapsedSeconds, 42, reason: 'the stopwatch is not reset');
    g.undo();
    expect(g.cells, filled);
  });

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
    final g = PuzzleGame(makePuzzle(4, 3), elapsedSeconds: 10);
    for (var i = 0; i < 16; i++) {
      while (g.cells[i] != g.puzzle.solution[i]) {
        g.tap(i);
      }
    }
    expect(g.solved, isTrue);
    final done = List.of(g.cells);
    g.tap(firstFree(g));
    g.tick();
    expect(g.cells, done);
    expect(g.elapsedSeconds, 10, reason: 'the clock stops');
    expect(g.canUndo, isFalse);
  });

  test('a full but wrong board is not solved', () {
    final g = PuzzleGame(makePuzzle(4, 3));
    for (var i = 0; i < 16; i++) {
      if (!g.isGiven(i)) g.tap(i); // everything circles
    }
    expect(g.solved, isFalse);
  });

  test('the stopwatch counts seconds', () {
    final g = PuzzleGame(makePuzzle(4));
    for (var s = 0; s < 75; s++) {
      g.tick();
    }
    expect(g.elapsedSeconds, 75);
  });

  group('hints', () {
    test('a hint always gives the solution value, at every size', () {
      for (final n in kGridSizes) {
        final g = PuzzleGame(makePuzzle(n, n));
        for (var h = 0; h < 5; h++) {
          final before = List.of(g.cells);
          final r = g.giveHint()!;
          expect(before[r.index], kEmpty, reason: 'fills an empty tile');
          expect(r.value, g.puzzle.solution[r.index]);
          expect(g.cells[r.index], r.value);
          expect(g.hintTile, r.index);
        }
        expect(g.check(), 0, reason: 'hints never make a mistake');
      }
    });

    test('a hint is one move and can be undone', () {
      final g = PuzzleGame(makePuzzle(6));
      final before = List.of(g.cells);
      g.giveHint();
      g.undo();
      expect(g.cells, before);
      expect(g.hintTile, isNull);
    });

    test('hints on their own finish the puzzle', () {
      final g = PuzzleGame(makePuzzle(6, 9));
      var count = 0;
      while (!g.solved) {
        expect(g.giveHint(), isNotNull);
        expect(++count, lessThan(40));
      }
      expect(g.cells, g.puzzle.solution);
      expect(g.giveHint(), isNull);
    });

    test('with a wrong tile on the board, hints still give the right value', () {
      final g = PuzzleGame(makePuzzle(6, 4));
      final i = firstFree(g);
      while (g.cells[i] == g.puzzle.solution[i] || g.cells[i] == kEmpty) {
        g.tap(i);
      }
      final r = g.giveHint()!;
      expect(r.value, g.puzzle.solution[r.index]);
    });

    test('when the board is full, a hint corrects a wrong tile', () {
      final g = PuzzleGame(makePuzzle(4, 6));
      final free = [
        for (var k = 0; k < 16; k++)
          if (!g.isGiven(k)) k,
      ];
      final k = free.last;
      // Everything right except tile k, which holds the wrong shape.
      // Tile k goes first: passing through the right shape on the way must
      // not finish the puzzle early.
      for (final i in [k, ...free.where((x) => x != k)]) {
        final want = i == k ? opposite(g.puzzle.solution[i]) : g.puzzle.solution[i];
        while (g.cells[i] != want) {
          g.tap(i);
        }
      }
      expect(g.cells.contains(kEmpty), isFalse);
      expect(g.solved, isFalse);
      final r = g.giveHint()!;
      expect(r.index, k);
      expect(g.cells[k], g.puzzle.solution[k]);
      expect(g.solved, isTrue);
    });

    test('the hint prefers a tile the rules force', () {
      for (var seed = 1; seed <= 10; seed++) {
        final g = PuzzleGame(makePuzzle(8, seed));
        final forced = Uint8List.fromList(g.cells);
        final ok = BinarySolver(8).propagate(forced);
        final r = g.giveHint()!;
        expect(ok, isTrue);
        final anyForced = [
          for (var i = 0; i < 64; i++)
            if (g.puzzle.givens[i] == kEmpty && forced[i] != kEmpty) i,
        ];
        if (anyForced.isNotEmpty) {
          expect(anyForced, contains(r.index), reason: 'seed $seed');
        }
      }
    });
  });

  test('a game saves to text and loads back', () {
    final g = PuzzleGame(makePuzzle(8), elapsedSeconds: 99);
    g.tap(firstFree(g));
    final back = PuzzleGame.fromJson(g.toJson())!;
    expect(back.cells, g.cells);
    expect(back.elapsedSeconds, 99);
    expect(back.puzzle.fingerprint, g.puzzle.fingerprint);
  });

  test('damaged saved games are refused', () {
    final g = PuzzleGame(makePuzzle(4));
    final json = Map<String, Object?>.of(g.toJson());
    expect(PuzzleGame.fromJson({...json, 'cells': 'x'}), isNull);
    expect(PuzzleGame.fromJson({...json, 'elapsed': 'a'}), isNull);
    expect(PuzzleGame.fromJson({...json, 'cells': '2' * 16}), isNull,
        reason: 'a fixed tile was changed');
    expect(PuzzleGame.fromJson(<String, Object?>{}), isNull);
  });
}
