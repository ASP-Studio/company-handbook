import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../app_config.dart';
import 'ads.dart';

/// What happened when the player asked for a hint.
enum HintAdOutcome {
  /// The ad was watched to the end: give the hint.
  earned,

  /// The ad closed before the reward: no hint.
  skipped,

  /// No ad could be loaded (no internet, no ad to show, ads not allowed).
  unavailable,
}

/// Shows one rewarded video ad for one hint. The screen only talks to this
/// interface, so tests can use a stand-in.
abstract class HintAds {
  Future<HintAdOutcome> showForHint();
}

/// The real thing, through Google AdMob.
class AdMobHintAds implements HintAds {
  static String get unitId => kReleaseMode
      ? AppConfig.releaseRewardedAdUnitId
      : AppConfig.testRewardedAdUnitId;

  @override
  Future<HintAdOutcome> showForHint() async {
    if (unitId.isEmpty) return HintAdOutcome.unavailable;
    try {
      // Starts the ad SDK (and Google's consent form where required) the
      // first time a hint is asked for, if it has not started yet.
      await AdsService.init().timeout(const Duration(seconds: 30));
      if (!AdsService.ready.value) return HintAdOutcome.unavailable;
    } on Object {
      return HintAdOutcome.unavailable;
    }

    final result = Completer<HintAdOutcome>();
    var earned = false;
    var loaded = false;
    // If nothing loads within 15 seconds, treat it as "no ad available".
    final giveUp = Timer(const Duration(seconds: 15), () {
      if (!loaded && !result.isCompleted) {
        result.complete(HintAdOutcome.unavailable);
      }
    });
    await RewardedAd.load(
      adUnitId: unitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          if (result.isCompleted) {
            ad.dispose();
            return;
          }
          loaded = true;
          ad.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              ad.dispose();
              if (!result.isCompleted) {
                result.complete(
                  earned ? HintAdOutcome.earned : HintAdOutcome.skipped,
                );
              }
            },
            onAdFailedToShowFullScreenContent: (ad, _) {
              ad.dispose();
              if (!result.isCompleted) {
                result.complete(HintAdOutcome.unavailable);
              }
            },
          );
          ad.show(onUserEarnedReward: (_, _) => earned = true);
        },
        onAdFailedToLoad: (_) {
          if (!result.isCompleted) result.complete(HintAdOutcome.unavailable);
        },
      ),
    );
    final outcome = await result.future.timeout(
      const Duration(minutes: 10),
      onTimeout: () => earned ? HintAdOutcome.earned : HintAdOutcome.skipped,
    );
    giveUp.cancel();
    return outcome;
  }
}
