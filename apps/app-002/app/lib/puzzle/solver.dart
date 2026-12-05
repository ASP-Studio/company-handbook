import 'dart:math';
import 'dart:typed_data';

import 'rules.dart';

/// Result of a search for solutions.
class SolveResult {
  const SolveResult({
    required this.count,
    required this.exhausted,
    this.firstSolution,
  });

  /// Solutions found, never more than the limit asked for.
  final int count;

  /// True when the search covered every possibility (or stopped because the
  /// limit was reached). False when it gave up on the step budget, so
  /// [count] can not be trusted to be complete.
  final bool exhausted;

  final List<int>? firstSolution;
}

class _Budget {
  _Budget(this.steps);
  int steps;
  bool get spent => steps <= 0;
}

/// Backtracking solver with the usual logical shortcuts (pairs, gaps,
/// full counts). Used to build puzzles (it proves each one has exactly one
/// solution), to find hints, and in tests.
class BinarySolver {
  BinarySolver(this.n) : half = n ~/ 2;

  final int n;
  final int half;

  /// Counts solutions of [start], stopping at [limit]. When [rng] is given
  /// the guesses are made in random order (used to make new full grids).
  SolveResult solve(
    List<int> start, {
    int limit = 2,
    int stepBudget = 200000,
    Random? rng,
  }) {
    final budget = _Budget(stepBudget);
    final found = <List<int>>[];
    var aborted = false;

    void search(Uint8List g) {
      if (found.length >= limit) return;
      if (budget.spent) {
        aborted = true;
        return;
      }
      budget.steps--;
      if (!propagate(g)) return;
      final at = g.indexOf(kEmpty);
      if (at < 0) {
        if (isSolvedGrid(g, n)) found.add(List<int>.of(g));
        return;
      }
      final order = (rng != null && rng.nextBool())
          ? const [kDiamond, kCircle]
          : const [kCircle, kDiamond];
      for (final v in order) {
        final next = Uint8List.fromList(g);
        next[at] = v;
        search(next);
        if (found.length >= limit || aborted) return;
      }
    }

    search(Uint8List.fromList(start));
    return SolveResult(
      count: found.length,
      exhausted: !aborted || found.length >= limit,
      firstSolution: found.isEmpty ? null : found.first,
    );
  }

  /// Fills in every tile that the rules force, repeatedly. Returns false
  /// when the grid has become impossible. Works on [g] in place.
  bool propagate(Uint8List g) {
    var changed = true;
    while (changed) {
      changed = false;
      for (final row in [true, false]) {
        for (var line = 0; line < n; line++) {
          final r = _propagateLine(g, row, line);
          if (r < 0) return false;
          if (r > 0) changed = true;
        }
      }
      if (!changed && !_distinctOk(g)) return false;
    }
    return _distinctOk(g);
  }

  /// Rule 3 on finished lines only.
  bool _distinctOk(Uint8List g) {
    for (final row in [true, false]) {
      final seen = <String>{};
      for (var line = 0; line < n; line++) {
        var full = true;
        final codes = <int>[];
        for (var k = 0; k < n; k++) {
          final v = g[lineIndex(n, row, line, k)];
          if (v == kEmpty) {
            full = false;
            break;
          }
          codes.add(v);
        }
        if (full && !seen.add(codes.join())) return false;
      }
    }
    return true;
  }

  /// Returns -1 on a contradiction, otherwise the number of tiles set.
  int _propagateLine(Uint8List g, bool row, int line) {
    var set = 0;
    int at(int k) => lineIndex(n, row, line, k);

    bool put(int k, int v) {
      final i = at(k);
      if (g[i] == v) return true;
      if (g[i] != kEmpty) return false;
      g[i] = v;
      set++;
      return true;
    }

    // Rule 1: pairs and gaps.
    for (var k = 0; k + 1 < n; k++) {
      final a = g[at(k)];
      if (a == kEmpty) continue;
      final b = g[at(k + 1)];
      if (b == a) {
        if (k + 2 < n && g[at(k + 2)] == a) return -1;
        if (k + 2 < n && !put(k + 2, opposite(a))) return -1;
        if (k - 1 >= 0 && !put(k - 1, opposite(a))) return -1;
      }
      if (k + 2 < n && g[at(k + 2)] == a && b == kEmpty) {
        if (!put(k + 1, opposite(a))) return -1;
      }
    }
    // Rule 2: counts.
    var circles = 0;
    var diamonds = 0;
    for (var k = 0; k < n; k++) {
      final v = g[at(k)];
      if (v == kCircle) circles++;
      if (v == kDiamond) diamonds++;
    }
    if (circles > half || diamonds > half) return -1;
    if (circles == half && diamonds < half) {
      for (var k = 0; k < n; k++) {
        if (g[at(k)] == kEmpty && !put(k, kDiamond)) return -1;
      }
    } else if (diamonds == half && circles < half) {
      for (var k = 0; k < n; k++) {
        if (g[at(k)] == kEmpty && !put(k, kCircle)) return -1;
      }
    }
    return set;
  }
}
