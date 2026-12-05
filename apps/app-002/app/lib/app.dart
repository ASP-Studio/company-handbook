import 'package:material_ui/material_ui.dart';

import 'app_config.dart';
import 'core/check_ads.dart';
import 'core/purchases.dart';
import 'core/settings_store.dart';
import 'core/theme.dart';
import 'puzzle/puzzle_store.dart';
import 'screens/home_screen.dart';

class AspApp extends StatelessWidget {
  const AspApp({
    super.key,
    required this.settings,
    required this.purchases,
    required this.puzzles,
    required this.source,
    required this.checkAds,
  });

  final SettingsStore settings;
  final PurchaseService purchases;
  final PuzzleStore puzzles;
  final PuzzleSource source;
  final CheckAds checkAds;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) => MaterialApp(
        title: AppConfig.appName,
        debugShowCheckedModeBanner: false,
        theme: buildTheme(Brightness.light),
        darkTheme: buildTheme(Brightness.dark),
        themeMode: settings.themeMode,
        home: HomeScreen(
          settings: settings,
          purchases: purchases,
          puzzles: puzzles,
          source: source,
          checkAds: checkAds,
        ),
      ),
    );
  }
}
