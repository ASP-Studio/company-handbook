import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../core/theme.dart';
import '../puzzle/game.dart';
import '../puzzle/rules.dart';

/// The grid of tiles. A circle on teal and a diamond on sand: the shape,
/// not just the colour, tells the two apart. Given tiles have a dark frame;
/// tiles marked wrong by "Check" have a red frame and a cross.
class PuzzleGrid extends StatelessWidget {
  const PuzzleGrid({super.key, required this.game});

  final PuzzleGame game;

  static String describe(int value) => switch (value) {
    kCircle => 'circle',
    kDiamond => 'diamond',
    _ => 'empty',
  };

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<TileColors>()!;
    final n = game.size;
    return ListenableBuilder(
      listenable: game,
      builder: (context, _) => AspectRatio(
        aspectRatio: 1,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colors.board,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Column(
              children: [
                for (var r = 0; r < n; r++)
                  Expanded(
                    child: Row(
                      children: [
                        for (var c = 0; c < n; c++)
                          Expanded(child: _tile(colors, r * n + c, r, c)),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _tile(TileColors colors, int i, int r, int c) {
    final value = game.cells[i];
    final given = game.isGiven(i);
    final wrong = game.wrongTiles.contains(i);
    final label =
        'Row ${r + 1}, column ${c + 1}, ${describe(value)}'
        '${given ? ', fixed' : ''}${wrong ? ', wrong' : ''}';
    return Semantics(
      label: label,
      button: !given,
      child: ExcludeSemantics(
        child: GestureDetector(
          key: Key('tile-$i'),
          behavior: HitTestBehavior.opaque,
          onTap: () => game.tap(i),
          child: Padding(
            padding: const EdgeInsets.all(1),
            child: CustomPaint(
              painter: _TilePainter(
                colors: colors,
                value: value,
                given: given,
                wrong: wrong,
                hint: game.hintTile == i,
              ),
              child: const SizedBox.expand(),
            ),
          ),
        ),
      ),
    );
  }
}

class _TilePainter extends CustomPainter {
  _TilePainter({
    required this.colors,
    required this.value,
    required this.given,
    required this.wrong,
    required this.hint,
  });

  final TileColors colors;
  final int value;
  final bool given;
  final bool wrong;
  final bool hint;

  @override
  void paint(Canvas canvas, Size size) {
    final s = min(size.width, size.height);
    final box = Rect.fromLTWH(
      (size.width - s) / 2,
      (size.height - s) / 2,
      s,
      s,
    );
    final tile = roundedRect(box, s * 0.13);
    final fill = switch (value) {
      kCircle => colors.circleFill,
      kDiamond => colors.diamondFill,
      _ => colors.emptyFill,
    };
    canvas.drawRRect(tile, Paint()..color = fill);
    if (value == kEmpty) {
      canvas.drawRRect(
        tile,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..color = colors.emptyBorder,
      );
    }
    final mid = box.center;
    if (value == kCircle) {
      canvas.drawCircle(mid, s * 0.27, Paint()..color = colors.circleMark);
    } else if (value == kDiamond) {
      final r = s * 0.31;
      final path = Path()
        ..moveTo(mid.dx, mid.dy - r)
        ..lineTo(mid.dx + r, mid.dy)
        ..lineTo(mid.dx, mid.dy + r)
        ..lineTo(mid.dx - r, mid.dy)
        ..close();
      canvas.drawPath(path, Paint()..color = colors.diamondMark);
    }
    void frame(Color color, double width, double inset) {
      canvas.drawRRect(
        roundedRect(box.deflate(inset), s * 0.13),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = width
          ..color = color,
      );
    }

    if (given) frame(colors.givenFrame, max(1.4, s * 0.045), s * 0.02);
    if (hint) frame(colors.hintRing, max(2.4, s * 0.08), s * 0.04);
    if (wrong) {
      frame(colors.wrong, max(2.2, s * 0.08), s * 0.04);
      final cross = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = max(1.8, s * 0.07)
        ..strokeCap = StrokeCap.round
        ..color = colors.wrong;
      final d = s * 0.3;
      // A light backing so the cross shows on any tile colour.
      final backing = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = cross.strokeWidth + 2.5
        ..strokeCap = StrokeCap.round
        ..color = colors.emptyFill;
      for (final p in [backing, cross]) {
        canvas.drawLine(
          Offset(mid.dx - d, mid.dy - d),
          Offset(mid.dx + d, mid.dy + d),
          p,
        );
        canvas.drawLine(
          Offset(mid.dx + d, mid.dy - d),
          Offset(mid.dx - d, mid.dy + d),
          p,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_TilePainter old) =>
      old.value != value ||
      old.given != given ||
      old.wrong != wrong ||
      old.hint != hint ||
      old.colors.dark != colors.dark;
}

RRect roundedRect(Rect r, double radius) => RRect.fromRectXY(r, radius, radius);
