import 'package:material_ui/material_ui.dart';

import '../wheel/wheel_model.dart';
import '../wheel/wheel_store.dart';

String _problem(ChoiceResult r) => switch (r) {
  ChoiceResult.empty => 'Type a choice first',
  ChoiceResult.duplicate => 'That choice is already on the wheel',
  ChoiceResult.tooMany => 'A wheel can have up to ${Wheel.maxChoices} choices',
  ChoiceResult.ok => '',
};

/// "+ Add": keeps open so several choices can be typed one after another.
Future<void> showAddChoices(BuildContext context, WheelStore store) {
  return showDialog<void>(
    context: context,
    builder: (_) => _ChoiceDialog(
      title: 'Add choices',
      store: store,
      keepOpen: true,
      save: (text) => store.addChoice(text),
    ),
  );
}

/// Tap on a tag: rename it or remove it.
Future<void> showEditChoice(BuildContext context, WheelStore store, int index) {
  return showDialog<void>(
    context: context,
    builder: (_) => _ChoiceDialog(
      title: 'Edit choice',
      store: store,
      initial: store.current.choices[index],
      onRemove: () => store.removeChoice(index),
      save: (text) => store.renameChoice(index, text),
    ),
  );
}

class _ChoiceDialog extends StatefulWidget {
  const _ChoiceDialog({
    required this.title,
    required this.store,
    required this.save,
    this.initial = '',
    this.keepOpen = false,
    this.onRemove,
  });

  final String title;
  final WheelStore store;
  final String initial;
  final bool keepOpen;
  final Future<ChoiceResult> Function(String text) save;
  final Future<void> Function()? onRemove;

  @override
  State<_ChoiceDialog> createState() => _ChoiceDialogState();
}

class _ChoiceDialogState extends State<_ChoiceDialog> {
  late final _controller = TextEditingController(text: widget.initial);
  String? _error;
  int _added = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final result = await widget.save(_controller.text);
    if (!mounted) return;
    if (result != ChoiceResult.ok) {
      setState(() => _error = _problem(result));
      return;
    }
    if (widget.keepOpen) {
      _controller.clear();
      setState(() {
        _error = null;
        _added++;
      });
    } else {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            key: const Key('choice-field'),
            controller: _controller,
            autofocus: true,
            maxLength: Wheel.maxChoiceLength,
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.done,
            decoration: InputDecoration(
              hintText: 'For example: Pizza',
              errorText: _error,
            ),
            onChanged: (_) {
              if (_error != null) setState(() => _error = null);
            },
            onSubmitted: (_) => _submit(),
          ),
          if (_added > 0)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                _added == 1 ? '1 choice added' : '$_added choices added',
                key: const Key('added-count'),
              ),
            ),
        ],
      ),
      actions: [
        if (widget.onRemove != null)
          TextButton(
            key: const Key('choice-remove'),
            onPressed: () async {
              await widget.onRemove!();
              if (context.mounted) Navigator.of(context).pop();
            },
            child: const Text('Remove'),
          ),
        TextButton(
          key: const Key('choice-close'),
          onPressed: () => Navigator.of(context).pop(),
          child: Text(widget.keepOpen ? 'Done' : 'Cancel'),
        ),
        FilledButton(
          key: const Key('choice-save'),
          onPressed: _submit,
          child: Text(widget.keepOpen ? 'Add' : 'Save'),
        ),
      ],
    );
  }
}
