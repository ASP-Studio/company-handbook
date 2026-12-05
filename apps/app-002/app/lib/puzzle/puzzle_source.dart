import 'dart:isolate';
import 'dart:math';

import 'generator.dart';
import 'puzzle_store.dart';

/// Builds puzzles on a background thread (an isolate), so the screen never
/// freezes, even for 12 x 12.
class IsolatePuzzleSource implements PuzzleSource {
  IsolatePuzzleSource({Random? random}) : _random = random ?? Random.secure();

  final Random _random;

  @override
  Future<FreshResult> next(int n, Set<String> played) {
    final seed = _random.nextInt(1 << 30);
    final copy = Set<String>.of(played);
    return Isolate.run(() {
      final r = generateFresh(n, copy, seed);
      return FreshResult(r.puzzle, exhausted: r.exhausted);
    });
  }
}
