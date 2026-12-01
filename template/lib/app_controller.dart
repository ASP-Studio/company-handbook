import 'dart:async';

import 'package:flutter/material.dart';

import 'ads/ad_service.dart';
import 'app_config.dart';
import 'purchase/purchase_service.dart';
import 'storage/app_storage.dart';

/// App-wide state: theme, ad-free status, first-session flag, ad readiness.
class AppController extends ChangeNotifier {
  AppController({
    required this.config,
    required this.storage,
    required this.ads,
    required this.purchases,
  });

  final AppConfig config;
  final AppStorage storage;
  final AdService ads;
  final PurchaseService purchases;

  ThemeMode themeMode = ThemeMode.system;
  bool adFree = false;
  bool firstSession = false;
  bool adsReady = false;
  ProductInfo? product;
  String? message;
  bool _adsStarted = false;
  StreamSubscription<PurchaseUpdate>? _sub;

  /// True when the bottom banner slot may show an ad.
  bool get showBanner =>
      adsReady && shouldShowAds(adFree: adFree, firstSession: firstSession);

  Future<void> start() async {
    themeMode = storage.themeMode;
    adFree = config.adFreePurchaseEnabled && storage.adFree;
    firstSession = await storage.registerSessionStart() == 1;
    notifyListeners();

    if (config.adFreePurchaseEnabled) {
      _sub = purchases.updates.listen(_onPurchase);
      await purchases.init();
      // Re-check with the store at every start (also after a reinstall).
      unawaited(purchases.restore());
      unawaited(_loadProduct());
    }
    await _maybeStartAds();
  }

  Future<void> _loadProduct() async {
    product = await purchases.loadProduct();
    notifyListeners();
  }

  Future<void> _maybeStartAds() async {
    if (_adsStarted || !shouldShowAds(adFree: adFree, firstSession: firstSession)) {
      return;
    }
    _adsStarted = true;
    adsReady = await ads.prepare();
    notifyListeners();
  }

  Future<void> _onPurchase(PurchaseUpdate u) async {
    if (u.owned) {
      adFree = true;
      message = null;
      await storage.setAdFree(true);
    } else {
      message = u.error;
    }
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    themeMode = mode;
    notifyListeners();
    await storage.setThemeMode(mode);
  }

  Future<void> buyAdFree() async {
    message = null;
    await purchases.buy();
  }

  Future<void> restorePurchase() async {
    message = null;
    await purchases.restore();
  }

  @override
  void dispose() {
    _sub?.cancel();
    purchases.dispose();
    super.dispose();
  }
}
