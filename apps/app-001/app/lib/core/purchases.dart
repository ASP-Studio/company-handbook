import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../app_config.dart';
import 'settings_store.dart';

/// The one-time "remove ads" purchase, through Google Play Billing.
class PurchaseService extends ChangeNotifier {
  PurchaseService(this._settings);

  final SettingsStore _settings;
  InAppPurchase? _iap;
  StreamSubscription<List<PurchaseDetails>>? _sub;

  /// The product as listed in Play Console, with its local price.
  ProductDetails? product;
  bool storeAvailable = false;
  bool pending = false;
  String? lastError;

  /// Connects to Google Play. Also restores an earlier purchase, so the
  /// ad-free option survives reinstalling the app.
  Future<void> start() async {
    if (!AppConfig.hasRemoveAdsPurchase) return;
    final iap = _iap = InAppPurchase.instance;
    storeAvailable = await iap.isAvailable();
    if (!storeAvailable) {
      notifyListeners();
      return;
    }
    _sub = iap.purchaseStream.listen(handlePurchases);
    final response = await iap.queryProductDetails({
      AppConfig.removeAdsProductId,
    });
    product = response.productDetails.isEmpty
        ? null
        : response.productDetails.first;
    notifyListeners();
    await iap.restorePurchases();
  }

  Future<void> buy() async {
    final p = product;
    if (_iap == null || p == null) return;
    lastError = null;
    await _iap!.buyNonConsumable(
      purchaseParam: PurchaseParam(productDetails: p),
    );
  }

  Future<void> restore() async => _iap?.restorePurchases();

  @visibleForTesting
  Future<void> handlePurchases(List<PurchaseDetails> purchases) async {
    for (final purchase in purchases) {
      if (purchase.productID != AppConfig.removeAdsProductId) continue;
      switch (purchase.status) {
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          pending = false;
          await _settings.setAdFree(true);
        case PurchaseStatus.pending:
          pending = true;
        case PurchaseStatus.error:
          pending = false;
          lastError =
              purchase.error?.message ?? 'The purchase did not go through.';
        case PurchaseStatus.canceled:
          pending = false;
      }
      if (purchase.pendingCompletePurchase) {
        await _iap?.completePurchase(purchase);
      }
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
