import 'dart:math';

import 'package:flutter_test/flutter_test.dart';

import 'package:asp_app/wheel/spinner.dart';

/// Counts how often each slice wins and checks every slice is within
/// 6 standard deviations of its fair share (a binomial check).
void expectFair(int slices, int spins, Random random) {
  final wins = List.filled(slices, 0);
  for (var i = 0; i < spins; i++) {
    wins[Spinner.pickWinner(slices, random)]++;
  }
  final p = 1 / slices;
  final expected = spins * p;
  final sigma = sqrt(spins * p * (1 - p));
  for (var i = 0; i < slices; i++) {
    expect(
      (wins[i] - expected).abs(),
      lessThan(6 * sigma),
      reason: 'slice $i of $slices won ${wins[i]} times, expected ~$expected',
    );
  }
}

void main() {
  group('fair random pick', () {
    for (final n in [2, 3, 5, 7, 12, 24]) {
      test('$n choices: every choice wins about equally often', () {
        expectFair(n, 60000, Random(2024 + n));
      });
    }

    test('real secure random generator is fair too', () {
      expectFair(6, 30000, Random.secure());
    });

    test('winner is always a valid index', () {
      final r = Random(1);
      for (var i = 0; i < 5000; i++) {
        final w = Spinner.pickWinner(5, r);
        expect(w, inInclusiveRange(0, 4));
      }
    });

    test('one choice always wins, zero choices is an error', () {
      expect(Spinner.pickWinner(1, Random(3)), 0);
      expect(() => Spinner.pickWinner(0, Random(3)), throwsArgumentError);
    });
  });

  group('the slice under the pointer is the announced winner', () {
    test('indexAtPointer on an unturned wheel', () {
      expect(Spinner.indexAtPointer(0, 4), 0);
      // Turning clockwise by one slice brings the previous slice to the top.
      expect(Spinner.indexAtPointer(Spinner.fullTurn / 4, 4), 3);
      expect(Spinner.indexAtPointer(-Spinner.fullTurn / 4, 4), 1);
    });

    test('final rotation always stops on the winner, in every layout', () {
      final r = Random(99);
      for (var count = 2; count <= 24; count++) {
        for (var winner = 0; winner < count; winner++) {
          final current = r.nextDouble() * 100;
          final end = Spinner.finalRotation(
            currentRotation: current,
            count: count,
            winner: winner,
            random: r,
          );
          expect(
            Spinner.indexAtPointer(end, count),
            winner,
            reason: '$count slices, winner $winner',
          );
        }
      }
    });

    test('the wheel stops well inside the slice, never on an edge', () {
      final r = Random(5);
      for (var i = 0; i < 2000; i++) {
        final count = 2 + r.nextInt(23);
        final winner = r.nextInt(count);
        final end = Spinner.finalRotation(
          currentRotation: r.nextDouble() * 50,
          count: count,
          winner: winner,
          random: r,
        );
        final slice = Spinner.fullTurn / count;
        final under =
            ((-end) % Spinner.fullTurn + Spinner.fullTurn) % Spinner.fullTurn;
        final inside = (under - winner * slice) / slice;
        expect(inside, inInclusiveRange(0.1, 0.9));
      }
    });

    test('the wheel always turns forward at least four full turns', () {
      final r = Random(8);
      for (var i = 0; i < 500; i++) {
        final current = r.nextDouble() * 200;
        final end = Spinner.finalRotation(
          currentRotation: current,
          count: 6,
          winner: r.nextInt(6),
          random: r,
        );
        expect(end - current, greaterThanOrEqualTo(4 * Spinner.fullTurn));
        expect(end - current, lessThan(6 * Spinner.fullTurn));
      }
    });
  });
}
