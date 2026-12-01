import 'package:flutter/material.dart';

import '../app_controller.dart';
import '../widgets/app_frame.dart';
import '../widgets/banner_slot.dart';
import 'settings_screen.dart';

/// PLACEHOLDER main screen. Each app replaces the body with its own job.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.controller});
  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return AppFrame(
      title: controller.config.appName,
      onSettings: () => Navigator.of(context).push(MaterialPageRoute<void>(
        builder: (_) => SettingsScreen(controller: controller),
      )),
      banner: BannerSlot(controller: controller),
      body: const _Hello(),
    );
  }
}

class _Hello extends StatelessWidget {
  const _Hello();

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Align(
        alignment: Alignment.topCenter,
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Hello', style: text.headlineLarge),
                const SizedBox(height: 8),
                Text(
                  'This card is the template placeholder.',
                  style: text.bodyLarge,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
