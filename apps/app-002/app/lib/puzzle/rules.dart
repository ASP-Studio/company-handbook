/// Tile states. Stored as small whole numbers so a grid is a plain list.
const int kEmpty = 0;
const int kCircle = 1;
const int kDiamond = 2;

/// The grid sizes offered in the app (tiles per side).
const List<int> kGridSizes = [4, 6, 8, 10, 12];

/// The other tile.
int opposite(int v) => v == kCircle ? kDiamond : kCircle;

/// The three rules of the puzzle, for a grid of [n] x [n] tiles
/// (stored row by row in [cells]):
///  1. No more than two circles or two diamonds in a row, in any line.
///  2. Every row and every column has the same number of circles and
///     diamonds (n / 2 of each).
///  3. No two rows are the same, and no two columns are the same.
///
/// The functions below judge a grid that may be only partly filled in:
/// they report tiles that already break a rule.

/// Index of the [k]-th tile of line [line]: row [line] when [row] is true,
/// otherwise column [line].
int lineIndex(int n, bool row, int line, int k) =>
    row ? line * n + k : k * n + line;

List<int> lineOf(List<int> cells, int n, bool row, int line) => [
  for (var k = 0; k < n; k++) cells[lineIndex(n, row, line, k)],
];

bool _complete(List<int> line) => !line.contains(kEmpty);

bool _sameLine(List<int> a, List<int> b) {
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

/// Positions (0-based, within the grid) of every tile that takes part in a
/// broken rule. Empty when nothing is broken so far.
Set<int> brokenTiles(List<int> cells, int n) {
  final bad = <int>{};
  for (final row in [true, false]) {
    final lines = <List<int>>[
      for (var i = 0; i < n; i++) lineOf(cells, n, row, i),
    ];
    for (var i = 0; i < n; i++) {
      final line = lines[i];
      // Rule 1: three the same in a row.
      for (var k = 0; k + 2 < n; k++) {
        if (line[k] != kEmpty && line[k] == line[k + 1] && line[k] == line[k + 2]) {
          for (var j = k; j < k + 3; j++) {
            bad.add(lineIndex(n, row, i, j));
          }
        }
      }
      // Rule 2: too many of one kind.
      for (final v in [kCircle, kDiamond]) {
        final count = line.where((c) => c == v).length;
        if (count > n ~/ 2) {
          for (var k = 0; k < n; k++) {
            if (line[k] == v) bad.add(lineIndex(n, row, i, k));
          }
        }
      }
      // Rule 3: two finished lines that are the same.
      if (_complete(line)) {
        for (var j = i + 1; j < n; j++) {
          if (_complete(lines[j]) && _sameLine(line, lines[j])) {
            for (var k = 0; k < n; k++) {
              bad.add(lineIndex(n, row, i, k));
              bad.add(lineIndex(n, row, j, k));
            }
          }
        }
      }
    }
  }
  return bad;
}

/// True when every tile is filled in and no rule is broken.
bool isSolvedGrid(List<int> cells, int n) =>
    !cells.contains(kEmpty) && brokenTiles(cells, n).isEmpty;

/// Turns a grid into text (one digit per tile) and back; used for saving.
String encodeCells(List<int> cells) => cells.join();

List<int> decodeCells(String text) => [
  for (final unit in text.codeUnits) unit - 0x30,
];
