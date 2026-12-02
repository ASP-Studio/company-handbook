import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'wheel_model.dart';

enum ChoiceResult { ok, empty, duplicate, tooMany }

/// All wheels ("My wheels"), saved on the phone only.
class WheelStore extends ChangeNotifier {
  WheelStore(this._prefs, {String Function()? newId})
    : _newId = newId ?? _timeId {
    _load();
  }

  final SharedPreferences _prefs;
  final String Function() _newId;

  static const _wheelsKey = 'wheels';
  static const _currentKey = 'currentWheel';
  static const _spunKey = 'hasSpun';

  static int _counter = 0;
  static String _timeId() =>
      '${DateTime.now().microsecondsSinceEpoch}-${_counter++}';

  List<Wheel> _wheels = [];
  String _currentId = '';

  List<Wheel> get wheels => List.unmodifiable(_wheels);

  Wheel get current => _wheels.firstWhere(
    (w) => w.id == _currentId,
    orElse: () => _wheels.first,
  );

  /// True once the user has spun at least once (stops the first-launch nudge).
  bool get hasSpun => _prefs.getBool(_spunKey) ?? false;

  Future<void> markSpun() async {
    if (hasSpun) return;
    await _prefs.setBool(_spunKey, true);
  }

  Wheel _starter(String id) => Wheel(
    id: id,
    name: 'Lunch ideas',
    choices: const ['Pizza', 'Tacos', 'Sushi', 'Pasta', 'Salad', 'Curry'],
  );

  void _load() {
    final loaded = <Wheel>[];
    final raw = _prefs.getString(_wheelsKey);
    if (raw != null) {
      try {
        final data = jsonDecode(raw);
        if (data is List) {
          for (final item in data) {
            final w = Wheel.fromJson(item);
            if (w != null && !loaded.any((x) => x.id == w.id)) loaded.add(w);
          }
        }
      } on FormatException {
        // Damaged data: start again with the starter wheel below.
      }
    }
    if (loaded.isEmpty) loaded.add(_starter(_newId()));
    _wheels = loaded;
    final saved = _prefs.getString(_currentKey);
    _currentId = loaded.any((w) => w.id == saved) ? saved! : loaded.first.id;
  }

  Future<void> _save() async {
    await _prefs.setString(
      _wheelsKey,
      jsonEncode(_wheels.map((w) => w.toJson()).toList()),
    );
    await _prefs.setString(_currentKey, _currentId);
    notifyListeners();
  }

  void _replace(Wheel wheel) {
    _wheels = [for (final w in _wheels) w.id == wheel.id ? wheel : w];
  }

  // ---- choices of the current wheel ----

  Future<ChoiceResult> addChoice(String input) async {
    final text = Wheel.cleanText(input, Wheel.maxChoiceLength);
    if (text.isEmpty) return ChoiceResult.empty;
    final w = current;
    if (Wheel.containsIgnoreCase(w.choices, text)) {
      return ChoiceResult.duplicate;
    }
    if (w.choices.length >= Wheel.maxChoices) return ChoiceResult.tooMany;
    _replace(w.copyWith(choices: List.unmodifiable([...w.choices, text])));
    await _save();
    return ChoiceResult.ok;
  }

  Future<ChoiceResult> renameChoice(int index, String input) async {
    final text = Wheel.cleanText(input, Wheel.maxChoiceLength);
    if (text.isEmpty) return ChoiceResult.empty;
    final w = current;
    if (index < 0 || index >= w.choices.length) return ChoiceResult.empty;
    final others = [...w.choices]..removeAt(index);
    if (Wheel.containsIgnoreCase(others, text)) return ChoiceResult.duplicate;
    final updated = [...w.choices]..[index] = text;
    _replace(w.copyWith(choices: List.unmodifiable(updated)));
    await _save();
    return ChoiceResult.ok;
  }

  Future<void> removeChoice(int index) async {
    final w = current;
    if (index < 0 || index >= w.choices.length) return;
    final updated = [...w.choices]..removeAt(index);
    _replace(w.copyWith(choices: List.unmodifiable(updated)));
    await _save();
  }

  // ---- the list of wheels ----

  /// Makes a new empty wheel and opens it.
  Future<Wheel> createWheel(String name) async {
    final clean = Wheel.cleanText(name, Wheel.maxNameLength);
    final wheel = Wheel(
      id: _newId(),
      name: clean.isEmpty ? 'Untitled wheel' : clean,
      choices: const [],
    );
    _wheels = [..._wheels, wheel];
    _currentId = wheel.id;
    await _save();
    return wheel;
  }

  Future<void> selectWheel(String id) async {
    if (!_wheels.any((w) => w.id == id) || id == _currentId) return;
    _currentId = id;
    await _save();
  }

  Future<void> renameWheel(String id, String name) async {
    final clean = Wheel.cleanText(name, Wheel.maxNameLength);
    if (clean.isEmpty) return;
    final w = _wheels.where((w) => w.id == id);
    if (w.isEmpty) return;
    _replace(w.first.copyWith(name: clean));
    await _save();
  }

  /// Deletes a wheel. The last remaining wheel cannot be deleted.
  Future<bool> deleteWheel(String id) async {
    if (_wheels.length <= 1 || !_wheels.any((w) => w.id == id)) return false;
    _wheels = _wheels.where((w) => w.id != id).toList();
    if (_currentId == id) _currentId = _wheels.first.id;
    await _save();
    return true;
  }
}
