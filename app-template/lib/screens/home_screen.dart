import 'package:material_ui/material_ui.dart';

import '../app_config.dart';
import '../core/ads.dart';
import '../core/purchases.dart';
import '../core/settings_store.dart';
import '../example/tally_store.dart';
import 'settings_screen.dart';

/// The main screen does the app's one job (house style).
/// The body below is the EXAMPLE feature; replace it for each app.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.settings,
    required this.purchases,
    required this.tally,
  });

  final SettingsStore settings;
  final PurchaseService purchases;
  final TallyStore tally;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late int _count = widget.tally.count;

  Future<void> _update(Future<int> Function() action) async {
    final value = await action();
    if (mounted) setState(() => _count = value);
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConfig.appName),
        actions: [
          IconButton(
            key: const Key('open-settings'),
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => SettingsScreen(
                  settings: widget.settings,
                  purchases: widget.purchases,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Count', style: text.titleMedium),
                const SizedBox(height: 8),
                Text(
                  '$_count',
                  key: const Key('tally-count'),
                  style: text.displayLarge,
                ),
                const SizedBox(height: 32),
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  alignment: WrapAlignment.center,
                  children: [
                    OutlinedButton.icon(
                      key: const Key('tally-minus'),
                      onPressed: () => _update(widget.tally.decrement),
                      icon: const Icon(Icons.remove),
                      label: const Text('Less'),
                    ),
                    FilledButton.icon(
                      key: const Key('tally-plus'),
                      onPressed: () => _update(widget.tally.increment),
                      icon: const Icon(Icons.add),
                      label: const Text('More'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () => _update(widget.tally.reset),
                  child: const Text('Reset'),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: ListenableBuilder(
        listenable: widget.settings,
        builder: (context, _) => widget.settings.showAds
            ? const BannerAdSlot()
            : const SizedBox.shrink(),
      ),
    );
  }
}
