import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:quotability/features/people/domain/entities/person.dart';
import 'package:quotability/features/people/domain/value_objects/person_color.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/domain/entities/turn.dart';
import 'package:quotability/features/quotes/domain/value_objects/person_name.dart';
import 'package:quotability/features/quotes/domain/value_objects/place_label.dart';
import 'package:quotability/features/quotes/domain/value_objects/quote_situation.dart';
import 'package:quotability/features/quotes/domain/value_objects/quote_words.dart';
import 'package:quotability/features/quotes/domain/value_objects/speech_verb.dart';
import 'package:quotability/features/quotes/domain/value_objects/tag_name.dart';

/// A valid [HttpUrl]; fails the test if [url] is invalid.
HttpUrl httpUrlOf(String url) =>
    HttpUrl.create(url).getOrElse((f) => fail('$f'));

/// Valid [QuoteWords]; fails the test otherwise.
QuoteWords wordsOf(String text) =>
    QuoteWords.create(text).getOrElse((f) => fail('$f'));

/// A valid [PersonName]; fails the test otherwise.
PersonName nameOf(String text) =>
    PersonName.create(text).getOrElse((f) => fail('$f'));

/// A valid [SpeechVerb]; fails the test otherwise.
SpeechVerb verbOf(String text) =>
    SpeechVerb.create(text).getOrElse((f) => fail('$f'));

/// A valid [TagName]; fails the test otherwise.
TagName tagOf(String text) => TagName.create(text).getOrElse((f) => fail('$f'));

/// A valid [PlaceLabel]; fails the test otherwise.
PlaceLabel placeOf(String text) =>
    PlaceLabel.create(text).getOrElse((f) => fail('$f'));

/// A valid [QuoteSituation]; fails the test otherwise.
QuoteSituation situationOf(String text) =>
    QuoteSituation.create(text).getOrElse((f) => fail('$f'));

/// A valid [CalendarDate]; fails the test otherwise.
CalendarDate dayOf(String iso) =>
    CalendarDate.parse(iso).getOrElse((f) => fail('$f'));

/// The id made of [byte] repeated, so each test quote has its own.
UniqueId idOf(int byte) => UniqueId.fromBytes(List.filled(16, byte));

/// A turn of [words], optionally said by [speaker].
Turn turnOf(String words, {String? speaker, String? verb, String? saidTo}) =>
    Turn(
      words: wordsOf(words),
      speaker: Option.fromNullable(speaker).map(nameOf),
      verb: Option.fromNullable(verb).map(verbOf),
      saidTo: Option.fromNullable(saidTo).map(nameOf),
    );

/// A quote with id [id], saved at [createdAt] (2026-12-01 by default).
Quote quoteOf(
  int id, {
  List<Turn>? turns,
  String saidOn = '2026-12-01',
  DateTime? createdAt,
  String? place,
  String? situation,
  bool isFavorite = false,
  bool isPrivate = false,
  List<String> tags = const [],
}) {
  final moment = createdAt ?? DateTime.utc(2026, 12, 1, 12);
  final lines = turns ?? [turnOf('Quote number $id', speaker: 'Sam')];
  return Quote(
    id: idOf(id),
    turns: NonEmptyList.of(lines.first, lines.skip(1).toList()),
    saidOn: dayOf(saidOn),
    createdAt: moment,
    updatedAt: moment,
    place: Option.fromNullable(place).map(placeOf),
    situation: Option.fromNullable(situation).map(situationOf),
    isFavorite: isFavorite,
    isPrivate: isPrivate,
    tags: [for (final tag in tags) tagOf(tag)].lock,
  );
}

/// A saved person with id [id], called [name] (and [aliases]).
Person personOf(
  int id,
  String name, {
  PersonColor color = PersonColor.cobalt,
  List<String> aliases = const [],
}) => Person(
  id: idOf(100 + id),
  name: nameOf(name),
  color: color,
  aliases: [for (final alias in aliases) nameOf(alias)].lock,
  createdAt: DateTime.utc(2026, 12),
  updatedAt: DateTime.utc(2026, 12),
);
