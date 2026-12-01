import 'package:material_ui/material_ui.dart';

/// Everything that changes from one app to the next lives in this file
/// (plus the Android settings listed in the template README).
class AppConfig {
  AppConfig._();

  /// Name shown in the app bar and the About section.
  static const appName = 'ASP Template';

  /// The app's single accent colour (house style: one accent per app).
  static const accentColor = Color(0xFF3F6CB4);

  /// Public privacy policy page for this app, on GitHub Pages.
  static const privacyPolicyUrl =
      'https://asp-studio.github.io/company-handbook/privacy/template.html';

  /// Monetization switches, set from the Gate 1 + 2 decision.
  static const hasAds = true;
  static const hasRemoveAdsPurchase = true;

  /// Google Play product id of the one-time "remove ads" purchase.
  static const removeAdsProductId = 'remove_ads';

  /// Real AdMob banner unit id. Used only in release builds.
  /// Leave empty until the Director has created the ad unit in AdMob.
  static const releaseBannerAdUnitId = '';

  /// Google's public test banner unit id. Used in every non-release build.
  static const testBannerAdUnitId = 'ca-app-pub-3940256099942544/9214589741';
}
