import 'package:flutter/material.dart';

import 'ads/google_ad_service.dart';
import 'app.dart';
import 'app_config.dart';
import 'app_controller.dart';
import 'purchase/play_purchase_service.dart';
import 'storage/app_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final controller = AppController(
    config: appConfig,
    storage: await AppStorage.open(),
    ads: GoogleAdService(),
    purchases: PlayPurchaseService(appConfig.adFreeProductId),
  );
  await controller.start();
  runApp(App(controller: controller));
}
