import 'package:asp_template/ads/ad_service.dart';
import 'package:asp_template/app_config.dart';
import 'package:asp_template/storage/app_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fakes.dart';

void main() {
  group('config', () {
    test('defaults to Google test ads and the remove_ads product', () {
      expect(testConfig.bannerAdUnitId, googleTestBannerId);
      expect(testConfig.usesTestAds, isTrue);
      expect(testConfig.adFreeProductId, 'remove_ads');
    });
  });

  group('storage', () {
    test('theme mode defaults to system and is saved', () async {
      SharedPreferences.setMockInitialValues({});
      final s = await AppStorage.open();
      expect(s.themeMode, ThemeMode.system);
      await s.setThemeMode(ThemeMode.dark);
      expect((await AppStorage.open()).themeMode, ThemeMode.dark);
    });

    test('unknown stored theme falls back to system', () async {
      SharedPreferences.setMockInitialValues({'theme_mode': 'nonsense'});
      expect((await AppStorage.open()).themeMode, ThemeMode.system);
    });

    test('session counter counts from 1', () async {
      SharedPreferences.setMockInitialValues({});
      final s = await AppStorage.open();
      expect(await s.registerSessionStart(), 1);
      expect(await s.registerSessionStart(), 2);
    });

    test('ad-free flag is remembered', () async {
      SharedPreferences.setMockInitialValues({});
      final s = await AppStorage.open();
      expect(s.adFree, isFalse);
      await s.setAdFree(true);
      expect(s.adFree, isTrue);
    });
  });

  group('ad visibility rules', () {
    test('never in first session', () {
      expect(shouldShowAds(adFree: false, firstSession: true), isFalse);
    });
    test('shown after first session', () {
      expect(shouldShowAds(adFree: false, firstSession: false), isTrue);
    });
    test('never when ad-free', () {
      expect(shouldShowAds(adFree: true, firstSession: false), isFalse);
      expect(shouldShowAds(adFree: true, firstSession: true), isFalse);
    });
  });

  group('controller', () {
    test('first launch: no banner, ads not even started', () async {
      final ads = FakeAdService();
      final c = await makeController(ads: ads);
      expect(c.firstSession, isTrue);
      expect(c.showBanner, isFalse);
      expect(ads.prepareCalls, 0);
    });

    test('second launch: ads prepared and banner allowed', () async {
      final ads = FakeAdService();
      final c = await makeController(prefs: {'sessions_started': 1}, ads: ads);
      expect(c.firstSession, isFalse);
      expect(ads.prepareCalls, 1);
      expect(c.showBanner, isTrue);
    });

    test('consent refused or offline: no banner, no crash', () async {
      final c = await makeController(
          prefs: {'sessions_started': 1}, ads: FakeAdService(canRequest: false));
      expect(c.showBanner, isFalse);
    });

    test('remembered ad-free: no ads at all', () async {
      final ads = FakeAdService();
      final c = await makeController(
          prefs: {'sessions_started': 3, 'ad_free': true}, ads: ads);
      expect(c.adFree, isTrue);
      expect(c.showBanner, isFalse);
      expect(ads.prepareCalls, 0);
    });

    test('purchase removes banner at once and is remembered', () async {
      final c = await makeController(prefs: {'sessions_started': 1});
      expect(c.showBanner, isTrue);
      await c.buyAdFree();
      await Future<void>.delayed(Duration.zero);
      expect(c.adFree, isTrue);
      expect(c.showBanner, isFalse);
      expect(c.storage.adFree, isTrue);
    });

    test('restore at start re-grants ad-free (reinstall)', () async {
      final p = FakePurchaseService(ownedOnRestore: true);
      final c =
          await makeController(prefs: {'sessions_started': 1}, purchases: p);
      await Future<void>.delayed(Duration.zero);
      expect(p.restoreCalls, 1);
      expect(c.adFree, isTrue);
      expect(c.showBanner, isFalse);
    });

    test('purchase feature off: ignores a stored flag, never touches billing',
        () async {
      final p = FakePurchaseService();
      final c = await makeController(
        prefs: {'sessions_started': 1, 'ad_free': true},
        config: const AppConfig(
          appName: 'Ads only',
          seedColor: Colors.teal,
          privacyPolicyUrl: 'https://example.invalid',
          adFreePurchaseEnabled: false,
        ),
        purchases: p,
      );
      expect(c.adFree, isFalse);
      expect(p.restoreCalls, 0);
      expect(c.showBanner, isTrue);
    });

    test('theme choice is saved', () async {
      final c = await makeController();
      await c.setThemeMode(ThemeMode.light);
      expect(c.storage.themeMode, ThemeMode.light);
    });
  });
}
