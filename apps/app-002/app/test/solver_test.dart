import 'dart:math';

import 'package:flutter_test/flutter_test.dart';

import 'package:asp_app/puzzle/rules.dart';
import 'package:asp_app/puzzle/solver.dart';

void main() {
  test('4 x 4: the solver finds exactly the 72 grids a brute force finds', () {
    var brute = 0;
    for (var bits = 0; bits < 1 << 16; bits++) {
      final g = [
        for (var i = 0; i < 16; i++) ((bits >> i) & 1) == 1 ? kCircle : kDiamond,
      ];
      if (isSolvedGrid(g, 4)) brute++;
    }
    final r = BinarySolver(4).solve(
      List<int>.filled(16, kEmpty),
      limit: 100000,
    );
    expect(brute, 72);
    expect(r.count, brute);
    expect(r.exhausted, isTrue);
  });

  test('6 x 6: the solver counts the known 4140 grids', () {
    final r = BinarySolver(6).solve(
      List<int>.filled(36, kEmpty),
      limit: 100000,
      stepBudget: 5000000,
    );
    expect(r.count, 4140);
    expect(r.exhausted, isTrue);
  });

  test('a puzzle with one solution gives count 1 and that solution', () {
    final solution = BinarySolver(4).solve(
      List<int>.filled(16, kEmpty),
      limit: 1,
    ).firstSolution!;
    final r = BinarySolver(4).solve(solution, limit: 2);
    expect(r.count, 1);
    expect(r.firstSolution, solution);
  });

  test('a puzzle with two solutions is reported as two', () {
    final r = BinarySolver(4).solve(List<int>.filled(16, kEmpty), limit: 2);
    expect(r.count, 2);
  });

  test('a puzzle that breaks a rule has no solution', () {
    final g = List<int>.filled(16, kEmpty)
      ..[0] = kCircle
      ..[1] = kCircle
      ..[2] = kCircle;
    final r = BinarySolver(4).solve(g);
    expect(r.count, 0);
    expect(r.exhausted, isTrue);
  });

  test('running out of steps is reported, not mistaken for "no solution"', () {
    final r = BinarySolver(12).solve(
      List<int>.filled(144, kEmpty),
      limit: 100000,
      stepBudget: 50,
    );
    expect(r.exhausted, isFalse);
  });

  test('random full grids obey every rule, at every size', () {
    final rng = Random(5);
    for (final n in kGridSizes) {
      final g = BinarySolver(n).solve(
        List<int>.filled(n * n, kEmpty),
        limit: 1,
        rng: rng,
      ).firstSolution!;
      expect(isSolvedGrid(g, n), isTrue, reason: 'size $n');
    }
  });
}
