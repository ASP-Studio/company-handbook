import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../app_config.dart';
import '../core/ads.dart';
import '../core/check_ads.dart';
import '../core/purchases.dart';
import '../core/settings_store.dart';
import '../core/theme.dart';
import '../puzzle/game.dart';
import '../puzzle/puzzle_store.dart';
import '../puzzle/rules.dart';
import '../widgets/puzzle_grid.dart';
import 'rules_screen.dart';
import 'settings_screen.dart';

/// The main screen: size picker, grid, and the five buttons.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.settings,
    required this.purchases,
    required this.puzzles,
    required this.source,
    required this.checkAds,
  });

  final SettingsStore settings;
  final PurchaseService purchases;
  final PuzzleStore puzzles;
  final PuzzleSource source;
  final CheckAds checkAds;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  PuzzleGame? _game;
  int _size = 6;
  bool _loading = true;
  bool _checkBusy = false;
  int _request = 0; // lets a newer puzzle request cancel an older one
  bool _solvedHandled = false;
  Timer? _messageTimer;
  String? _message;
  String _cellsSeen = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _size = widget.puzzles.lastSize;
    final saved = widget.puzzles.loadGame();
    if (saved != null) {
      _size = saved.size;
      _attach(saved);
      _loading = false;
    } else {
      _newPuzzle(_size);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _messageTimer?.cancel();
    _game?.removeListener(_onGameChanged);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) _save();
  }

  void _attach(PuzzleGame game) {
    _game?.removeListener(_onGameChanged);
    _game = game..addListener(_onGameChanged);
    _cellsSeen = encodeCells(game.cells);
    _solvedHandled = game.solved;
  }

  void _save() {
    final g = _game;
    if (g == null || g.solved) return;
    unawaited(widget.puzzles.saveGame(g));
  }

  void _onGameChanged() {
    final g = _game;
    if (g == null) return;
    final now = encodeCells(g.cells);
    if (now != _cellsSeen) {
      // The tiles changed, so an earlier note (check result, ad notice) is
      // out of date.
      _cellsSeen = now;
      if (_message != null) {
        _messageTimer?.cancel();
        setState(() => _message = null);
      }
    }
    if (g.solved && !_solvedHandled) {
      _solvedHandled = true;
      unawaited(_onSolved(g));
    } else {
      _save();
    }
  }

  Future<void> _onSolved(PuzzleGame g) async {
    await widget.puzzles.clearSavedGame();
    if (!mounted) return;
    setState(() {});
    final again = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        key: const Key('solved-dialog'),
        icon: const Icon(Icons.check_circle_outline, size: 40),
        title: const Text('Solved!'),
        content: Text(
          'You filled in the ${g.size} x ${g.size} grid correctly.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Close'),
          ),
          FilledButton(
            key: const Key('solved-new'),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('New puzzle'),
          ),
        ],
      ),
    );
    if (again == true && mounted) _newPuzzle(g.size);
  }

  /// Shows a short message under the grid (not over the buttons) for a
  /// few seconds.
  void _say(String text) {
    _messageTimer?.cancel();
    setState(() => _message = text);
    _messageTimer = Timer(const Duration(seconds: 6), () {
      if (mounted) setState(() => _message = null);
    });
  }

  /// Makes a puzzle off the main thread and shows it.
  Future<void> _newPuzzle(int n) async {
    final request = ++_request;
    setState(() {
      _size = n;
      _loading = true;
    });
    unawaited(widget.puzzles.setLastSize(n));
    final result = await widget.source.next(n, widget.puzzles.played(n));
    if (!mounted || request != _request) return;
    if (result.exhausted) {
      await widget.puzzles.clearPlayed(n);
      if (mounted) {
        _say(
          'You have played every $n x $n puzzle we can make. '
          'They start again now.',
        );
      }
    }
    await widget.puzzles.markPlayed(n, result.puzzle.fingerprint);
    if (!mounted || request != _request) return;
    final game = PuzzleGame(result.puzzle);
    _attach(game);
    await widget.puzzles.saveGame(game);
    if (!mounted || request != _request) return;
    setState(() => _loading = false);
  }

  Future<bool> _confirm(
    String title,
    String body,
    String yes, {
    String no = 'Cancel',
  }) async {
    final answer = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(no),
          ),
          FilledButton(
            key: const Key('confirm-yes'),
            onPressed: () => Navigator.pop(context, true),
            child: Text(yes),
          ),
        ],
      ),
    );
    return answer == true;
  }

  Future<void> _pickSize(int n) async {
    if (_loading) return;
    final g = _game;
    if (g != null && g.hasProgress && !g.solved) {
      final ok = await _confirm(
        'Start a new puzzle?',
        'Your tiles on this puzzle will be lost.',
        'New puzzle',
        no: 'Keep playing',
      );
      if (!ok || !mounted) return;
    }
    await _newPuzzle(n);
  }

  Future<void> _reset() async {
    final g = _game;
    if (g == null || g.solved || !g.hasProgress) return;
    final ok = await _confirm(
      'Start this puzzle again?',
      'Your tiles will be cleared. The fixed tiles stay.',
      'Start again',
    );
    if (ok) g.reset();
  }

  Future<void> _check() async {
    final g = _game;
    if (g == null || g.solved || _checkBusy || _loading) return;
    final ok = await _confirm(
      'Watch a short ad to check your tiles?',
      'One short ad lets the app mark every wrong tile in red.',
      'Watch ad',
      no: 'Not now',
    );
    if (!ok || !mounted) return;
    setState(() => _checkBusy = true);
    final outcome = await widget.checkAds.showForCheck();
    if (!mounted) return;
    setState(() => _checkBusy = false);
    switch (outcome) {
      case CheckAdOutcome.earned:
        // The puzzle may have been replaced while the ad ran.
        final game = _game;
        if (game == null || game.solved) return;
        final wrong = game.check();
        _say(
          wrong == 0
              ? 'No mistakes so far.'
              : wrong == 1
              ? '1 tile is wrong. It is marked in red.'
              : '$wrong tiles are wrong. They are marked in red.',
        );
      case CheckAdOutcome.skipped:
        _say('Watch the whole ad to check your tiles.');
      case CheckAdOutcome.unavailable:
        await showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            key: const Key('check-offline-dialog'),
            icon: const Icon(Icons.wifi_off),
            title: const Text('Check needs an internet connection'),
            content: const Text(
              'Checking comes from watching an ad, and no ad could be loaded. '
              'Connect to the internet and try again. '
              'The puzzles themselves work offline.',
            ),
            actions: [
              FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final game = _game;
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConfig.appName),
        actions: [
          IconButton(
            key: const Key('open-rules'),
            tooltip: 'Rules',
            icon: const Icon(Icons.menu_book_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const RulesScreen()),
            ),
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
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _sizePicker(scheme),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      'Grid size: tap a number to start a new puzzle',
                      style: text.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  if (_loading || game == null)
                    AspectRatio(
                      aspectRatio: 1,
                      child: Center(
                        key: const Key('loading'),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const CircularProgressIndicator(),
                            const SizedBox(height: 16),
                            Text('Making a puzzle…', style: text.bodyMedium),
                          ],
                        ),
                      ),
                    )
                  else
                    PuzzleGrid(game: game),
                  const SizedBox(height: 8),
                  Semantics(
                    liveRegion: true,
                    child: Text(
                      _message ?? 'Tap a tile to change it. Given tiles have a dark frame.',
                      key: const Key('status-line'),
                      style: _message == null
                          ? text.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            )
                          : text.bodyMedium?.copyWith(
                              color: scheme.onSurface,
                              fontWeight: FontWeight.w600,
                            ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  _legend(context),
                  const SizedBox(height: 16),
                  _buttons(game),
                ],
              ),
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

  Widget _sizePicker(ColorScheme scheme) {
    return Row(
      children: [
        for (final n in kGridSizes) ...[
          if (n != kGridSizes.first) const SizedBox(width: 8),
          Expanded(
            child: Semantics(
              label: '$n by $n grid',
              selected: n == _size,
              button: true,
              child: ExcludeSemantics(
                child: InkWell(
                  key: Key('size-$n'),
                  borderRadius: BorderRadius.circular(24),
                  onTap: () => _pickSize(n),
                  child: Container(
                    height: 48,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: n == _size ? scheme.primary : null,
                      borderRadius: BorderRadius.circular(24),
                      border: n == _size
                          ? null
                          : Border.all(
                              color: scheme.outlineVariant,
                              width: 1.5,
                            ),
                    ),
                    child: Text(
                      '$n',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: n == _size
                            ? FontWeight.w600
                            : FontWeight.w400,
                        color: n == _size ? scheme.onPrimary : scheme.onSurface,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _legend(BuildContext context) {
    final colors = Theme.of(context).extension<TileColors>()!;
    Widget item(Color fill, Widget mark, String label) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(5),
          ),
          alignment: Alignment.center,
          child: mark,
        ),
        const SizedBox(width: 8),
        Flexible(child: Text(label)),
      ],
    );
    return Wrap(
      spacing: 24,
      runSpacing: 8,
      children: [
        item(
          colors.circleFill,
          Container(
            width: 13,
            height: 13,
            decoration: BoxDecoration(
              color: colors.circleMark,
              shape: BoxShape.circle,
            ),
          ),
          'Circle (teal)',
        ),
        item(
          colors.diamondFill,
          Transform.rotate(
            angle: 0.785398,
            child: Container(width: 11, height: 11, color: colors.diamondMark),
          ),
          'Diamond (sand)',
        ),
      ],
    );
  }

  Widget _buttons(PuzzleGame? game) {
    Widget button({
      required Key key,
      required IconData icon,
      required String label,
      required VoidCallback? onTap,
      bool ad = false,
      bool tonal = false,
    }) {
      final scheme = Theme.of(context).colorScheme;
      final enabled = onTap != null;
      return Expanded(
        child: Semantics(
          button: true,
          enabled: enabled,
          label: ad ? '$label, watch an ad' : label,
          child: ExcludeSemantics(
            child: Material(
              color: tonal
                  ? scheme.secondaryContainer
                  : scheme.surfaceContainerLowest,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: scheme.outlineVariant),
              ),
              child: InkWell(
                key: key,
                borderRadius: BorderRadius.circular(12),
                onTap: onTap,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 64),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              icon,
                              color: enabled
                                  ? scheme.primary
                                  : scheme.onSurface.withValues(alpha: 0.38),
                            ),
                            const SizedBox(height: 2),
                            // Shrinks a little rather than spilling over when
                            // the phone's font size is at its largest.
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                label,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: enabled
                                      ? scheme.onSurface
                                      : scheme.onSurface.withValues(
                                          alpha: 0.38,
                                        ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (ad)
                          Positioned(
                            top: -4,
                            right: 2,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 5,
                                vertical: 1,
                              ),
                              decoration: BoxDecoration(
                                color: scheme.primary,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                'Ad',
                                style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w700,
                                  color: scheme.onPrimary,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    final g = game;
    final live = g != null && !_loading && !g.solved;
    return ListenableBuilder(
      listenable: g ?? ValueNotifier(0),
      builder: (context, _) => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          button(
            key: const Key('btn-back'),
            icon: Icons.undo,
            label: 'Back',
            onTap: live && g.canUndo ? g.undo : null,
          ),
          const SizedBox(width: 6),
          button(
            key: const Key('btn-forward'),
            icon: Icons.redo,
            label: 'Forward',
            onTap: live && g.canRedo ? g.redo : null,
          ),
          const SizedBox(width: 6),
          button(
            key: const Key('btn-reset'),
            icon: Icons.restart_alt,
            label: 'Reset',
            onTap: live && g.hasProgress ? _reset : null,
          ),
          const SizedBox(width: 6),
          button(
            key: const Key('btn-check'),
            icon: Icons.check_circle_outline,
            label: 'Check',
            ad: true,
            tonal: true,
            onTap: live && !_checkBusy ? _check : null,
          ),
        ],
      ),
    );
  }
}
