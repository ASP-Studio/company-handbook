import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../core/ads.dart';
import '../core/purchases.dart';
import '../core/settings_store.dart';
import '../wheel/palette.dart';
import '../wheel/wheel_store.dart';
import '../wheel/wheel_view.dart';
import '../widgets/choice_dialogs.dart';
import 'settings_screen.dart';
import 'wheels_screen.dart';

/// The main screen does the app's one job: spin the wheel.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.settings,
    required this.purchases,
    required this.wheels,
    required this.random,
  });

  final SettingsStore settings;
  final PurchaseService purchases;
  final WheelStore wheels;
  final Random random;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _wheelKey = GlobalKey<WheelViewState>();
  PersistentBottomSheetController? _sheet;
  // Only nudge on the very first launch, before any spin.
  late final bool _nudge = !widget.wheels.hasSpun;

  @override
  void dispose() {
    _sheet = null;
    super.dispose();
  }

  void _closeSheet() {
    _sheet?.close();
    _sheet = null;
  }

  void _blocked() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Add at least 2 choices to spin')),
      );
  }

  void _showResult(int index) {
    widget.wheels.markSpun();
    final choices = widget.wheels.current.choices;
    if (index >= choices.length) return;
    final name = choices[index];
    _closeSheet();
    final controller = Scaffold.of(_bodyContext).showBottomSheet(
      (context) => _ResultSheet(
        name: name,
        onSpinAgain: () {
          _closeSheet();
          _wheelKey.currentState?.start();
        },
        onRemove: () {
          _closeSheet();
          widget.wheels.removeChoice(index);
        },
      ),
    );
    _sheet = controller;
    controller.closed.then((_) {
      if (identical(_sheet, controller)) _sheet = null;
    });
  }

  late BuildContext _bodyContext;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.wheels,
      builder: (context, _) {
        final wheel = widget.wheels.current;
        return Scaffold(
          appBar: AppBar(
            // No back arrow: this is the home screen (the arrow would appear
            // while the result sheet is open).
            automaticallyImplyLeading: false,
            title: Text(
              wheel.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            actions: [
              IconButton(
                key: const Key('open-wheels'),
                tooltip: 'My wheels',
                icon: const Icon(Icons.list),
                onPressed: () {
                  _closeSheet();
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => WheelsScreen(store: widget.wheels),
                    ),
                  );
                },
              ),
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
          body: Builder(
            builder: (bodyContext) {
              _bodyContext = bodyContext;
              return SafeArea(
                child: LayoutBuilder(
                  builder: (context, box) {
                    final wheelSize = min(
                      min(box.maxWidth - 32, 380.0),
                      box.maxHeight * 0.55,
                    ).clamp(180.0, 380.0);
                    return SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                      child: Column(
                        children: [
                          SizedBox(
                            width: wheelSize,
                            child: WheelView(
                              key: _wheelKey,
                              choices: wheel.choices,
                              random: widget.random,
                              nudge: _nudge,
                              onSpinStart: _closeSheet,
                              onResult: _showResult,
                              onBlocked: _blocked,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Tap the wheel to spin',
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurfaceVariant,
                                ),
                          ),
                          const SizedBox(height: 16),
                          _Tags(store: widget.wheels),
                        ],
                      ),
                    );
                  },
                ),
              );
            },
          ),
          bottomNavigationBar: ListenableBuilder(
            listenable: widget.settings,
            builder: (context, _) => widget.settings.showAds
                ? const BannerAdSlot()
                : const SizedBox.shrink(),
          ),
        );
      },
    );
  }
}

class _ResultSheet extends StatelessWidget {
  const _ResultSheet({
    required this.name,
    required this.onSpinAgain,
    required this.onRemove,
  });

  final String name;
  final VoidCallback onSpinAgain;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Container(
      key: const Key('result-sheet'),
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: const [BoxShadow(color: Color(0x33000000), blurRadius: 16)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: scheme.outlineVariant,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Result',
            style: text.titleMedium?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 4),
          Semantics(
            liveRegion: true,
            child: Text(
              name,
              key: const Key('result-name'),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: text.displayMedium?.copyWith(
                color: scheme.primary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: FilledButton(
                  key: const Key('spin-again'),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                  ),
                  onPressed: onSpinAgain,
                  child: const Text('Spin again'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.tonal(
                  key: const Key('remove-it'),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                  ),
                  onPressed: onRemove,
                  child: const Text('Remove it'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Tags extends StatelessWidget {
  const _Tags({required this.store});

  final WheelStore store;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final brightness = Theme.of(context).brightness;
    final choices = store.current.choices;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        alignment: WrapAlignment.center,
        children: [
          for (var i = 0; i < choices.length; i++)
            _Tag(
              key: Key('tag-$i'),
              label: choices[i],
              color: WheelPalette.sliceColor(i, choices.length, brightness),
              onTap: () => showEditChoice(context, store, i),
            ),
          _AddTag(onTap: () => showAddChoices(context, store)),
        ],
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({
    super.key,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      hint: 'Tap to edit',
      child: Material(
        color: color,
        shape: const StadiumBorder(),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48, maxWidth: 240),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: WheelPalette.textOn(color),
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AddTag extends StatelessWidget {
  const _AddTag({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return CustomPaint(
      painter: _DashedPill(color),
      child: InkWell(
        key: const Key('add-choice'),
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text(
              '+ Add',
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DashedPill extends CustomPainter {
  _DashedPill(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          (Offset.zero & size).deflate(1),
          Radius.circular(size.height / 2),
        ),
      );
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    for (final metric in path.computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += 8) {
        canvas.drawPath(
          metric.extractPath(d, min(d + 4, metric.length)),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_DashedPill old) => old.color != color;
}
