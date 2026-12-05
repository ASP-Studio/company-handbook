@Tags(['screenshots'])
library;

import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:asp_app/puzzle/generator.dart';
import 'package:asp_app/puzzle/rules.dart';

import 'helpers.dart';

/// Makes the phone-size store screenshots, in light and dark mode.
/// Run with:  flutter test --tags screenshots --update-goldens
/// Pictures land in test/screenshots/ (1080 x 1920 pixels).
Future<void> loadRealFonts() async {
  final fonts =
      '${Platform.environment['FLUTTER_ROOT']}'
      '/bin/cache/artifacts/material_fonts';
  Future<void> load(String family, List<String> files) async {
    final loader = FontLoader(family);
    for (final f in files) {
      final bytes = File('$fonts/$f').readAsBytesSync();
      loader.addFont(Future.value(ByteData.sublistView(bytes)));
    }
    await loader.load();
  }

  await load('Roboto', [
    'Roboto-Regular.ttf',
    'Roboto-Medium.ttf',
    'Roboto-Bold.ttf',
  ]);
  await load('MaterialIcons', ['MaterialIcons-Regular.otf']);
}

void main() {
  setUpAll(loadRealFonts);

  for (final dark in [false, true]) {
    final mode = dark ? 'dark' : 'light';

    testWidgets('store screenshots, $mode', (tester) async {
      tester.view.physicalSize = const Size(1080, 1920);
      tester.view.devicePixelRatio = 2.625;
      addTearDown(tester.view.reset);
      addTearDown(() async => tester.pumpWidget(const SizedBox()));

      // An 8 x 8 puzzle, about half filled in, one tile wrong.
      final t = await buildTestApp({'themeMode': mode, 'eg.size': 8});
      await tester.pumpWidget(t.app);
      await tester.pumpAndSettle();
      final p = generateFresh(8, {}, 1).puzzle;
      var filled = 0;
      for (var i = 0; i < 64; i++) {
        if (p.givens[i] != kEmpty || filled >= 14) continue;
        for (var k = 0; k < p.solution[i]; k++) {
          await tester.tap(find.byKey(Key('tile-$i')));
          await tester.pump();
        }
        filled++;
      }
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('screenshots/1-main-$mode.png'),
      );

      // Put one wrong tile down and check.
      final free = [
        for (var i = 0; i < 64; i++)
          if (p.givens[i] == kEmpty) i,
      ];
      final wrong = free.firstWhere(
        (i) => t.puzzles.loadGame()!.cells[i] == kEmpty,
      );
      final taps = p.solution[wrong] == kCircle ? 2 : 1;
      for (var k = 0; k < taps; k++) {
        await tester.tap(find.byKey(Key('tile-$wrong')));
        await tester.pump();
      }
      await check(tester);
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('screenshots/2-check-$mode.png'),
      );

      await tester.tap(find.byKey(const Key('open-rules')));
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('screenshots/4-rules-$mode.png'),
      );
      await tester.pageBack();
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('open-settings')));
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('screenshots/3-settings-$mode.png'),
      );
    });
  }
}
