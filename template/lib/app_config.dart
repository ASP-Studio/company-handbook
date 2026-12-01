import 'package:flutter/material.dart';

/// Google's public TEST ids. Safe to commit; they only ever show test ads.
const googleTestBannerId = 'ca-app-pub-3940256099942544/9214589741';
const googleTestAppId = 'ca-app-pub-3940256099942544~3347511713';

/// Everything an app changes is here (plus the Android bits listed in README.md).
class AppConfig {
  const AppConfig({
    required this.appName,
    required this.seedColor,
    required this.privacyPolicyUrl,
    required this.adFreePurchaseEnabled,
    this.adFreeProductId = 'remove_ads',
    this.bannerAdUnitId = const String.fromEnvironment(
      'ADMOB_BANNER_ID',
      defaultValue: googleTestBannerId,
    ),
  });

  final String appName;
  final Color seedColor;
  final String privacyPolicyUrl;

  /// false = the app is ads-only and the whole purchase feature is hidden.
  final bool adFreePurchaseEnabled;

  /// Non-consumable product id created in Play Console.
  final String adFreeProductId;

  /// Set with --dart-define=ADMOB_BANNER_ID=... for release builds.
  final String bannerAdUnitId;

  bool get usesTestAds => bannerAdUnitId == googleTestBannerId;
}

/// The template's own values. Replace for each app.
const appConfig = AppConfig(
  appName: 'ASP Template',
  seedColor: Color(0xFF2E7D6B),
  privacyPolicyUrl: 'https://example.invalid/privacy',
  adFreePurchaseEnabled: true,
);
