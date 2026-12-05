# Shared app template (for the Builder)

Every ASP Studio app starts as a copy of this folder. It already has the
parts that every app needs, so a new app only adds its own feature.

Technology: **Flutter** (Google's app toolkit), pinned to the version in
`codemagic.yaml`. Built and tested in Codemagic only; nothing is installed
on the Director's computer.

## What is already in it

| Part | Where | Notes |
| --- | --- | --- |
| Per-app settings | `lib/app_config.dart`, `android/gradle.properties` | The only files that change for a plain copy |
| Main screen | `lib/screens/home_screen.dart` | Holds the EXAMPLE tally counter; replace its body |
| Settings | `lib/screens/settings_screen.dart` | Theme, remove ads, restore purchase, privacy, version (house style) |
| Privacy screen | `lib/screens/privacy_screen.dart` | Short summary plus link to the full policy |
| Saved settings | `lib/core/settings_store.dart` | Theme, ad-free status, launch count |
| Ads | `lib/core/ads.dart` | Google AdMob banner at the bottom; Google's consent form where the law needs it; no ads on the first launch; test ads outside release builds |
| Remove-ads purchase | `lib/core/purchases.dart` | One-time Google Play purchase; restored automatically after reinstalling |
| Theme | `lib/core/theme.dart` | Material Design 3 from the one accent colour; light and dark |
| Tests | `test/` | Logic and screen tests; `store_screenshots_test.dart` makes the store pictures |
| Signing | `android/app/build.gradle.kts` | Uses the upload key from Codemagic; no key ever in the repository |

## Starting a new app

1. Copy this whole folder to `apps/<app-id>/app/`. Leave out `build/`,
   `.dart_tool/` and anything else ignored by `.gitignore`.
2. In `lib/app_config.dart`: app name, accent colour, privacy policy
   address, and the monetization switches from the Gate 1 + 2 decision
   (`hasAds`, `hasRemoveAdsPurchase`). For a **paid** app, set both to
   false; the price is set in Play Console.
3. In `android/gradle.properties`: set `asp.applicationId` to
   `com.aspstudio.<short-name>` (letters only, all lower case). It can
   never change after the first upload, so check it with the Coordinator.
4. In `android/app/src/main/AndroidManifest.xml`: set `android:label` to
   the app name.
5. Replace the app icon in `android/app/src/main/res/mipmap-*` with the
   approved icon from `apps/<app-id>/design/chosen/`.
6. Replace the EXAMPLE feature: `lib/example/`, the body of the main
   screen, `test/example_tally_test.dart`, and the steps in
   `test/app_flow_test.dart` and `test/store_screenshots_test.dart` that
   use it. The screen tests in `test/app_flow_test.dart` must open every
   screen of the app: they stand in for a phone run until the pre-launch
   report.
7. Copy the two commented app workflows at the bottom of
   `codemagic.yaml` and change `app-001` to the new app id.
8. Write the privacy policy at `docs/privacy/<app-id>.md` from
   `docs/privacy/template.md`, and point `privacyPolicyUrl` at it.

Do not change: `namespace` in `android/app/build.gradle.kts`, the
`com/aspstudio/app` folder of `MainActivity.kt`, the signing setup, or the
test-ad logic.

## Before the release build (stage 8, after Gate 3)

The Director creates the app and its banner ad unit in AdMob, using the
Release agent's guide. Then fill in:

- `asp.admobAppId` in `android/gradle.properties` (the AdMob **app** id,
  with a `~` in it)
- `releaseBannerAdUnitId` in `lib/app_config.dart` (the **ad unit** id,
  with a `/` in it)

These ids are public, not secrets. The release workflow refuses to build
if an app with ads still has them empty, so test ads can never reach
Google Play.

The ad-free purchase needs a one-time product in Play Console with the
id `remove_ads` (the value of `removeAdsProductId`).

## Version numbers

The version name (`1.0.0`) is in `pubspec.yaml`. The build number that
Google Play needs is set automatically by Codemagic on each release run.

## Libraries and licences

All from Google or the Flutter team, all under licences that allow
commercial use:

| Library | Use | Licence |
| --- | --- | --- |
| material_ui | Material Design widgets | BSD-3-Clause |
| google_mobile_ads | AdMob banner and consent form | Apache-2.0 |
| in_app_purchase | Google Play purchase | BSD-3-Clause |
| shared_preferences | Saving settings on the phone | BSD-3-Clause |
| package_info_plus | Version number in Settings | BSD-3-Clause |
| url_launcher | Opening the privacy policy page | BSD-3-Clause |

An app that adds a library records it in its own notes with its licence.

## Known limits

- The template has not yet run a full Android build in Codemagic; the
  first "Template: check" run in Phase 2 confirms it.
- The store screenshots show the Remove ads entry as "not available",
  because Google Play is not reachable in tests. The Builder may hide
  that entry in the screenshot test for each app.

---

# Even Grid (app-002): notes for the next stage

- Puzzle logic is in `lib/puzzle/` (rules, solver, generator, game, saved data); screens in `lib/screens/`; the grid and tiles in `lib/widgets/puzzle_grid.dart`. No screen code in the logic folder.
- Libraries: only the six from the template table above (no new ones). Licences unchanged, all allow commercial use.
- Test ad ids are Google's public ones (banner and rewarded). The real ids go in `asp.admobAppId` (android/gradle.properties), `releaseBannerAdUnitId` and `releaseRewardedAdUnitId` (lib/app_config.dart). The release workflow refuses to build while either unit id is empty.
- `hasRemoveAdsPurchase` is false: no purchase, no purchase text.
- Puzzles are made on a background thread (`lib/puzzle/puzzle_source.dart`); each is proved to have exactly one solution by a complete search.
