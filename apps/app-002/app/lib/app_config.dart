import 'package:material_ui/material_ui.dart';

/// Everything that changes from one app to the next lives in this file
/// (plus the Android settings listed in the template README).
class AppConfig {
  AppConfig._();

  /// Name shown in the app bar and the About section.
  static const appName = 'Even Grid';

  /// The app's single accent colour (house style: one accent per app).
  /// Design option A, Calm Teal.
  static const accentColor = Color(0xFF1F7A74);

  /// Public privacy policy page for this app, on GitHub Pages.
  static const privacyPolicyUrl =
      'https://asp-studio.github.io/company-handbook/privacy/app-002.html';

  /// Monetization switches, set from the Gate 1 + 2 decision.
  /// Free with a banner and a rewarded ad for Check; no purchases.
  static const hasAds = true;
  static const hasRemoveAdsPurchase = false;

  /// Google Play product id of the one-time "remove ads" purchase.
  /// Not used while [hasRemoveAdsPurchase] is false.
  static const removeAdsProductId = 'remove_ads';

  /// Real AdMob banner unit id. Used only in release builds.
  /// Leave empty until the Director has created the ad unit in AdMob.
  static const releaseBannerAdUnitId = 'ca-app-pub-4379297573157239/8357387493';

  /// Real AdMob rewarded ("watch an ad to check") unit id. Used only in
  /// release builds. Leave empty until the Director has created the unit.
  static const releaseRewardedAdUnitId = 'ca-app-pub-4379297573157239/2586186063';

  /// Google's public test banner unit id. Used in every non-release build.
  static const testBannerAdUnitId = 'ca-app-pub-3940256099942544/9214589741';

  /// Google's public test rewarded unit id. Used in every non-release build.
  static const testRewardedAdUnitId = 'ca-app-pub-3940256099942544/5224354917';
}
