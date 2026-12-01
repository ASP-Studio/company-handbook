import 'package:flutter/material.dart';

import 'app_controller.dart';
import 'screens/home_screen.dart';

ThemeData buildTheme(Color seed, Brightness brightness) => ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: brightness),
    );

class App extends StatelessWidget {
  const App({super.key, required this.controller});
  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) => MaterialApp(
        title: controller.config.appName,
        debugShowCheckedModeBanner: false,
        theme: buildTheme(controller.config.seedColor, Brightness.light),
        darkTheme: buildTheme(controller.config.seedColor, Brightness.dark),
        themeMode: controller.themeMode,
        home: HomeScreen(controller: controller),
      ),
    );
  }
}
