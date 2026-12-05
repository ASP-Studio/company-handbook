import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:asp_app/puzzle/game.dart';
import 'package:asp_app/puzzle/generator.dart';
import 'package:asp_app/puzzle/puzzle_store.dart';

Future<PuzzleStore> fresh([Map<String, Object> saved = const {}]) async {
  SharedPreferences.setMockInitialValues(saved);
  return PuzzleStore(await SharedPreferences.getInstance());
}

void main() {
  test('best time: first solve counts, only faster times replace it', () async {
    final s = await fresh();
    expect(s.bestTime(8), isNull);
    expect(await s.recordSolve(8, 200), isTrue);
    expect(s.bestTime(8), 200);
    expect(await s.recordSolve(8, 250), isFalse);
    expect(await s.recordSolve(8, 200), isFalse);
    expect(s.bestTime(8), 200);
    expect(await s.recordSolve(8, 120), isTrue);
    expect(s.bestTime(8), 120);
  });

  test('best times are kept per size', () async {
    final s = await fresh();
    await s.recordSolve(4, 30);
    await s.recordSolve(12, 900);
    expect(s.bestTime(4), 30);
    expect(s.bestTime(12), 900);
    expect(s.bestTime(6), isNull);
  });

  test('best times are still there after closing and reopening the app',
      () async {
    final s = await fresh();
    await s.recordSolve(10, 333);
    final reopened = PuzzleStore(await SharedPreferences.getInstance());
    expect(reopened.bestTime(10), 333);
  });

  test('stopwatch setting and last size are kept', () async {
    final s = await fresh();
    expect(s.showTimer, isTrue);
    expect(s.lastSize, 6);
    await s.setShowTimer(false);
    await s.setLastSize(10);
    final reopened = PuzzleStore(await SharedPreferences.getInstance());
    expect(reopened.showTimer, isFalse);
    expect(reopened.lastSize, 10);
  });

  test('a nonsense saved size falls back to 6', () async {
    final s = await fresh({'eg.size': 7});
    expect(s.lastSize, 6);
  });

  test('played puzzles are remembered per size, without duplicates', () async {
    final s = await fresh();
    await s.markPlayed(6, 'aaaa');
    await s.markPlayed(6, 'aaaa');
    await s.markPlayed(6, 'bbbb');
    await s.markPlayed(8, 'cccc');
    expect(s.played(6), {'aaaa', 'bbbb'});
    expect(s.played(8), {'cccc'});
    expect(s.played(4), isEmpty);
    final reopened = PuzzleStore(await SharedPreferences.getInstance());
    expect(reopened.played(6), {'aaaa', 'bbbb'});
  });

  test('only the newest codes are kept, so the list stays small', () async {
    final s = await fresh();
    for (var i = 0; i < PuzzleStore.maxPlayedPerSize + 50; i++) {
      await s.markPlayed(4, 'p$i');
    }
    expect(s.playedCount(4), PuzzleStore.maxPlayedPerSize);
    expect(s.played(4).contains('p0'), isFalse);
    expect(s.played(4).contains('p${PuzzleStore.maxPlayedPerSize + 49}'),
        isTrue);
  });

  test('clearing one size leaves the others', () async {
    final s = await fresh();
    await s.markPlayed(4, 'a');
    await s.markPlayed(6, 'b');
    await s.clearPlayed(4);
    expect(s.played(4), isEmpty);
    expect(s.played(6), {'b'});
  });

  test('the game in progress is saved and restored', () async {
    final s = await fresh();
    expect(s.loadGame(), isNull);
    final g = PuzzleGame(
      PuzzleGenerator(Random(2)).generate(6),
      elapsedSeconds: 61,
    );
    final i = List.generate(36, (k) => k).firstWhere((k) => !g.isGiven(k));
    g.tap(i);
    await s.saveGame(g);
    final back = PuzzleStore(await SharedPreferences.getInstance()).loadGame()!;
    expect(back.cells, g.cells);
    expect(back.elapsedSeconds, 61);
    await s.clearSavedGame();
    expect(s.loadGame(), isNull);
  });

  test('a damaged saved game is ignored, not a crash', () async {
    final s = await fresh({'eg.saved': '{not json'});
    expect(s.loadGame(), isNull);
    final s2 = await fresh({'eg.saved': '[1,2]'});
    expect(s2.loadGame(), isNull);
  });

  test('times are shown as minutes and seconds', () {
    expect(formatTime(0), '00:00');
    expect(formatTime(161), '02:41');
    expect(formatTime(3599), '59:59');
    expect(formatTime(3909), '1:05:09');
  });
}
