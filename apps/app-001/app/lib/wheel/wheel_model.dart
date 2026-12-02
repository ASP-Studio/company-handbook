/// One wheel: a name and its list of choices.
class Wheel {
  const Wheel({required this.id, required this.name, required this.choices});

  static const maxChoices = 24;
  static const maxChoiceLength = 24;
  static const maxNameLength = 30;
  static const minChoicesToSpin = 2;

  final String id;
  final String name;
  final List<String> choices;

  bool get canSpin => choices.length >= minChoicesToSpin;

  Wheel copyWith({String? name, List<String>? choices}) =>
      Wheel(id: id, name: name ?? this.name, choices: choices ?? this.choices);

  Map<String, Object> toJson() => {'id': id, 'name': name, 'choices': choices};

  /// Reads one saved wheel. Returns null when the data is damaged, so one
  /// bad entry never stops the app from opening.
  static Wheel? fromJson(Object? json) {
    if (json is! Map) return null;
    final id = json['id'];
    final name = json['name'];
    final choices = json['choices'];
    if (id is! String || id.isEmpty || name is! String || choices is! List) {
      return null;
    }
    final clean = <String>[];
    for (final c in choices) {
      if (c is! String) continue;
      final text = cleanText(c, maxChoiceLength);
      if (text.isEmpty || containsIgnoreCase(clean, text)) continue;
      if (clean.length >= maxChoices) break;
      clean.add(text);
    }
    final cleanName = cleanText(name, maxNameLength);
    return Wheel(
      id: id,
      name: cleanName.isEmpty ? 'Untitled wheel' : cleanName,
      choices: List.unmodifiable(clean),
    );
  }

  /// Trims, collapses inner spaces and cuts to [maxLength] characters.
  static String cleanText(String input, int maxLength) {
    final t = input.trim().replaceAll(RegExp(r'\s+'), ' ');
    return t.length <= maxLength ? t : t.substring(0, maxLength).trimRight();
  }

  static bool containsIgnoreCase(List<String> list, String text) {
    final lower = text.toLowerCase();
    return list.any((c) => c.toLowerCase() == lower);
  }
}
