import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:asp_app/app_config.dart';
import 'package:asp_app/core/purchases.dart';
import 'package:asp_app/core/settings_store.dart';

PurchaseDetails purchase(PurchaseStatus status, {String? id}) =>
    PurchaseDetails(
      productID: id ?? AppConfig.removeAdsProductId,
      verificationData: PurchaseVerificationData(
        localVerificationData: '',
        serverVerificationData: '',
        source: 'test',
      ),
      transactionDate: null,
      status: status,
    );

void main() {
  late SettingsStore settings;
  late PurchaseService service;

  setUp(() async {
    SharedPreferences.setMockInitialValues({'launchCount': 3});
    settings = SettingsStore(await SharedPreferences.getInstance());
    service = PurchaseService(settings);
  });

  test('a completed purchase turns ads off', () async {
    await service.handlePurchases([purchase(PurchaseStatus.purchased)]);
    expect(settings.adFree, isTrue);
    expect(settings.showAds, isFalse);
  });

  test('a restored purchase (after reinstalling) turns ads off', () async {
    await service.handlePurchases([purchase(PurchaseStatus.restored)]);
    expect(settings.adFree, isTrue);
  });

  test('a pending payment does not remove ads yet', () async {
    await service.handlePurchases([purchase(PurchaseStatus.pending)]);
    expect(service.pending, isTrue);
    expect(settings.adFree, isFalse);
  });

  test('a cancelled or failed purchase keeps ads', () async {
    await service.handlePurchases([purchase(PurchaseStatus.canceled)]);
    await service.handlePurchases([purchase(PurchaseStatus.error)]);
    expect(settings.adFree, isFalse);
    expect(service.lastError, isNotNull);
  });

  test('other products are ignored', () async {
    await service.handlePurchases([
      purchase(PurchaseStatus.purchased, id: 'other'),
    ]);
    expect(settings.adFree, isFalse);
  });
}
