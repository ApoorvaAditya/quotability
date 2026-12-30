import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/domain/entities/turn.dart';
import 'package:quotability/features/quotes/domain/value_objects/person_name.dart';
import 'package:quotability/features/quotes/domain/value_objects/place_label.dart';
import 'package:quotability/features/quotes/domain/value_objects/quote_situation.dart';
import 'package:quotability/features/quotes/domain/value_objects/quote_words.dart';
import 'package:quotability/features/quotes/domain/value_objects/speech_verb.dart';
import 'package:quotability/features/quotes/domain/value_objects/tag_name.dart';

part 'quote_model.freezed.dart';
part 'quote_model.g.dart';

/// Storage representation of a [Turn]. Raw and unvalidated: `null` means the
/// part was left out.
@freezed
abstract class TurnModel with _$TurnModel {
  /// Creates a model from raw fields.
  const factory({
    required String words,
    String? speaker,
    String? verb,
    String? saidTo,
  }) = _TurnModel;

  const new _();

  /// Builds a model from a domain [turn]. Cannot fail.
  factory fromDomain(Turn turn) => TurnModel(
    words: turn.words.value,
    speaker: turn.speaker.map((name) => name.value).toNullable(),
    verb: turn.verb.map((verb) => verb.value).toNullable(),
    saidTo: turn.saidTo.map((name) => name.value).toNullable(),
  );

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$TurnModelFromJson(json);

  /// Validates the raw data. `None` when any part is invalid.
  Option<Turn> toDomain() => QuoteWords.create(words).toOption().flatMap(
    (words) => _optional(speaker, PersonName.create).flatMap(
      (speaker) => _optional(verb, SpeechVerb.create).flatMap(
        (verb) => _optional(saidTo, PersonName.create).map(
          (saidTo) =>
              Turn(words: words, speaker: speaker, verb: verb, saidTo: saidTo),
        ),
      ),
    ),
  );
}

/// Storage representation of a [Quote]. Raw and unvalidated.
///
/// The field names and the formats of the values are what is on disk (and,
/// later, what is synced): change them only with a storage migration.
@freezed
abstract class QuoteModel with _$QuoteModel {
  /// Creates a model from raw fields.
  const factory({
    required String id,
    required List<TurnModel> turns,
    required String saidOn,
    required String createdAt,
    required String updatedAt,
    String? situation,
    String? place,
    @Default(false) bool isFavorite,
    @Default(false) bool isPrivate,
    @Default([]) List<String> tags,
  }) = _QuoteModel;

  const new _();

  /// Builds a model from a domain [quote]. Cannot fail. Moments are stored in
  /// UTC.
  factory fromDomain(Quote quote) => QuoteModel(
    id: quote.id.value,
    turns: [for (final turn in quote.turns.items) TurnModel.fromDomain(turn)],
    saidOn: quote.saidOn.iso,
    createdAt: quote.createdAt.toUtc().toIso8601String(),
    updatedAt: quote.updatedAt.toUtc().toIso8601String(),
    situation: quote.situation.map((value) => value.value).toNullable(),
    place: quote.place.map((value) => value.value).toNullable(),
    isFavorite: quote.isFavorite,
    isPrivate: quote.isPrivate,
    tags: [for (final tag in quote.tags) tag.value],
  );

  /// Decodes a model from JSON. Entries saved before tags existed have none.
  factory fromJson(Map<String, dynamic> json) => _$QuoteModelFromJson(json);

  /// Validates the raw data. `None` when any part is invalid, including a
  /// quote without turns.
  Option<Quote> toDomain() => UniqueId.create(id).toOption().flatMap(
    (id) => _turnsOf(turns).flatMap(
      (turns) => CalendarDate.parse(saidOn).toOption().flatMap(
        (saidOn) => _momentOf(createdAt).flatMap(
          (createdAt) => _momentOf(updatedAt).flatMap(
            (updatedAt) => _optional(situation, QuoteSituation.create).flatMap(
              (situation) => _optional(place, PlaceLabel.create).flatMap(
                (place) => _tagsOf(tags).map(
                  (tags) => Quote(
                    id: id,
                    turns: turns,
                    saidOn: saidOn,
                    createdAt: createdAt,
                    updatedAt: updatedAt,
                    situation: situation,
                    place: place,
                    isFavorite: isFavorite,
                    isPrivate: isPrivate,
                    tags: tags,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );

  static Option<NonEmptyList<Turn>> _turnsOf(List<TurnModel> models) =>
      Option.sequenceList([for (final model in models) model.toDomain()])
          .flatMap(NonEmptyList.fromList);

  static Option<List<TagName>> _tagsOf(List<String> raw) => Option.sequenceList(
    [for (final tag in raw) TagName.create(tag).toOption()],
  );

  static Option<DateTime> _momentOf(String raw) =>
      Option.fromNullable(DateTime.tryParse(raw));
}

/// `Some(None())` for a part that was left out (`null`), `Some(Some(value))`
/// for a valid one, and `None` for one that is there but invalid.
Option<Option<T>> _optional<T>(
  String? raw,
  Either<ValueFailure<String>, T> Function(String) create,
) => switch (raw) {
  null => const Some(None()),
  final String text => create(text).toOption().map(Some.new),
};
