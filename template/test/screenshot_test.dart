// Renders the main and settings screens in light and dark at phone size and
// writes PNGs to ../screenshots/. These are screenshot GENERATORS, not
// pixel-regression tests: the comparator always passes and just saves the file
// (rendering differs slightly between Linux and macOS build machines).
import 'dart:io';

import 'package:asp_template/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fakes.dart';

class _SaveComparator extends LocalFileComparator {
  _SaveComparator(super.testFile);
  @override
  Future<bool> compare(Uint8List imageBytes, Uri golden) async {
    await update(golden, imageBytes);
    return true;
  }
}

/// Test fonts: Roboto (Apache-2.0) and Material Icons (see test/fonts/README.md), in test/fonts.
Future<void> loadFonts() async {
  Future<ByteData> read(String f) async =>
      ByteData.sublistView(File('test/fonts/$f').readAsBytesSync());
  final roboto = FontLoader('Roboto')
    ..addFont(read('Roboto-Regular.ttf'))
    ..addFont(read('Roboto-Medium.ttf'));
  final icons = FontLoader('MaterialIcons')
    ..addFont(read('MaterialIcons-Regular.otf'));
  await roboto.load();
  await icons.load();
}

void main() {
  setUpAll(() async {
    await loadFonts();
    final base = (goldenFileComparator as LocalFileComparator).basedir;
    goldenFileComparator = _SaveComparator(base.resolve('screenshot_test.dart'));
  });

  for (final dark in [false, true]) {
    final mode = dark ? 'dark' : 'light';
    for (final screen in ['main', 'settings']) {
      testWidgets('$screen screen, $mode', (tester) async {
        tester.view.physicalSize = const Size(1080, 1920);
        tester.view.devicePixelRatio = 2.625;
        addTearDown(tester.view.reset);
        tester.platformDispatcher.platformBrightnessTestValue =
            dark ? Brightness.dark : Brightness.light;
        addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

        // Store screenshots show the app without an ad.
        final c = await makeController();
        await tester.pumpWidget(App(controller: c));
        await tester.pumpAndSettle();
        if (screen == 'settings') {
          await tester.tap(find.byTooltip('Settings'));
          await tester.pumpAndSettle();
        }
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('../screenshots/${screen}_$mode.png'),
        );
      });
    }
  }
}
