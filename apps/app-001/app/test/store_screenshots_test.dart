@Tags(['screenshots'])
library;

import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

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
      // Tests draw shadows as hard black outlines by default; store
      // pictures must show real soft shadows.
      debugDisableShadows = false;

      await tester.pumpWidget(
        await buildTestApp({'themeMode': mode, 'hasSpun': true}, 11),
      );
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('screenshots/1-main-$mode.png'),
      );

      await tester.tap(find.byKey(const Key('wheel')));
      await tester.pump();
      await tester.pump(const Duration(seconds: 6));
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('screenshots/2-result-$mode.png'),
      );

      await tester.tap(find.byKey(const Key('open-wheels')));
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('screenshots/3-my-wheels-$mode.png'),
      );
      debugDisableShadows = true;
    });
  }
}
