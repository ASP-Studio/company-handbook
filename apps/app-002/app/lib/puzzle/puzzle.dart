import 'rules.dart';

/// One puzzle: its size, the tiles given at the start, and the one and
/// only solution.
class Puzzle {
  Puzzle({required this.size, required this.givens, required this.solution})
    : assert(givens.length == size * size),
      assert(solution.length == size * size);

  final int size;

  /// Starting tiles; [kEmpty] where the player has to fill in.
  final List<int> givens;
  final List<int> solution;

  int get givenCount => givens.where((c) => c != kEmpty).length;

  /// Short code that stands for this puzzle (kept on the phone to avoid
  /// repeats). Two different puzzles practically never share one.
  String get fingerprint => fingerprintOf(size, givens);

  static String fingerprintOf(int size, List<int> givens) {
    final text = '$size:${encodeCells(givens)}';
    var a = 0x811C9DC5;
    var b = 0x9747B28C;
    for (final unit in text.codeUnits) {
      a = ((a ^ unit) * 0x01000193) & 0xFFFFFFFF;
      b = ((b ^ unit) * 0x01000193 + 0x7F4A7C15) & 0xFFFFFFFF;
    }
    return a.toRadixString(16).padLeft(8, '0') +
        b.toRadixString(16).padLeft(8, '0');
  }

  Map<String, Object> toJson() => {
    'n': size,
    'g': encodeCells(givens),
    's': encodeCells(solution),
  };

  static Puzzle? fromJson(Map<String, Object?> json) {
    final n = json['n'];
    final g = json['g'];
    final s = json['s'];
    if (n is! int || g is! String || s is! String) return null;
    if (!kGridSizes.contains(n) || g.length != n * n || s.length != n * n) {
      return null;
    }
    final givens = decodeCells(g);
    final solution = decodeCells(s);
    if (givens.any((c) => c < 0 || c > 2) ||
        solution.any((c) => c < 1 || c > 2) ||
        !isSolvedGrid(solution, n)) {
      return null;
    }
    for (var i = 0; i < givens.length; i++) {
      if (givens[i] != kEmpty && givens[i] != solution[i]) return null;
    }
    return Puzzle(size: n, givens: givens, solution: solution);
  }
}
