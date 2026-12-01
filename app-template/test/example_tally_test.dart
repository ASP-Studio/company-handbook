import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:asp_app/example/tally_store.dart';

// EXAMPLE tests — replace together with the example feature.
void main() {
  Future<TallyStore> tally([Map<String, Object> saved = const {}]) async {
    SharedPreferences.setMockInitialValues(saved);
    return TallyStore(await SharedPreferences.getInstance());
  }

  test('counts up and down', () async {
    final t = await tally();
    await t.increment();
    await t.increment();
    expect(await t.decrement(), 1);
  });

  test('never goes below zero', () async {
    final t = await tally();
    expect(await t.decrement(), 0);
  });

  test('stops at the maximum', () async {
    final t = await tally({'tally': TallyStore.maxCount});
    expect(await t.increment(), TallyStore.maxCount);
  });

  test('is kept after reopening the app', () async {
    final t = await tally();
    await t.increment();
    final reopened = TallyStore(await SharedPreferences.getInstance());
    expect(reopened.count, 1);
  });
}
