import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../app_config.dart';

/// Short, plain summary inside the app, with a link to the full policy.
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Privacy')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text('In short', style: text.titleLarge),
          const SizedBox(height: 12),
          const Text(
            '• There are no accounts and no sign-in.\n'
            '• Your puzzle progress, best times and settings stay on this phone.\n'
            '• ${AppConfig.hasAds ? 'Ads are provided by Google AdMob: one banner, and an '
                      'optional video ad that you choose to watch to get a hint. '
                      'AdMob may use your device\'s advertising ID as described in the full policy.' : 'The app shows no ads.'}'
            '${AppConfig.hasRemoveAdsPurchase ? '\n• Purchases are handled by Google Play. We never see your payment details.' : ''}',
          ),
          const SizedBox(height: 24),
          FilledButton.tonalIcon(
            onPressed: () => launchUrl(
              Uri.parse(AppConfig.privacyPolicyUrl),
              mode: LaunchMode.externalApplication,
            ),
            icon: const Icon(Icons.open_in_new),
            label: const Text('Read the full privacy policy'),
          ),
        ],
      ),
    );
  }
}
