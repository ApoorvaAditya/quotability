import 'package:quotability/features/people/domain/value_objects/person_color.dart';
import 'package:quotability/theme/app_tokens.dart';

/// The theme's colour for a saved person's [PersonColor].
extension PersonColorHue on PersonColor {
  /// The hue to draw with.
  PersonHue get hue => switch (this) {
    PersonColor.tomato => PersonHue.tomato,
    PersonColor.cobalt => PersonHue.cobalt,
    PersonColor.pink => PersonHue.pink,
    PersonColor.lime => PersonHue.lime,
    PersonColor.sun => PersonHue.sun,
    PersonColor.teal => PersonHue.teal,
    PersonColor.plum => PersonHue.plum,
    PersonColor.orange => PersonHue.orange,
    PersonColor.sky => PersonHue.sky,
    PersonColor.forest => PersonHue.forest,
  };
}
