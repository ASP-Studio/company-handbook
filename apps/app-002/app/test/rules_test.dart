import 'package:flutter_test/flutter_test.dart';

import 'package:asp_app/puzzle/rules.dart';

List<int> grid(String rows) => [
  for (final c in rows.replaceAll(RegExp(r'\s'), '').split(''))
    c == '.' ? kEmpty : (c == 'o' ? kCircle : kDiamond),
];

void main() {
  test('a correct 4 x 4 grid is solved', () {
    final g = grid('''
      oodd
      dodo
      odod
      ddoo
    ''');
    expect(brokenTiles(g, 4), isEmpty);
    expect(isSolvedGrid(g, 4), isTrue);
  });

  test('three in a row are caught in a row and in a column', () {
    final inRow = grid('ooo. .... .... ....');
    expect(brokenTiles(inRow, 4), {0, 1, 2});
    final inColumn = grid('d... d... d... ....');
    expect(brokenTiles(inColumn, 4), {0, 4, 8});
  });

  test('two in a row are fine, and so is a gap', () {
    expect(brokenTiles(grid('oo.. d.d. .... ....'), 4), isEmpty);
  });

  test('too many of one kind in a line are caught, even with gaps', () {
    // Three circles in a row of four; no three side by side.
    final g = grid('oo.o .... .... ....');
    expect(brokenTiles(g, 4), {0, 1, 3});
  });

  test('two identical finished rows are caught, unfinished ones are not', () {
    final same = grid('''
      odod
      odod
      ....
      ....
    ''');
    final bad = brokenTiles(same, 4);
    expect(bad.containsAll([0, 1, 2, 3, 4, 5, 6, 7]), isTrue);
    final unfinished = grid('odo. odo. .... ....');
    expect(brokenTiles(unfinished, 4), isEmpty);
  });

  test('two identical finished columns are caught', () {
    final g = grid('''
      oodd
      ddoo
      oodd
      ddoo
    ''');
    // Rows 0 and 2 are the same.
    expect(isSolvedGrid(g, 4), isFalse);
  });

  test('a full grid with a broken rule is not solved', () {
    final g = grid('''
      oood
      dddo
      oodd
      ddoo
    ''');
    expect(isSolvedGrid(g, 4), isFalse);
  });

  test('an unfinished grid is not solved', () {
    expect(isSolvedGrid(grid('o... .... .... ....'), 4), isFalse);
  });

  test('encode and decode are each other\'s opposite', () {
    final g = grid('od.. .od. ..od d..o');
    expect(decodeCells(encodeCells(g)), g);
  });

  test('an empty grid of every size breaks nothing', () {
    for (final n in kGridSizes) {
      expect(brokenTiles(List<int>.filled(n * n, kEmpty), n), isEmpty);
    }
  });
}
