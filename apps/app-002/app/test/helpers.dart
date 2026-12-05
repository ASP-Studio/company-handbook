import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:asp_app/app.dart';
import 'package:asp_app/core/check_ads.dart';
import 'package:asp_app/core/purchases.dart';
import 'package:asp_app/core/settings_store.dart';
import 'package:asp_app/puzzle/generator.dart';
import 'package:asp_app/puzzle/puzzle_store.dart';

/// Makes puzzles at once (no background thread), from a fixed seed, and
/// remembers what it was asked.
class FakePuzzleSource implements PuzzleSource {
  FakePuzzleSource([this.seed = 1]);

  int seed;
  final List<int> asked = [];
  bool forceExhausted = false;

  @override
  Future<FreshResult> next(int n, Set<String> played) async {
    asked.add(n);
    final r = generateFresh(n, played, seed++);
    return FreshResult(r.puzzle, exhausted: r.exhausted || forceExhausted);
  }
}

/// A stand-in for the rewarded ad: answers with whatever it is told to.
class FakeCheckAds implements CheckAds {
  FakeCheckAds([this.outcome = CheckAdOutcome.earned]);

  CheckAdOutcome outcome;
  int shown = 0;

  @override
  Future<CheckAdOutcome> showForCheck() async {
    shown++;
    return outcome;
  }
}

class TestApp {
  TestApp(this.app, this.puzzles, this.source, this.ads, this.settings);
  final AspApp app;
  final PuzzleStore puzzles;
  final FakePuzzleSource source;
  final FakeCheckAds ads;
  final SettingsStore settings;
}

/// Builds the whole app on top of fake saved data. Ads and Google Play
/// are never started in tests.
Future<TestApp> buildTestApp([
  Map<String, Object> saved = const {},
  int seed = 1,
]) async {
  SharedPreferences.setMockInitialValues(saved);
  final prefs = await SharedPreferences.getInstance();
  final settings = SettingsStore(prefs);
  final puzzles = PuzzleStore(prefs);
  final source = FakePuzzleSource(seed);
  final ads = FakeCheckAds();
  return TestApp(
    AspApp(
      settings: settings,
      purchases: PurchaseService(settings),
      puzzles: puzzles,
      source: source,
      checkAds: ads,
    ),
    puzzles,
    source,
    ads,
    settings,
  );
}

/// A second "start of the app" on the data the first one saved.
Future<TestApp> buildTestAppOn(TestApp previous, [int seed = 100]) async {
  final prefs = await SharedPreferences.getInstance();
  final settings = SettingsStore(prefs);
  final puzzles = PuzzleStore(prefs);
  final source = FakePuzzleSource(seed);
  final ads = FakeCheckAds();
  return TestApp(
    AspApp(
      settings: settings,
      purchases: PurchaseService(settings),
      puzzles: puzzles,
      source: source,
      checkAds: ads,
    ),
    puzzles,
    source,
    ads,
    settings,
  );
}

/// Taps Check and agrees to watch the ad.
Future<void> check(WidgetTester tester) async {
  await tester.tap(find.byKey(const Key('btn-check')));
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(const Key('confirm-yes')));
  await tester.pumpAndSettle();
}
