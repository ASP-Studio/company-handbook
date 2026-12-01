import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../app_controller.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key, required this.controller});
  final AppController controller;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late final Future<PackageInfo> _info = PackageInfo.fromPlatform();
  late final Future<bool> _privacyOptions = widget.controller.ads
      .privacyOptionsRequired();

  AppController get c => widget.controller;

  Future<void> _openPrivacy() async {
    final ok = await launchUrl(
      Uri.parse(c.config.privacyPolicyUrl),
      mode: LaunchMode.externalApplication,
    ).catchError((_) => false);
    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open the link.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListenableBuilder(
        listenable: c,
        builder: (context, _) => ListView(
          children: [
            _section(context, 'Theme'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SegmentedButton<ThemeMode>(
                segments: const [
                  ButtonSegment(value: ThemeMode.system, label: Text('System')),
                  ButtonSegment(value: ThemeMode.light, label: Text('Light')),
                  ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
                ],
                selected: {c.themeMode},
                onSelectionChanged: (s) => c.setThemeMode(s.first),
              ),
            ),
            if (c.config.adFreePurchaseEnabled) ..._adFreeSection(context),
            const Divider(height: 32),
            ListTile(
              leading: const Icon(Icons.privacy_tip_outlined),
              title: const Text('Privacy policy'),
              onTap: _openPrivacy,
            ),
            FutureBuilder<bool>(
              future: _privacyOptions,
              builder: (context, snap) => snap.data == true
                  ? ListTile(
                      leading: const Icon(Icons.tune),
                      title: const Text('Ad privacy choices'),
                      onTap: c.ads.showPrivacyOptions,
                    )
                  : const SizedBox.shrink(),
            ),
            ListTile(
              leading: const Icon(Icons.description_outlined),
              title: const Text('Open-source licences'),
              onTap: () => showLicensePage(
                context: context,
                applicationName: c.config.appName,
              ),
            ),
            FutureBuilder<PackageInfo>(
              future: _info,
              builder: (context, snap) => ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text('Version'),
                subtitle: Text(snap.hasData
                    ? '${snap.data!.version} (${snap.data!.buildNumber})'
                    : ''),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _section(BuildContext context, String text) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Text(text, style: Theme.of(context).textTheme.titleSmall),
      );

  List<Widget> _adFreeSection(BuildContext context) {
    final price = c.product?.price;
    return [
      _section(context, 'Ads'),
      if (c.adFree)
        const ListTile(
          leading: Icon(Icons.check_circle_outline),
          title: Text('Ads removed'),
          subtitle: Text('Thank you for your support.'),
        )
      else ...[
        ListTile(
          leading: const Icon(Icons.block),
          title: const Text('Remove ads'),
          subtitle: Text(price == null
              ? 'One-time purchase. Price not available right now.'
              : 'One-time purchase, $price'),
          trailing: FilledButton(
            onPressed: price == null ? null : c.buyAdFree,
            child: Text(price ?? 'Buy'),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.restore),
          title: const Text('Restore purchase'),
          onTap: c.restorePurchase,
        ),
      ],
      if (c.message != null)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(c.message!,
              style: TextStyle(color: Theme.of(context).colorScheme.error)),
        ),
    ];
  }
}
