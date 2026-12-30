import 'package:fpdart/fpdart.dart';

/// The colour a saved person has. The values are stored by [wireName] (and
/// later synced), so a person keeps their colour on every device; the theme
/// turns each into a real colour.
enum PersonColor {
  /// Tomato red.
  tomato,

  /// Cobalt blue.
  cobalt,

  /// Pink.
  pink,

  /// Lime.
  lime,

  /// Sun yellow.
  sun,

  /// Teal.
  teal,

  /// Plum purple.
  plum,

  /// Orange.
  orange,

  /// Sky blue.
  sky,

  /// Forest green.
  forest;

  /// What is stored. Spelled out, so renaming a value never changes data.
  String get wireName => switch (this) {
    tomato => 'tomato',
    cobalt => 'cobalt',
    pink => 'pink',
    lime => 'lime',
    sun => 'sun',
    teal => 'teal',
    plum => 'plum',
    orange => 'orange',
    sky => 'sky',
    forest => 'forest',
  };

  /// The colour stored as [wire], if it is one.
  static Option<PersonColor> fromWire(String wire) =>
      Option.fromNullable(values.where((c) => c.wireName == wire).firstOrNull);

  /// The colour a new person gets: the one fewest people have, the earlier
  /// in the list on a tie, so colours are handed out in order, then reused.
  static PersonColor nextFor(Iterable<PersonColor> taken) {
    final counts = {for (final color in values) color: 0};
    for (final color in taken) {
      counts[color] = (counts[color] ?? 0) + 1;
    }
    return values.reduce(
      (best, color) =>
          (counts[color] ?? 0) < (counts[best] ?? 0) ? color : best,
    );
  }
}
