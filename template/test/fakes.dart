import 'dart:async';

import 'package:asp_template/ads/ad_service.dart';
import 'package:asp_template/app_config.dart';
import 'package:asp_template/app_controller.dart';
import 'package:asp_template/purchase/purchase_service.dart';
import 'package:asp_template/storage/app_storage.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakeAdService implements AdService {
  FakeAdService({this.canRequest = true, this.privacyRequired = false});
  final bool canRequest;
  final bool privacyRequired;
  int prepareCalls = 0;

  @override
  Future<bool> prepare() async {
    prepareCalls++;
    return canRequest;
  }

  @override
  Widget buildBanner(String adUnitId) =>
      const SizedBox(key: Key('fake_banner'), height: 50, width: 320);

  @override
  Future<bool> privacyOptionsRequired() async => privacyRequired;

  @override
  Future<void> showPrivacyOptions() async {}
}

class FakePurchaseService implements PurchaseService {
  FakePurchaseService({this.price = r'$2.99', this.ownedOnRestore = false});
  final String? price;
  final bool ownedOnRestore;
  final _c = StreamController<PurchaseUpdate>.broadcast();
  int restoreCalls = 0;
  int buyCalls = 0;

  @override
  Stream<PurchaseUpdate> get updates => _c.stream;
  @override
  Future<void> init() async {}
  @override
  Future<ProductInfo?> loadProduct() async =>
      price == null ? null : ProductInfo(price: price!);
  @override
  Future<void> buy() async {
    buyCalls++;
    _c.add(const PurchaseUpdate.owned());
  }

  @override
  Future<void> restore() async {
    restoreCalls++;
    if (ownedOnRestore) _c.add(const PurchaseUpdate.owned());
  }

  @override
  void dispose() => _c.close();
}

const testConfig = AppConfig(
  appName: 'Test App',
  seedColor: Color(0xFF2E7D6B),
  privacyPolicyUrl: 'https://example.invalid/privacy',
  adFreePurchaseEnabled: true,
);

Future<AppController> makeController({
  Map<String, Object> prefs = const {},
  AppConfig config = testConfig,
  FakeAdService? ads,
  FakePurchaseService? purchases,
  bool start = true,
}) async {
  SharedPreferences.setMockInitialValues(prefs);
  final c = AppController(
    config: config,
    storage: AppStorage(await SharedPreferences.getInstance()),
    ads: ads ?? FakeAdService(),
    purchases: purchases ?? FakePurchaseService(),
  );
  if (start) await c.start();
  return c;
}
