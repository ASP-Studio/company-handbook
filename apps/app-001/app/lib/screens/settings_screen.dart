import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../app_config.dart';
import '../core/ads.dart';
import '../core/purchases.dart';
import '../core/settings_store.dart';
import 'privacy_screen.dart';

/// Opens the Play Store page / the share sheet. Replaceable in tests.
class StoreLinks {
  const StoreLinks();

  /// Tries the Play app first, then the web page.
  Future<void> rate() async {
    try {
      if (await launchUrl(
        Uri.parse(AppConfig.storeMarketUrl),
        mode: LaunchMode.externalApplication,
      )) {
        return;
      }
    } catch (_) {
      // Fall through to the web page.
    }
    try {
      await launchUrl(
        Uri.parse(AppConfig.storeWebUrl),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      // Nothing can open it; stay quiet.
    }
  }

  Future<void> share() =>
      SharePlus.instance.share(ShareParams(text: AppConfig.shareText));
}

/// House style settings: theme, the ad-free purchase, privacy, version.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.settings,
    required this.purchases,
    this.links = const StoreLinks(),
  });

  final SettingsStore settings;
  final PurchaseService purchases;
  final StoreLinks links;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListenableBuilder(
        listenable: Listenable.merge([settings, purchases]),
        builder: (context, _) => ListView(
          children: [
            const _Heading('Appearance'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SegmentedButton<ThemeMode>(
                key: const Key('theme-picker'),
                segments: const [
                  ButtonSegment(value: ThemeMode.system, label: Text('System')),
                  ButtonSegment(value: ThemeMode.light, label: Text('Light')),
                  ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
                ],
                selected: {settings.themeMode},
                onSelectionChanged: (s) => settings.setThemeMode(s.first),
              ),
            ),
            if (AppConfig.hasAds && AppConfig.hasRemoveAdsPurchase) ...[
              const _Heading('Ads'),
              _RemoveAdsTile(settings: settings, purchases: purchases),
              if (!settings.adFree)
                ListTile(
                  leading: const Icon(Icons.restore),
                  title: const Text('Restore purchase'),
                  onTap: purchases.restore,
                ),
            ],
            const _Heading('Support'),
            ListTile(
              key: const Key('rate-app'),
              leading: const Icon(Icons.star_outline),
              title: const Text('Rate this app'),
              onTap: links.rate,
            ),
            ListTile(
              key: const Key('share-app'),
              leading: const Icon(Icons.share_outlined),
              title: const Text('Share this app'),
              onTap: links.share,
            ),
            const _Heading('Privacy'),
            ListTile(
              key: const Key('open-privacy'),
              leading: const Icon(Icons.privacy_tip_outlined),
              title: const Text('Privacy policy'),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const PrivacyScreen()),
              ),
            ),
            FutureBuilder<bool>(
              future: AdsService.privacyOptionsRequired(),
              builder: (context, snap) => snap.data == true
                  ? const ListTile(
                      leading: Icon(Icons.tune),
                      title: Text('Privacy choices for ads'),
                      onTap: AdsService.showPrivacyOptions,
                    )
                  : const SizedBox.shrink(),
            ),
            const _Heading('About'),
            FutureBuilder<PackageInfo>(
              future: PackageInfo.fromPlatform(),
              builder: (context, snap) => ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text(AppConfig.appName),
                subtitle: Text(
                  snap.hasData
                      ? 'Version ${snap.data!.version} · ASP Studio'
                      : 'ASP Studio',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RemoveAdsTile extends StatelessWidget {
  const _RemoveAdsTile({required this.settings, required this.purchases});

  final SettingsStore settings;
  final PurchaseService purchases;

  @override
  Widget build(BuildContext context) {
    if (settings.adFree) {
      return const ListTile(
        leading: Icon(Icons.check_circle_outline),
        title: Text('Ads removed'),
        subtitle: Text('Thank you for your support.'),
      );
    }
    final product = purchases.product;
    final String subtitle;
    if (purchases.pending) {
      subtitle = 'Waiting for Google Play to confirm the payment…';
    } else if (purchases.lastError != null) {
      subtitle = purchases.lastError!;
    } else if (product == null) {
      subtitle =
          'Not available right now. Check your connection to Google Play.';
    } else {
      subtitle = 'One-time purchase: ${product.price}';
    }
    return ListTile(
      key: const Key('remove-ads'),
      leading: const Icon(Icons.block),
      title: const Text('Remove ads'),
      subtitle: Text(subtitle),
      enabled: product != null && !purchases.pending,
      onTap: purchases.buy,
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleSmall
            ?.copyWith(color: Theme.of(context).colorScheme.primary),
      ),
    );
  }
}
