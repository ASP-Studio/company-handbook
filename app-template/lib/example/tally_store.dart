import 'package:shared_preferences/shared_preferences.dart';

/// EXAMPLE FEATURE — replace with the app's real core logic.
/// It shows the pattern every app follows: plain logic, saved on the
/// phone, covered by tests in test/example_tally_test.dart.
class TallyStore {
  TallyStore(this._prefs);

  final SharedPreferences _prefs;
  static const _key = 'tally';
  static const maxCount = 9999;

  int get count => _prefs.getInt(_key) ?? 0;

  Future<int> increment() => _save(count >= maxCount ? maxCount : count + 1);
  Future<int> decrement() => _save(count <= 0 ? 0 : count - 1);
  Future<int> reset() => _save(0);

  Future<int> _save(int value) async {
    await _prefs.setInt(_key, value);
    return value;
  }
}
