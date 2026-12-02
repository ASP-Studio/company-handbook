import 'dart:math';

/// The maths of a fair spin. No drawing in here, so it is easy to test.
///
/// Angles are in radians, clockwise. Slice 0 starts at the top (the
/// pointer) when the wheel has not turned.
class Spinner {
  Spinner._();

  static const fullTurn = 2 * pi;

  /// Every choice has exactly the same chance: the winner is drawn first,
  /// uniformly, and the wheel is then animated to stop on it.
  static int pickWinner(int count, Random random) {
    if (count < 1) throw ArgumentError.value(count, 'count', 'must be >= 1');
    return random.nextInt(count);
  }

  /// Which slice is under the pointer (top) when the wheel has turned by
  /// [rotation] radians clockwise.
  static int indexAtPointer(double rotation, int count) {
    final slice = fullTurn / count;
    final underPointer = ((-rotation) % fullTurn + fullTurn) % fullTurn;
    return min(count - 1, (underPointer / slice).floor());
  }

  /// The final rotation that stops [winner] under the pointer, after at
  /// least [minTurns] extra full turns. The stop point inside the slice is
  /// random but kept away from the slice edges, so the answer is never
  /// ambiguous on screen.
  static double finalRotation({
    required double currentRotation,
    required int count,
    required int winner,
    required Random random,
    int minTurns = 4,
  }) {
    final slice = fullTurn / count;
    final inside = 0.12 + random.nextDouble() * 0.76; // 12%..88% of the slice
    final needed =
        ((-(winner + inside) * slice) % fullTurn + fullTurn) % fullTurn;
    var target = (currentRotation / fullTurn).floor() * fullTurn + needed;
    while (target < currentRotation + minTurns * fullTurn) {
      target += fullTurn;
    }
    return target;
  }
}
