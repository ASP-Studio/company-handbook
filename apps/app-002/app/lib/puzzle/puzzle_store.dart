import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'game.dart';
import 'puzzle.dart';
import 'rules.dart';

/// Everything the puzzle part of the app keeps on the phone: the game in
/// progress, the short codes of played
/// puzzles and the last grid size. Nothing here ever leaves the phone.
class PuzzleStore {
  PuzzleStore(this._prefs);

  final SharedPreferences _prefs;

  static const _sizeKey = 'eg.size';
  static const _savedKey = 'eg.saved';
  static String _playedKey(int n) => 'eg.played.$n';

  /// Most codes kept per size. A 4 x 4 grid has far fewer puzzles than
  /// this; the larger sizes can never get near it.
  static const maxPlayedPerSize = 4000;

  int get lastSize {
    final n = _prefs.getInt(_sizeKey);
    return kGridSizes.contains(n) ? n! : 6;
  }

  Future<void> setLastSize(int n) => _prefs.setInt(_sizeKey, n);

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
