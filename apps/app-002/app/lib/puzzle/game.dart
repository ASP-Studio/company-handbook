import 'package:flutter/foundation.dart';

import 'puzzle.dart';
import 'rules.dart';
import 'solver.dart';

/// One change of tiles, kept so it can be undone and done again.
class _Move {
  _Move(this.changes);

  /// (tile index, value before, value after)
  final List<(int, int, int)> changes;
}

/// What a hint did.
class HintResult {
  const HintResult(this.index, this.value);
  final int index;
  final int value;
}

/// A puzzle being played: tiles, unlimited undo and redo, reset, the check
/// for mistakes, hints and the stopwatch. No screen code in here.
class PuzzleGame extends ChangeNotifier {
  PuzzleGame(this.puzzle, {List<int>? cells, this.elapsedSeconds = 0})
    : cells = List<int>.of(cells ?? puzzle.givens) {
    solved = isSolvedGrid(this.cells, puzzle.size);
  }

  final Puzzle puzzle;
  final List<int> cells;
  int elapsedSeconds;

  final List<_Move> _undo = [];
  final List<_Move> _redo = [];

  /// Tiles the last check found wrong; cleared by the next change.
  Set<int> wrongTiles = {};

  /// Tile filled in by the last hint (shown with a ring); cleared by the
  /// next change.
  int? hintTile;

  bool solved = false;

  int get size => puzzle.size;
  bool get canUndo => _undo.isNotEmpty && !solved;
  bool get canRedo => _redo.isNotEmpty && !solved;
  bool isGiven(int i) => puzzle.givens[i] != kEmpty;

  /// True when the player has changed anything (a new puzzle would lose
  /// some work).
  bool get hasProgress {
    for (var i = 0; i < cells.length; i++) {
      if (cells[i] != puzzle.givens[i]) return true;
    }
    return false;
  }

  /// Next state when tapping: empty, circle, diamond, empty ...
  static int nextValue(int v) => v == kEmpty
      ? kCircle
      : v == kCircle
      ? kDiamond
      : kEmpty;

  /// Tap on a tile. Given tiles and a solved puzzle do not change.
  void tap(int i) {
    if (solved || isGiven(i)) return;
    _apply(_Move([(i, cells[i], nextValue(cells[i]))]));
  }

  void _apply(_Move move) {
    for (final (i, _, to) in move.changes) {
      cells[i] = to;
    }
    _undo.add(move);
    _redo.clear();
    _afterChange();
  }

  void _afterChange() {
    wrongTiles = {};
    hintTile = null;
    solved = isSolvedGrid(cells, size);
    notifyListeners();
  }

  void undo() {
    if (!canUndo) return;
    final move = _undo.removeLast();
    for (final (i, from, _) in move.changes) {
      cells[i] = from;
    }
    _redo.add(move);
    _afterChange();
  }

  void redo() {
    if (!canRedo) return;
    final move = _redo.removeLast();
    for (final (i, _, to) in move.changes) {
      cells[i] = to;
    }
    _undo.add(move);
    _afterChange();
  }

  /// Back to the starting tiles. Counts as one move, so it can be undone.
  /// The stopwatch keeps running.
  void reset() {
    if (solved) return;
    final changes = <(int, int, int)>[
      for (var i = 0; i < cells.length; i++)
        if (cells[i] != puzzle.givens[i]) (i, cells[i], puzzle.givens[i]),
    ];
    if (changes.isEmpty) return;
    _apply(_Move(changes));
  }

  /// Marks every filled tile that differs from the solution. Returns how
  /// many there are. Does not change the tiles.
  int check() {
    wrongTiles = {
      for (var i = 0; i < cells.length; i++)
        if (cells[i] != kEmpty && cells[i] != puzzle.solution[i]) i,
    };
    notifyListeners();
    return wrongTiles.length;
  }

  /// Gives one hint: a tile and the value it must have. Picks an empty tile
  /// that the rules force from what is on the board; otherwise any empty
  /// tile; otherwise corrects a wrong tile. Counts as one move.
  HintResult? giveHint() {
    if (solved) return null;
    final pick = _pickHintTile();
    if (pick == null) return null;
    final value = puzzle.solution[pick];
    _apply(_Move([(pick, cells[pick], value)]));
    hintTile = pick;
    notifyListeners();
    return HintResult(pick, value);
  }

  int? _pickHintTile() {
    final empties = [
      for (var i = 0; i < cells.length; i++)
        if (cells[i] == kEmpty) i,
    ];
    if (empties.isEmpty) {
      for (var i = 0; i < cells.length; i++) {
        if (cells[i] != puzzle.solution[i]) return i;
      }
      return null;
    }
    final onTrack = [
      for (var i = 0; i < cells.length; i++)
        if (cells[i] != kEmpty && cells[i] != puzzle.solution[i]) i,
    ].isEmpty;
    if (onTrack) {
      // Tiles forced by the rules are the natural next move.
      final g = Uint8List.fromList(cells);
      if (BinarySolver(size).propagate(g)) {
        for (final i in empties) {
          if (g[i] != kEmpty) return i;
        }
      }
    }
    return empties.first;
  }

  /// One second of play. The screen calls this while the puzzle is on show.
  void tick() {
    if (solved) return;
    elapsedSeconds++;
    notifyListeners();
  }

  Map<String, Object> toJson() => {
    'puzzle': puzzle.toJson(),
    'cells': encodeCells(cells),
    'elapsed': elapsedSeconds,
  };

  /// Restores a saved game; null if the saved text is not usable.
  static PuzzleGame? fromJson(Map<String, Object?> json) {
    final p = json['puzzle'];
    final c = json['cells'];
    final e = json['elapsed'];
    if (p is! Map<String, Object?> || c is! String || e is! int) return null;
    final puzzle = Puzzle.fromJson(p);
    if (puzzle == null || c.length != puzzle.size * puzzle.size) return null;
    final cells = decodeCells(c);
    if (cells.any((v) => v < 0 || v > 2)) return null;
    for (var i = 0; i < cells.length; i++) {
      if (puzzle.givens[i] != kEmpty && cells[i] != puzzle.givens[i]) {
        return null;
      }
    }
    return PuzzleGame(puzzle, cells: cells, elapsedSeconds: e < 0 ? 0 : e);
  }
}
