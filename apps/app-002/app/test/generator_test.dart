import 'dart:math';

import 'package:flutter_test/flutter_test.dart';

import 'package:asp_app/puzzle/generator.dart';
import 'package:asp_app/puzzle/puzzle.dart';
import 'package:asp_app/puzzle/rules.dart';
import 'package:asp_app/puzzle/solver.dart';

/// Every valid 4 x 4 grid, found by brute force (no solver involved).
final List<List<int>> all4x4 = [
  for (var bits = 0; bits < 1 << 16; bits++)
    if (isSolvedGrid([
      for (var i = 0; i < 16; i++) ((bits >> i) & 1) == 1 ? kCircle : kDiamond,
    ], 4))
      [
        for (var i = 0; i < 16; i++) ((bits >> i) & 1) == 1 ? kCircle : kDiamond,
      ],
];

void checkPuzzle(Puzzle p) {
  final n = p.size;
  expect(isSolvedGrid(p.solution, n), isTrue, reason: 'solution is valid');
  for (var i = 0; i < n * n; i++) {
    if (p.givens[i] != kEmpty) expect(p.givens[i], p.solution[i]);
  }
  expect(brokenTiles(p.givens, n), isEmpty);
  // A complete, separate search finds exactly one solution.
  final r = BinarySolver(n).solve(p.givens, limit: 2, stepBudget: 2000000);
  expect(r.exhausted, isTrue);
  expect(r.count, 1, reason: 'exactly one solution at size $n');
  expect(r.firstSolution, p.solution);
}

void main() {
  test('4 x 4 puzzles: brute force confirms exactly one solution', () {
    final gen = PuzzleGenerator(Random(11));
    for (var k = 0; k < 40; k++) {
      final p = gen.generate(4);
      final matches = all4x4.where((s) {
        for (var i = 0; i < 16; i++) {
          if (p.givens[i] != kEmpty && p.givens[i] != s[i]) return false;
        }
        return true;
      }).toList();
      expect(matches.length, 1);
      expect(matches.single, p.solution);
    }
  });

  for (final n in kGridSizes) {
    final howMany = n <= 6 ? 25 : 8;
    test('size $n: $howMany puzzles each with exactly one solution', () {
      final gen = PuzzleGenerator(Random(100 + n));
      for (var k = 0; k < howMany; k++) {
        final p = gen.generate(n);
        checkPuzzle(p);
        expect(p.givenCount, lessThan(n * n));
        expect(p.givenCount, greaterThanOrEqualTo(kTargetGivens[n]!));
      }
    });
  }

  test('12 x 12 is fast: a puzzle in well under three seconds', () {
    final gen = PuzzleGenerator(Random(77));
    final times = <int>[];
    for (var k = 0; k < 10; k++) {
      final sw = Stopwatch()..start();
      gen.generate(12);
      times.add(sw.elapsedMilliseconds);
    }
    times.sort();
    // A phone is slower than this machine, so the margin is generous.
    expect(times.last, lessThan(3000), reason: 'times: $times');
  });

  test('the same seed makes the same puzzle; other seeds differ', () {
    final a = PuzzleGenerator(Random(3)).generate(8);
    final b = PuzzleGenerator(Random(3)).generate(8);
    final c = PuzzleGenerator(Random(4)).generate(8);
    expect(a.fingerprint, b.fingerprint);
    expect(a.fingerprint, isNot(c.fingerprint));
  });

  test('fingerprint is short, stable and depends on size and tiles', () {
    final p = PuzzleGenerator(Random(9)).generate(6);
    expect(p.fingerprint.length, 16);
    expect(p.fingerprint, Puzzle.fingerprintOf(6, p.givens));
    final other = List<int>.of(p.givens);
    final at = other.indexOf(kEmpty);
    other[at] = kCircle;
    expect(Puzzle.fingerprintOf(6, other), isNot(p.fingerprint));
  });

  test('a puzzle survives saving to text and loading again', () {
    final p = PuzzleGenerator(Random(21)).generate(6);
    final back = Puzzle.fromJson(p.toJson())!;
    expect(back.givens, p.givens);
    expect(back.solution, p.solution);
  });

  test('damaged saved puzzles are refused', () {
    final p = PuzzleGenerator(Random(21)).generate(4);
    final json = Map<String, Object?>.of(p.toJson());
    expect(Puzzle.fromJson({...json, 'n': 5}), isNull);
    expect(Puzzle.fromJson({...json, 's': 'abc'}), isNull);
    expect(Puzzle.fromJson({...json, 'g': '1' * 16}), isNull);
    expect(Puzzle.fromJson(<String, Object?>{}), isNull);
  });
}
