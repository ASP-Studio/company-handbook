import 'package:flutter/material.dart';

/// Title bar with a settings button, the body, and a banner slot at the very
/// bottom. The banner sits below the body, so it never overlaps content.
class AppFrame extends StatelessWidget {
  const AppFrame({
    super.key,
    required this.title,
    required this.body,
    required this.onSettings,
    this.banner,
  });

  final String title;
  final Widget body;
  final VoidCallback onSettings;

  /// Shown below the body; collapses to nothing when null or empty.
  final Widget? banner;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: 'Settings',
            onPressed: onSettings,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(child: body),
          if (banner != null)
            SafeArea(
              top: false,
              child: Center(
                key: const Key('banner_slot'),
                child: banner,
              ),
            ),
        ],
      ),
    );
  }
}
