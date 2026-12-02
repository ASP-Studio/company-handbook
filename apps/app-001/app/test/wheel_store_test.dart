import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:asp_app/wheel/wheel_model.dart';
import 'package:asp_app/wheel/wheel_store.dart';

Future<WheelStore> open([Map<String, Object> saved = const {}]) async {
  SharedPreferences.setMockInitialValues(saved);
  var n = 0;
  return WheelStore(
    await SharedPreferences.getInstance(),
    newId: () => 'id${n++}',
  );
}

/// Opens the app again on the same saved data.
Future<WheelStore> reopen() async =>
    WheelStore(await SharedPreferences.getInstance(), newId: () => 'later');

void main() {
  group('first start', () {
    test('there is one starter wheel with six choices', () async {
      final s = await open();
      expect(s.wheels, hasLength(1));
      expect(s.current.name, 'Lunch ideas');
      expect(s.current.choices, hasLength(6));
      expect(s.hasSpun, isFalse);
    });
  });

  group('choices', () {
    test('add trims spaces and keeps the order', () async {
      final s = await open();
      expect(await s.addChoice('  Ramen   bowl '), ChoiceResult.ok);
      expect(s.current.choices.last, 'Ramen bowl');
    });

    test(
      'empty, duplicate (any letter case) and too many are refused',
      () async {
        final s = await open();
        expect(await s.addChoice('   '), ChoiceResult.empty);
        expect(await s.addChoice('pizza'), ChoiceResult.duplicate);
        for (var i = s.current.choices.length; i < Wheel.maxChoices; i++) {
          expect(await s.addChoice('Item $i'), ChoiceResult.ok);
        }
        expect(await s.addChoice('One more'), ChoiceResult.tooMany);
        expect(s.current.choices, hasLength(Wheel.maxChoices));
      },
    );

    test('long text is cut to the limit', () async {
      final s = await open();
      await s.addChoice('x' * 100);
      expect(s.current.choices.last.length, Wheel.maxChoiceLength);
    });

    test('rename and remove', () async {
      final s = await open();
      expect(await s.renameChoice(0, 'Burger'), ChoiceResult.ok);
      expect(s.current.choices.first, 'Burger');
      expect(await s.renameChoice(1, 'burger'), ChoiceResult.duplicate);
      expect(await s.renameChoice(1, 'Tacos'), ChoiceResult.ok); // same name
      await s.removeChoice(0);
      expect(s.current.choices, ['Tacos', 'Sushi', 'Pasta', 'Salad', 'Curry']);
      await s.removeChoice(99); // ignored
      expect(s.current.choices, hasLength(5));
    });

    test('listeners hear about changes', () async {
      final s = await open();
      var heard = 0;
      s.addListener(() => heard++);
      await s.addChoice('Soup');
      await s.removeChoice(0);
      expect(heard, 2);
    });
  });

  group('several wheels', () {
    test('create, switch, rename, delete', () async {
      final s = await open();
      final first = s.current.id;
      final movie = await s.createWheel('Movie night');
      expect(s.current.id, movie.id);
      expect(s.current.choices, isEmpty);
      await s.addChoice('Comedy');
      await s.selectWheel(first);
      expect(s.current.name, 'Lunch ideas');
      await s.renameWheel(movie.id, 'Films');
      expect(s.wheels.map((w) => w.name), ['Lunch ideas', 'Films']);
      expect(await s.deleteWheel(movie.id), isTrue);
      expect(s.wheels, hasLength(1));
    });

    test('the last wheel cannot be deleted', () async {
      final s = await open();
      expect(await s.deleteWheel(s.current.id), isFalse);
      expect(s.wheels, hasLength(1));
    });

    test('deleting the open wheel opens another one', () async {
      final s = await open();
      final first = s.current.id;
      final second = await s.createWheel('Chores');
      expect(await s.deleteWheel(second.id), isTrue);
      expect(s.current.id, first);
    });

    test('a blank new name becomes "Untitled wheel"', () async {
      final s = await open();
      final w = await s.createWheel('   ');
      expect(w.name, 'Untitled wheel');
    });
  });

  group('saving and loading', () {
    test(
      'wheels, choices and the open wheel survive closing the app',
      () async {
        final s = await open();
        await s.addChoice('Soup');
        final chores = await s.createWheel('Chores');
        await s.addChoice('Dishes');
        await s.addChoice('Laundry');
        await s.markSpun();

        final again = await reopen();
        expect(again.wheels.map((w) => w.name), ['Lunch ideas', 'Chores']);
        expect(again.wheels.first.choices.last, 'Soup');
        expect(again.current.id, chores.id);
        expect(again.current.choices, ['Dishes', 'Laundry']);
        expect(again.hasSpun, isTrue);
      },
    );

    test('a deleted wheel stays deleted after reopening', () async {
      final s = await open();
      final extra = await s.createWheel('Temp');
      await s.deleteWheel(extra.id);
      expect((await reopen()).wheels, hasLength(1));
    });

    test('damaged saved text falls back to the starter wheel', () async {
      final s = await open({'wheels': '{not json'});
      expect(s.current.name, 'Lunch ideas');
    });

    test('wrong kind of saved data is ignored', () async {
      final s = await open({
        'wheels': jsonEncode({'a': 1}),
      });
      expect(s.wheels, hasLength(1));
    });

    test('one damaged wheel does not hide the good ones', () async {
      final s = await open({
        'wheels': jsonEncode([
          {
            'id': 'a',
            'name': 'Good',
            'choices': ['One', 'Two', 7, '', 'one'],
          },
          {'id': 5, 'name': 'Bad id', 'choices': []},
          'junk',
          {
            'id': 'b',
            'name': '',
            'choices': ['X'],
          },
        ]),
        'currentWheel': 'missing',
      });
      expect(s.wheels.map((w) => w.name), ['Good', 'Untitled wheel']);
      expect(s.wheels.first.choices, ['One', 'Two']);
      expect(s.current.id, 'a'); // unknown open wheel -> first one
    });
  });
}
