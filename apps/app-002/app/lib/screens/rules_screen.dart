import 'package:material_ui/material_ui.dart';

import '../core/theme.dart';

/// The rules of Even Grid and how to play, in plain words.
class RulesScreen extends StatelessWidget {
  const RulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    Widget heading(String t) => Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 8),
      child: Text(t, style: text.titleMedium?.copyWith(color: scheme.primary)),
    );
    Widget point(String t) => Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('•  '),
          Expanded(child: Text(t)),
        ],
      ),
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Rules')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: ListView(
              key: const Key('rules-list'),
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
              children: [
                const Text(
                  'Fill every tile with a circle or a diamond so that '
                  'all three rules are true.',
                ),
                const SizedBox(height: 12),
                const Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    RuleTile(diamond: false),
                    Text('Circle'),
                    SizedBox(width: 16),
                    RuleTile(diamond: true),
                    Text('Diamond'),
                  ],
                ),
                heading('The three rules'),
                _Rule(
                  number: 1,
                  title: 'Equal numbers',
                  body:
                      'Every row and every column has the same number of '
                      'circles and diamonds.',
                  example: const [false, true, false, true],
                ),
                _Rule(
                  number: 2,
                  title: 'No three in a row',
                  body:
                      'No more than two of the same shape may sit side by '
                      'side in a row or a column.',
                  example: const [false, false, true, true],
                ),
                _Rule(
                  number: 3,
                  title: 'No twins',
                  body:
                      'No two rows are the same, and no two columns are '
                      'the same.',
                ),
                heading('How to play'),
                point(
                  'Tap a tile to change it: empty, then circle, then '
                  'diamond, then empty again.',
                ),
                point(
                  'Tiles with a dark frame are given. They cannot be '
                  'changed.',
                ),
                point('Back and Forward undo and redo your last taps.'),
                point('Reset clears your tiles and starts the puzzle again.'),
                point(
                  'Check marks the wrong tiles in red. It plays one short '
                  'ad first.',
                ),
                point(
                  'When the whole grid is right, the puzzle is solved. '
                  'There is nothing else to press.',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Rule extends StatelessWidget {
  const _Rule({
    required this.number,
    required this.title,
    required this.body,
    this.example,
  });

  final int number;
  final String title;
  final String body;

  /// A little row of shapes (true = diamond) shown beside the rule.
  final List<bool>? example;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$number. $title', style: text.titleSmall),
          const SizedBox(height: 4),
          Text(body),
          if (example != null) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                for (final d in example!) ...[
                  RuleTile(diamond: d),
                  const SizedBox(width: 4),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// A small tile showing a circle or a diamond, like the ones in the game.
class RuleTile extends StatelessWidget {
  const RuleTile({super.key, required this.diamond});

  final bool diamond;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<TileColors>()!;
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: diamond ? colors.diamondFill : colors.circleFill,
        borderRadius: BorderRadius.circular(6),
      ),
      alignment: Alignment.center,
      child: diamond
          ? Transform.rotate(
              angle: 0.785398,
              child: Container(
                width: 14,
                height: 14,
                color: colors.diamondMark,
              ),
            )
          : Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: colors.circleMark,
                shape: BoxShape.circle,
              ),
            ),
    );
  }
}
