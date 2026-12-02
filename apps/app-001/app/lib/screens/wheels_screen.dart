import 'package:material_ui/material_ui.dart';

import '../wheel/wheel_model.dart';
import '../wheel/wheel_store.dart';
import '../widgets/text_dialogs.dart';

/// "My wheels": every saved wheel. Tap one to open it.
class WheelsScreen extends StatelessWidget {
  const WheelsScreen({super.key, required this.store});

  final WheelStore store;

  Future<void> _create(BuildContext context) async {
    final name = await askForText(
      context,
      title: 'New wheel',
      confirmLabel: 'Create',
      hint: 'For example: Movie night',
      maxLength: Wheel.maxNameLength,
    );
    if (name == null) return;
    await store.createWheel(name);
    if (context.mounted) Navigator.of(context).pop();
  }

  Future<void> _rename(BuildContext context, Wheel wheel) async {
    final name = await askForText(
      context,
      title: 'Rename wheel',
      confirmLabel: 'Save',
      initial: wheel.name,
      maxLength: Wheel.maxNameLength,
    );
    if (name != null) await store.renameWheel(wheel.id, name);
  }

  Future<void> _delete(BuildContext context, Wheel wheel) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete "${wheel.name}"?'),
        content: const Text(
          'This wheel and its choices will be removed from this phone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            key: const Key('confirm-delete'),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (ok == true) await store.deleteWheel(wheel.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My wheels')),
      body: ListenableBuilder(
        listenable: store,
        builder: (context, _) {
          final wheels = store.wheels;
          return ListView(
            padding: const EdgeInsets.only(bottom: 96),
            children: [
              for (final w in wheels)
                ListTile(
                  key: Key('wheel-${w.id}'),
                  minVerticalPadding: 12,
                  leading: Icon(
                    w.id == store.current.id
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  title: Text(w.name),
                  subtitle: Text(
                    w.choices.length == 1
                        ? '1 choice'
                        : '${w.choices.length} choices',
                  ),
                  onTap: () async {
                    await store.selectWheel(w.id);
                    if (context.mounted) Navigator.of(context).pop();
                  },
                  trailing: PopupMenuButton<String>(
                    key: Key('menu-${w.id}'),
                    tooltip: 'More',
                    onSelected: (v) => v == 'rename'
                        ? _rename(context, w)
                        : _delete(context, w),
                    itemBuilder: (_) => [
                      const PopupMenuItem(
                        value: 'rename',
                        child: Text('Rename'),
                      ),
                      if (wheels.length > 1)
                        const PopupMenuItem(
                          value: 'delete',
                          child: Text('Delete'),
                        ),
                    ],
                  ),
                ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('new-wheel'),
        onPressed: () => _create(context),
        icon: const Icon(Icons.add),
        label: const Text('New wheel'),
      ),
    );
  }
}
