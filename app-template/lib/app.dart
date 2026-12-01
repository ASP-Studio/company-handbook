import 'package:material_ui/material_ui.dart';

import 'app_config.dart';
import 'core/purchases.dart';
import 'core/settings_store.dart';
import 'core/theme.dart';
import 'example/tally_store.dart';
import 'screens/home_screen.dart';

class AspApp extends StatelessWidget {
  const AspApp({
    super.key,
    required this.settings,
    required this.purchases,
    required this.tally,
  });

  final SettingsStore settings;
  final PurchaseService purchases;
  final TallyStore tally;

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
          tally: tally,
        ),
      ),
    );
  }
}
