import 'dart:math';

import 'package:flutter_test/flutter_test.dart';

import 'package:asp_app/puzzle/puzzle_source.dart';
import 'package:asp_app/puzzle/rules.dart';
import 'package:asp_app/puzzle/solver.dart';

void main() {
  test('the background-thread source makes a proved 12 x 12 puzzle', () async {
    final source = IsolatePuzzleSource(random: Random(8));
    final r = await source.next(12, {});
    expect(r.exhausted, isFalse);
    expect(r.puzzle.size, 12);
    expect(isSolvedGrid(r.puzzle.solution, 12), isTrue);
    final proof = BinarySolver(12).solve(r.puzzle.givens, stepBudget: 2000000);
    expect(proof.exhausted, isTrue);
    expect(proof.count, 1);
  });

  test('the background-thread source skips puzzles already played', () async {
    final first = await IsolatePuzzleSource(random: Random(3)).next(4, {});
    final second = await IsolatePuzzleSource(
      random: Random(3),
    ).next(4, {first.puzzle.fingerprint});
    expect(second.puzzle.fingerprint, isNot(first.puzzle.fingerprint));
  });
}
