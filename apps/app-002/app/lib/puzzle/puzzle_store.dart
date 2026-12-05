import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'game.dart';
import 'puzzle.dart';
import 'rules.dart';

/// Everything the puzzle part of the app keeps on the phone: the game in
/// progress, best times, the short codes of played puzzles, and whether the
/// stopwatch is shown. Nothing here ever leaves the phone.
class PuzzleStore {
  PuzzleStore(this._prefs);

  final SharedPreferences _prefs;

  static const _timerKey = 'eg.showTimer';
  static const _sizeKey = 'eg.size';
  static const _savedKey = 'eg.saved';
  static String _bestKey(int n) => 'eg.best.$n';
  static String _playedKey(int n) => 'eg.played.$n';

  /// Most codes kept per size. A 4 x 4 grid has far fewer puzzles than
  /// this; the larger sizes can never get near it.
  static const maxPlayedPerSize = 4000;

  bool get showTimer => _prefs.getBool(_timerKey) ?? true;
  Future<void> setShowTimer(bool v) => _prefs.setBool(_timerKey, v);

  int get lastSize {
    final n = _prefs.getInt(_sizeKey);
    return kGridSizes.contains(n) ? n! : 6;
  }

  Future<void> setLastSize(int n) => _prefs.setInt(_sizeKey, n);

  /// Best time in seconds for a size, or null if never solved.
  int? bestTime(int n) => _prefs.getInt(_bestKey(n));

  /// Records a finished puzzle. Returns true when it is a new best time.
  Future<bool> recordSolve(int n, int seconds) async {
    final best = bestTime(n);
    if (best != null && best <= seconds) return false;
    await _prefs.setInt(_bestKey(n), seconds);
    return true;
  }

  Set<String> played(int n) =>
      (_prefs.getStringList(_playedKey(n)) ?? const <String>[]).toSet();

  int playedCount(int n) =>
      (_prefs.getStringList(_playedKey(n)) ?? const <String>[]).length;

  /// Remembers a puzzle as played. Keeps the newest [maxPlayedPerSize].
  Future<void> markPlayed(int n, String fingerprint) async {
    final list = List<String>.of(
      _prefs.getStringList(_playedKey(n)) ?? const <String>[],
    );
    if (list.contains(fingerprint)) return;
    list.add(fingerprint);
    if (list.length > maxPlayedPerSize) {
      list.removeRange(0, list.length - maxPlayedPerSize);
    }
    await _prefs.setStringList(_playedKey(n), list);
  }

  /// Forgets the played puzzles of one size (all of them have been used).
  Future<void> clearPlayed(int n) => _prefs.remove(_playedKey(n));

  Future<void> saveGame(PuzzleGame game) =>
      _prefs.setString(_savedKey, jsonEncode(game.toJson()));

  Future<void> clearSavedGame() => _prefs.remove(_savedKey);

  /// The unfinished game from last time, or null.
  PuzzleGame? loadGame() {
    final text = _prefs.getString(_savedKey);
    if (text == null) return null;
    try {
      final json = jsonDecode(text);
      if (json is! Map<String, Object?>) return null;
      final game = PuzzleGame.fromJson(json);
      return (game == null || game.solved) ? null : game;
    } on FormatException {
      return null;
    }
  }
}

/// "02:41" for 161 seconds; "1:05:09" past an hour.
String formatTime(int seconds) {
  final h = seconds ~/ 3600;
  final m = (seconds % 3600) ~/ 60;
  final s = seconds % 60;
  String two(int v) => v.toString().padLeft(2, '0');
  return h > 0 ? '$h:${two(m)}:${two(s)}' : '${two(m)}:${two(s)}';
}

/// Makes a puzzle for the screen. The real one works off the UI thread.
abstract class PuzzleSource {
  /// A puzzle of [n] tiles per side that is not in [played].
  Future<FreshResult> next(int n, Set<String> played);
}

class FreshResult {
  const FreshResult(this.puzzle, {required this.exhausted});
  final Puzzle puzzle;
  final bool exhausted;
}
