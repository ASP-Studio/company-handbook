import 'package:flutter/widgets.dart';

/// The one rule for showing ads: never in the very first session, never when ad-free.
bool shouldShowAds({required bool adFree, required bool firstSession}) =>
    !adFree && !firstSession;

/// Ads behind an interface so tests can use a fake.
abstract class AdService {
  /// Runs the consent flow, then starts the ads SDK.
  /// Returns true if ads may be requested. Never throws.
  Future<bool> prepare();

  /// A banner for the bottom slot. Collapses to nothing if no ad is available.
  Widget buildBanner(String adUnitId);

  /// True if the user must be able to reopen the privacy choices (EU/UK).
  Future<bool> privacyOptionsRequired();
  Future<void> showPrivacyOptions();
}
