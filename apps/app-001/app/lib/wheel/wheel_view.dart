import 'dart:math';

import 'package:material_ui/material_ui.dart';

import 'palette.dart';
import 'spinner.dart';

/// The wheel itself. Tap it (or the TAP button in the middle) to spin.
class WheelView extends StatefulWidget {
  const WheelView({
    super.key,
    required this.choices,
    required this.random,
    required this.onResult,
    required this.onBlocked,
    this.onSpinStart,
    this.nudge = false,
  });

  final List<String> choices;
  final Random random;

  /// Called with the winning index when the wheel has stopped.
  final void Function(int index) onResult;

  /// Called when the user taps but there are fewer than two choices.
  final VoidCallback onBlocked;
  final VoidCallback? onSpinStart;

  /// Gently pulses the TAP button a few times (first launch only).
  final bool nudge;

  @override
  State<WheelView> createState() => WheelViewState();
}

class WheelViewState extends State<WheelView> with TickerProviderStateMixin {
  late final AnimationController _spin = AnimationController(vsync: this);
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
  );

  double _rotation = 0;
  double _from = 0;
  double _to = 0;
  int _winner = 0;

  bool get spinning => _spin.isAnimating;

  @override
  void initState() {
    super.initState();
    _spin.addListener(() {
      final t = Curves.easeOutQuart.transform(_spin.value);
      setState(() => _rotation = _from + (_to - _from) * t);
    });
    _spin.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() => _rotation = _to);
        widget.onResult(_winner);
      }
    });
    if (widget.nudge) _pulse.repeat(reverse: true, count: 6);
  }

  @override
  void dispose() {
    _spin.dispose();
    _pulse.dispose();
    super.dispose();
  }

  /// Starts a spin. Returns false if it could not start.
  bool start() {
    if (spinning) return false;
    final count = widget.choices.length;
    if (count < 2) {
      widget.onBlocked();
      return false;
    }
    _pulse.stop();
    _winner = Spinner.pickWinner(count, widget.random);
    _from = _rotation;
    _to = Spinner.finalRotation(
      currentRotation: _from,
      count: count,
      winner: _winner,
      random: widget.random,
    );
    final reduce = MediaQuery.of(context).disableAnimations;
    _spin.duration = reduce
        ? const Duration(milliseconds: 500)
        : const Duration(milliseconds: 4200);
    widget.onSpinStart?.call();
    _spin.forward(from: 0);
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final ring = WheelPalette.ring(brightness);
    return Semantics(
      button: true,
      label: 'Spin the wheel',
      child: GestureDetector(
        key: const Key('wheel'),
        behavior: HitTestBehavior.opaque,
        onTap: start,
        child: AspectRatio(
          aspectRatio: 1,
          child: LayoutBuilder(
            builder: (context, box) {
              final size = box.biggest.shortestSide;
              return Stack(
                alignment: Alignment.center,
                children: [
                  Positioned.fill(
                    child: ExcludeSemantics(
                      child: CustomPaint(
                        painter: _WheelPainter(
                          choices: widget.choices,
                          rotation: _rotation,
                          brightness: brightness,
                          ring: ring,
                          emptyColor: theme.colorScheme.surfaceContainerHighest,
                          emptyTextColor: theme.colorScheme.onSurfaceVariant,
                          font: theme.textTheme.bodyLarge ?? const TextStyle(),
                        ),
                      ),
                    ),
                  ),
                  ScaleTransition(
                    scale: Tween(begin: 1.0, end: 1.12).animate(
                      CurvedAnimation(parent: _pulse, curve: Curves.easeInOut),
                    ),
                    child: Container(
                      width: size * 0.26,
                      height: size * 0.26,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: theme.colorScheme.surface,
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x33000000),
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Text(
                        'TAP',
                        style: TextStyle(
                          color: ring,
                          fontWeight: FontWeight.w800,
                          fontSize: size * 0.07,
                        ),
                      ),
                    ),
                  ),
                  // The pointer stays still at the top while the wheel turns.
                  Positioned(
                    top: 0,
                    child: CustomPaint(
                      size: Size(size * 0.09, size * 0.1),
                      painter: _PointerPainter(
                        theme.brightness == Brightness.dark
                            ? const Color(0xFFF8EAE2)
                            : const Color(0xFF3A2218),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _PointerPainter extends CustomPainter {
  _PointerPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
    canvas.drawCircle(
      Offset(size.width / 2, 0),
      size.width * 0.28,
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(_PointerPainter old) => old.color != color;
}

class _WheelPainter extends CustomPainter {
  _WheelPainter({
    required this.choices,
    required this.rotation,
    required this.brightness,
    required this.ring,
    required this.emptyColor,
    required this.emptyTextColor,
    required this.font,
  });

  final List<String> choices;
  final double rotation;
  final Brightness brightness;
  final Color ring;
  final Color emptyColor;
  final Color emptyTextColor;
  final TextStyle font;

  @override
  void paint(Canvas canvas, Size size) {
    final radius = size.shortestSide / 2 - 4;
    final center = size.center(Offset.zero);
    final rim = radius * 0.06;
    final inner = radius - rim;
    final count = choices.length;

    if (count == 0) {
      canvas.drawCircle(center, inner, Paint()..color = emptyColor);
    }

    final slice = Spinner.fullTurn / count.clamp(1, 1000);
    for (var i = 0; i < count; i++) {
      // Screen angle: 0 is to the right, so the top is -pi/2.
      final start = -pi / 2 + rotation + i * slice;
      final color = WheelPalette.sliceColor(i, count, brightness);
      final rect = Rect.fromCircle(center: center, radius: inner);
      canvas.drawArc(rect, start, slice, true, Paint()..color = color);
      if (count > 1) {
        canvas.drawLine(
          center,
          center + Offset(cos(start), sin(start)) * inner,
          Paint()
            ..color = ring
            ..strokeWidth = 1.5,
        );
      }
    }

    canvas.drawCircle(
      center,
      radius - rim / 2,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = rim
        ..color = ring,
    );

    if (count == 0) {
      _label(
        canvas,
        center + Offset(0, inner * 0.55),
        'Add choices below',
        emptyTextColor,
        inner * 0.09,
        inner * 1.2,
      );
      return;
    }

    final fontSize =
        inner * 0.13 * (count <= 8 ? 1.0 : (8 / count).clamp(0.5, 1.0));
    for (var i = 0; i < count; i++) {
      final mid = -pi / 2 + rotation + (i + 0.5) * slice;
      final color = WheelPalette.sliceColor(i, count, brightness);
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(mid);
      var x = inner * 0.62;
      if (cos(mid) < 0) {
        // Left half: flip so the words are never upside down.
        canvas.rotate(pi);
        x = -x;
      }
      _label(
        canvas,
        Offset(x, 0),
        choices[i],
        WheelPalette.textOn(color),
        fontSize,
        inner * 0.5,
        bold: true,
      );
      canvas.restore();
    }
  }

  void _label(
    Canvas canvas,
    Offset at,
    String text,
    Color color,
    double fontSize,
    double maxWidth, {
    bool bold = false,
  }) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: font.copyWith(
          color: color,
          fontSize: fontSize,
          fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
      textDirection: TextDirection.ltr,
      maxLines: 1,
      ellipsis: '…',
    )..layout(maxWidth: maxWidth);
    tp.paint(canvas, at - Offset(tp.width / 2, tp.height / 2));
  }

  @override
  bool shouldRepaint(_WheelPainter old) =>
      old.rotation != rotation ||
      old.brightness != brightness ||
      old.choices != choices;
}
