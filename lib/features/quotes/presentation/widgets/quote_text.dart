import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/people/presentation/widgets/person_hue.dart';
import 'package:quotability/features/quotes/domain/value_objects/person_name.dart';
import 'package:quotability/features/quotes/domain/value_objects/speech_verb.dart';
import 'package:quotability/theme/app_tokens.dart';

/// How a verb sets its line: "yelled" is loud, "whispered" is quiet, "sang"
/// is sung. Every other verb, and no verb, is plain; the word itself still
/// shows in the attribution ("Sam deadpanned").
enum VerbStyle {
  /// Upright serif.
  plain,

  /// Heavy capitals in the sans, a little smaller.
  loud,

  /// Small serif italic, a little faded.
  quiet,

  /// Serif italic.
  sung;

  static const Map<String, VerbStyle> _byVerb = {
    'yelled': loud,
    'shouted': loud,
    'screamed': loud,
    'gritó': loud,
    'grito': loud,
    'whispered': quiet,
    'muttered': quiet,
    'mumbled': quiet,
    'susurró': quiet,
    'susurro': quiet,
    'murmuró': quiet,
    'murmuro': quiet,
    'sang': sung,
    'cantó': sung,
    'canto': sung,
  };

  /// The style of [verb]; plain when there is none or it is not known.
  static VerbStyle of(Option<SpeechVerb> verb) => switch (verb) {
    None() => plain,
    Some(:final value) => _byVerb[SearchText.of(value.value).folded] ?? plain,
  };
}

/// The sizes a quote is set at, by how long it is: short lines are big.
abstract final class QuoteSizes {
  /// Up to 40 characters.
  static const double extraLarge = 56;

  /// Up to 90 characters.
  static const double large = 40;

  /// Up to 180 characters.
  static const double medium = 28;

  /// Longer.
  static const double small = 22;

  /// The size for words [length] characters long.
  static double forLength(int length) => switch (length) {
    <= 40 => extraLarge,
    <= 90 => large,
    <= 180 => medium,
    _ => small,
  };
}

/// The text style of a quote set at [size] in [color], changed by
/// [verbStyle].
TextStyle quoteTextStyle({
  required double size,
  required Color color,
  VerbStyle verbStyle = VerbStyle.plain,
}) => switch (verbStyle) {
  VerbStyle.plain => TextStyle(
    fontFamily: AppFonts.quote,
    fontSize: size,
    height: 1.05,
    color: color,
  ),
  VerbStyle.loud => TextStyle(
    fontFamily: AppFonts.ui,
    fontWeight: FontWeight.w800,
    fontVariations: const [FontVariation.weight(800)],
    fontSize: size * 0.8,
    height: 1.05,
    color: color,
  ),
  VerbStyle.quiet => TextStyle(
    fontFamily: AppFonts.quote,
    fontStyle: FontStyle.italic,
    fontSize: size * 0.72,
    height: 1.1,
    color: color.withValues(alpha: 0.75),
  ),
  VerbStyle.sung => TextStyle(
    fontFamily: AppFonts.quote,
    fontStyle: FontStyle.italic,
    fontSize: size,
    height: 1.05,
    color: color,
  ),
};

/// The words of a line, already put in quotation marks by the caller, set by
/// their verb: in capitals when loud.
class QuoteText extends StatelessWidget {
  /// Creates the text.
  const new(
    this.text, {
    required this.style,
    required this.verbStyle,
    this.textAlign,
    super.key,
  });

  /// What to show.
  final String text;

  /// From [quoteTextStyle].
  final TextStyle style;

  /// How the line was said.
  final VerbStyle verbStyle;

  /// Which side the line sits on; the text direction's start by default.
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) => Text(
    switch (verbStyle) {
      VerbStyle.loud => text.toUpperCase(),
      VerbStyle.plain || VerbStyle.quiet || VerbStyle.sung => text,
    },
    style: style,
    textAlign: textAlign,
  );
}

/// The colour of [speaker]: the colour of the saved person of that name, or
/// `None` when nobody is named or the name is not saved as a person yet.
Option<PersonHue> hueOf(Option<PersonName> speaker, PeopleDirectory people) =>
    speaker
        .flatMap((name) => people.personCalled(name.value))
        .map((person) => person.color.hue);
