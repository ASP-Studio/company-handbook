import 'package:flutter/material.dart';

import '../app_controller.dart';

/// The bottom ad strip. Empty unless the rules allow an ad and ads are ready.
class BannerSlot extends StatelessWidget {
  const BannerSlot({super.key, required this.controller});
  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        if (!controller.showBanner) return const SizedBox.shrink();
        return controller.ads.buildBanner(controller.config.bannerAdUnitId);
      },
    );
  }
}
