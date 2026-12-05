import 'dart:math';

import 'puzzle.dart';
import 'rules.dart';
import 'solver.dart';

/// How many tiles are given at the start, per size. Roughly four tiles in
/// ten, a medium puzzle. The generator removes tiles one by one and keeps
/// each removal only if the puzzle still has exactly one solution, so it may
/// stop with a few more tiles than this when no more can be removed.
const Map<int, int> kTargetGivens = {4: 7, 6: 15, 8: 26, 10: 40, 12: 58};

/// Makes puzzles with exactly one solution.
class PuzzleGenerator {
  PuzzleGenerator(this.rng);

  final Random rng;

  /// A full, rule-abiding grid made by random guessing.
  List<int> randomSolution(int n) {
    final solver = BinarySolver(n);
    while (true) {
      final r = solver.solve(
        List<int>.filled(n * n, kEmpty),
        limit: 1,
        stepBudget: 20000,
        rng: rng,
      );
      if (r.firstSolution != null) return r.firstSolution!;
    }
  }

  /// A new puzzle of [n] x [n] tiles whose single solution has been proved
  /// by a complete search.
  Puzzle generate(int n) {
    final target = kTargetGivens[n] ?? (n * n * 2 ~/ 5);
    final solver = BinarySolver(n);
    while (true) {
      final solution = randomSolution(n);
      final givens = List<int>.of(solution);
      var left = n * n;
      final order = List<int>.generate(n * n, (i) => i)..shuffle(rng);
      for (final i in order) {
        if (left <= target) break;
        final keep = givens[i];
        givens[i] = kEmpty;
        final r = solver.solve(givens, limit: 2, stepBudget: 20000);
        if (r.exhausted && r.count == 1) {
          left--;
        } else {
          givens[i] = keep; // removing it would allow a second solution
        }
      }
      // Final proof on the finished puzzle.
      final proof = solver.solve(givens, limit: 2, stepBudget: 200000);
      if (proof.exhausted && proof.count == 1) {
        return Puzzle(size: n, givens: givens, solution: solution);
      }
    }
  }
}

/// A generated puzzle plus whether the size ran out of unseen puzzles.
class FreshPuzzle {
  const FreshPuzzle(this.puzzle, {required this.exhausted});
  final Puzzle puzzle;

  /// True when every try gave a puzzle that was already played, so the
  /// caller should forget the played list for this size and start over.
  final bool exhausted;
}

/// Makes a puzzle that is not in [played] (fingerprints). If [maxTries]
/// attempts in a row all give played puzzles, the size counts as used up and
/// the last puzzle is returned with `exhausted: true`.
FreshPuzzle generateFresh(
  int n,
  Set<String> played,
  int seed, {
  int maxTries = 30,
}) {
  final gen = PuzzleGenerator(Random(seed));
  late Puzzle p;
  for (var t = 0; t < maxTries; t++) {
    p = gen.generate(n);
    if (!played.contains(p.fingerprint)) {
      return FreshPuzzle(p, exhausted: false);
    }
  }
  return FreshPuzzle(p, exhausted: true);
}
