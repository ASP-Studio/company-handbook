import 'package:flutter/foundation.dart';

import 'puzzle.dart';
import 'rules.dart';

/// One change of tiles, kept so it can be undone and done again.
class _Move {
  _Move(this.changes);

  /// (tile index, value before, value after)
  final List<(int, int, int)> changes;
}

/// A puzzle being played: tiles, unlimited undo and redo, reset, and the check
/// for mistakes. No screen code in here.
class PuzzleGame extends ChangeNotifier {
  PuzzleGame(this.puzzle, {List<int>? cells})
    : cells = List<int>.of(cells ?? puzzle.givens) {
    solved = isSolvedGrid(this.cells, puzzle.size);
  }

  final Puzzle puzzle;
  final List<int> cells;

  final List<_Move> _undo = [];
  final List<_Move> _redo = [];

  /// Tiles the last check found wrong; cleared by the next change.
  Set<int> wrongTiles = {};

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

  Map<String, Object> toJson() => {
    'puzzle': puzzle.toJson(),
    'cells': encodeCells(cells),
  };

  /// Restores a saved game; null if the saved text is not usable.
  static PuzzleGame? fromJson(Map<String, Object?> json) {
    final p = json['puzzle'];
    final c = json['cells'];
    if (p is! Map<String, Object?> || c is! String) return null;
    final puzzle = Puzzle.fromJson(p);
    if (puzzle == null || c.length != puzzle.size * puzzle.size) return null;
    final cells = decodeCells(c);
    if (cells.any((v) => v < 0 || v > 2)) return null;
    for (var i = 0; i < cells.length; i++) {
      if (puzzle.givens[i] != kEmpty && cells[i] != puzzle.givens[i]) {
        return null;
      }
    }
    return PuzzleGame(puzzle, cells: cells);
  }
}
