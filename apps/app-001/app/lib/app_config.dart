import 'package:material_ui/material_ui.dart';

/// Everything that changes from one app to the next lives in this file
/// (plus the Android settings listed in the template README).
class AppConfig {
  AppConfig._();

  /// Name shown in the app bar and the About section.
  static const appName = 'Fair Spin';

  /// The app's single accent colour (house style: one accent per app).
  static const accentColor = Color(0xFFC2410C);

  /// Public privacy policy page for this app, on GitHub Pages.
  static const privacyPolicyUrl =
      'https://asp-studio.github.io/company-handbook/privacy/app-001.html';

  /// Google Play package id, used for the Rate and Share links.
  static const packageId = 'com.aspstudio.fairspin';

  /// Play Store page: opened in the Play app (market link) when possible,
  /// otherwise in the browser. Also the link in the share text.
  static const storeMarketUrl = 'market://details?id=$packageId';
  static const storeWebUrl =
      'https://play.google.com/store/apps/details?id=$packageId';

  /// Text offered in the Android share sheet.
  static const shareText =
      'Fair Spin: Wheel Picker \u2013 spin a wheel to decide. $storeWebUrl';

  /// Monetization switches, set from the Gate 1 + 2 decision.
  static const hasAds = true;
  static const hasRemoveAdsPurchase = false; // Director 2026-12-02: ads only for now

  /// Google Play product id of the one-time "remove ads" purchase.
  static const removeAdsProductId = 'remove_ads';

  /// Real AdMob banner unit id. Used only in release builds.
  /// Leave empty until the Director has created the ad unit in AdMob.
  static const releaseBannerAdUnitId = 'ca-app-pub-4379297573157239/2469185896';

  /// Google's public test banner unit id. Used in every non-release build.
  static const testBannerAdUnitId = 'ca-app-pub-3940256099942544/9214589741';
}
