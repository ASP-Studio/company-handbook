# ASP Studio app template

Flutter 3.47.9, Material 3, Android only. Copy this folder to `apps/<app-id>/app/` and change only what is listed here.

## What to change for a new app

| What | Where |
| --- | --- |
| App name, accent colour, privacy URL, ad-free on/off, product id | `lib/app_config.dart` (`appConfig`) |
| Main screen | `lib/screens/home_screen.dart` (replace `_Hello`; keep `AppFrame` and `BannerSlot`) |
| App's own saved data | add keys to `lib/storage/app_storage.dart` |
| Package name | `applicationId` and `namespace` in `android/app/build.gradle.kts`, `package` folder and `package` line of `MainActivity.kt`, `name:` in `pubspec.yaml` (then fix imports). Format `com.aspstudio.<shortname>`; permanent once published |
| Launcher label | `android:label` in `android/app/src/main/AndroidManifest.xml` |
| Launcher icon | `android/app/src/main/res/mipmap-*/ic_launcher.png` |
| Version | `version:` in `pubspec.yaml` (Codemagic overrides the build number in release) |

Set `adFreePurchaseEnabled: false` for an ads-only app: no purchase code runs and Settings hides the whole section.

## Build-time values (never in files)

| Name | How | Default |
| --- | --- | --- |
| `ADMOB_APP_ID` | environment variable read by Gradle, goes into the manifest | Google test app id |
| `ADMOB_BANNER_ID` | `--dart-define=ADMOB_BANNER_ID=...` | Google test banner id |
| `CM_KEYSTORE_PATH`, `CM_KEYSTORE_PASSWORD`, `CM_KEY_ALIAS`, `CM_KEY_PASSWORD` | set by Codemagic from the code-signing reference | absent: debug signing |

`appConfig.usesTestAds` is true while the banner id is Google's test id. The `app-release` workflow refuses to build with test ads.

## How it works

- `AppController` (`lib/app_controller.dart`) is the only state: theme, ad-free flag, first-session flag, ad readiness.
- Ads: `shouldShowAds` (`lib/ads/ad_service.dart`) is the one rule: never in the first session, never when ad-free. In the first session the ads SDK and consent form are not even started. Later sessions run the Google UMP consent flow, then initialise ads. Banner collapses to nothing on any failure (offline, no fill). Settings shows "Ad privacy choices" where UMP requires it.
- Purchase: `PurchaseService` interface, `PlayPurchaseService` for Google Play. Non-consumable `remove_ads`. The result is stored locally; the store is asked to restore at every start. Limitation: a refund is not noticed while the local flag is set.
- `AppFrame`: title bar, settings button, body, banner below the body (never overlaps).
- Ads and billing sit behind `AdService` / `PurchaseService`; tests use the fakes in `test/fakes.dart`.
- `GoogleAdService` uses `getCurrentOrientationAnchoredAdaptiveBannerAdSize`, which the package marks deprecated (the replacement gives taller banners). Revisit if it is removed.

## Android

- `minSdk` 24 (Flutter default). `targetSdk` 36 (`maxOf(Flutter default, 36)`; Google Play requires API 36 for new apps and updates since 31 Aug 2026). `compileSdk` 36 (Flutter default).
- Permissions: INTERNET, ACCESS_NETWORK_STATE, BILLING. The ads library adds AD_ID (declare it in the Play data safety / ads forms).

## Tests and screenshots

`flutter test` runs unit tests (`logic_test.dart`), widget tests (`widget_test.dart`) and screenshot tests (`screenshot_test.dart`). The screenshot tests write PNGs (1080x1920) to `screenshots/`: main and settings, light and dark. They are generators, not pixel checks, so they never fail on rendering differences. Fonts for them are in `test/fonts/` (see its README for licences).

## Packages (versions pinned in `pubspec.yaml`)

| Package | Version | Licence |
| --- | --- | --- |
| google_mobile_ads | 9.2.0 | Apache-2.0 |
| in_app_purchase | 3.3.1 | BSD-3-Clause |
| shared_preferences | 2.5.6 | BSD-3-Clause |
| url_launcher | 6.3.3 | BSD-3-Clause |
| package_info_plus | 10.2.2 | BSD-3-Clause |
| flutter_lints (dev) | ^6.0.0 | BSD-3-Clause |

Each app records any package it adds in its own notes.

## Test ids

Google's public test ids are in `lib/app_config.dart` and `android/app/build.gradle.kts`. They are not secrets.
