import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quotability/features/quotes/domain/value_objects/bounded_text.dart';
import 'package:quotability/features/quotes/domain/value_objects/person_name.dart';
import 'package:quotability/features/quotes/domain/value_objects/quote_words.dart';
import 'package:quotability/features/quotes/domain/value_objects/speech_verb.dart';

part 'turn.freezed.dart';

/// One line of a quote: the [words], and optionally who said them, how, and
/// to whom. A one-liner has one turn; a back-and-forth has several.
@freezed
abstract class Turn with _$Turn {
  /// Creates a turn from already-validated parts.
  const factory({
    required QuoteWords words,
    @Default(None()) Option<PersonName> speaker,
    @Default(None()) Option<SpeechVerb> verb,
    @Default(None()) Option<PersonName> saidTo,
  }) = _Turn;

  const new _();

  /// Everything a search looks through in this turn.
  Iterable<String> get searchableText => [
    words.value,
    if (speaker case Some(:final value)) value.value,
    if (saidTo case Some(:final value)) value.value,
  ];

  /// Whether a word of this turn starts with [query].
  bool matches(SearchText query) =>
      searchableText.any((text) => query.finds(SearchText.of(text)));
}

/// The turn made of these raw parts, or `None` when any part is not valid.
/// A part that is `None` was left out.
Option<Turn> parseTurn({
  required String words,
  required Option<String> speaker,
  required Option<String> verb,
  required Option<String> saidTo,
}) => QuoteWords.create(words).toOption().flatMap(
  (words) => optionalPart(speaker, PersonName.create).flatMap(
    (speaker) => optionalPart(verb, SpeechVerb.create).flatMap(
      (verb) => optionalPart(saidTo, PersonName.create).map(
        (saidTo) =>
            Turn(words: words, speaker: speaker, verb: verb, saidTo: saidTo),
      ),
    ),
  ),
);
