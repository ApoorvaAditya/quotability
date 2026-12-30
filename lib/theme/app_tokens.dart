import 'package:material_ui/material_ui.dart';

/// The ten colours people get. All colour in the app comes from the people:
/// a quote's marks, its dot in the list and its card take the colour of who
/// said it.
///
/// They stay at full strength in dark mode too, because they are the
/// content. [onColor] is the text colour that reads on each.
enum PersonHue {
  /// Tomato red.
  tomato(Color(0xFFFF4A2B)),

  /// Cobalt blue.
  cobalt(Color(0xFF2F5BFF)),

  /// Pink.
  pink(Color(0xFFFF3D9A)),

  /// Lime, with dark text.
  lime(Color(0xFFA8E63A), darkText: true),

  /// Sun yellow, with dark text.
  sun(Color(0xFFFFC400), darkText: true),

  /// Teal.
  teal(Color(0xFF00B39F)),

  /// Plum purple.
  plum(Color(0xFF7A3CFF)),

  /// Orange.
  orange(Color(0xFFFF8A00)),

  /// Sky blue, with dark text.
  sky(Color(0xFF2EB6FF), darkText: true),

  /// Forest green.
  forest(Color(0xFF1F8A4C));

  new(this.color, {this.darkText = false});

  /// The colour itself.
  final Color color;

  /// Whether text on [color] is dark (ink) rather than white.
  final bool darkText;

  /// The colour of text and marks drawn on [color].
  Color get onColor => darkText ? AppInk.night : AppInk.paper;

  /// The colour for a name, until saved people carry a colour of their own:
  /// the same name always gets the same colour, on every device.
  ///
  /// [key] should already be folded (`SearchText`), so "Zoë" and "zoe" match.
  static PersonHue forName(String key) {
    // A small, stable string hash (not `hashCode`, which may change between
    // runs).
    final hash = key.codeUnits.fold(7, (h, unit) => (h * 31 + unit) & 0xFFFFFF);
    return values[hash % values.length];
  }
}

/// The ground and the ink: plain paper in light mode, near-black at night.
/// There is no brand colour; ink is the only action colour.
abstract final class AppInk {
  /// Ground in light mode; text on ink.
  static const Color paper = Color(0xFFFFFFFF);

  /// Ground in dark mode; text and actions in light mode.
  static const Color night = Color(0xFF111114);

  /// Text and actions in dark mode.
  static const Color chalk = Color(0xFFF5F5F2);

  /// Chips and inputs, light.
  static const Color soft = Color(0xFFF3F3F0);

  /// Chips and inputs, dark.
  static const Color softNight = Color(0xFF1C1C21);

  /// Hairlines, light.
  static const Color line = Color(0xFFE2E2DD);

  /// Hairlines, dark.
  static const Color lineNight = Color(0xFF2C2C33);

  /// Secondary text, light.
  static const Color dim = Color(0xFF62626B);

  /// Secondary text, dark.
  static const Color dimNight = Color(0xFFA3A3AD);

  /// Deleting, and nothing else.
  static const Color danger = Color(0xFFE5241B);

  /// Deleting, on the dark ground (lighter, so it can be read).
  static const Color dangerNight = Color(0xFFFF6A5C);
}

/// Corner radii.
abstract final class AppRadii {
  /// Text fields.
  static const double input = 12;

  /// Rows of a list.
  static const double tile = 20;

  /// Quote cards.
  static const double card = 28;

  /// Chips and the capture button: fully round.
  static const double pill = 999;

  /// A redaction bar over a private line.
  static const BorderRadius bar = BorderRadius.all(Radius.circular(4));
}

/// The two typefaces, bundled as assets.
abstract final class AppFonts {
  /// Every quote: somebody's words.
  static const String quote = 'InstrumentSerif';

  /// Everything that is not somebody's words.
  static const String ui = 'InterTight';
}
