import 'dart:math';

import 'package:flutter_test/flutter_test.dart';

import 'package:asp_app/puzzle/generator.dart';

void main() {
  test('no puzzle is handed out twice over a long run (4 x 4)', () {
    final played = <String>{};
    for (var seed = 1; seed <= 1500; seed++) {
      final r = generateFresh(4, played, seed);
      expect(r.exhausted, isFalse, reason: 'seed $seed');
      expect(
        played.add(r.puzzle.fingerprint),
        isTrue,
        reason: 'repeat at seed $seed',
      );
    }
  });

  test('when every try is already played, the size counts as used up', () {
    // The generator is steady: the same seed gives the same first puzzles.
    final gen = PuzzleGenerator(Random(5));
    final played = {for (var i = 0; i < 6; i++) gen.generate(6).fingerprint};
    final r = generateFresh(6, played, 5, maxTries: 6);
    expect(r.exhausted, isTrue);
    expect(played.contains(r.puzzle.fingerprint), isTrue);
    // With one try fewer than played puzzles it still finds nothing new.
    final fresh = generateFresh(6, played, 6, maxTries: 6);
    expect(fresh.exhausted, isFalse);
  });

  test('after the list is cleared, puzzles are handed out again', () {
    final played = <String>{};
    final first = generateFresh(4, played, 1, maxTries: 25);
    played.add(first.puzzle.fingerprint);
    // Everything the generator can make with this seed is "played".
    final again = generateFresh(4, played, 1, maxTries: 1);
    expect(again.exhausted, isTrue);
    played.clear();
    final afterClear = generateFresh(4, played, 1, maxTries: 1);
    expect(afterClear.exhausted, isFalse);
    expect(afterClear.puzzle.fingerprint, first.puzzle.fingerprint);
  });

  test('bigger sizes do not repeat within a long run', () {
    for (final n in [6, 8]) {
      final played = <String>{};
      for (var seed = 0; seed < 60; seed++) {
        final r = generateFresh(n, played, seed);
        expect(r.exhausted, isFalse);
        expect(played.add(r.puzzle.fingerprint), isTrue);
      }
    }
  });
}
