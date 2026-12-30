import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quotability/features/quotes/application/add_quote.dart';
import 'package:quotability/features/quotes/domain/entities/turn.dart';
import 'package:quotability/features/quotes/domain/value_objects/person_name.dart';
import 'package:quotability/features/quotes/domain/value_objects/place_label.dart';
import 'package:quotability/features/quotes/domain/value_objects/quote_situation.dart';
import 'package:quotability/features/quotes/domain/value_objects/quote_words.dart';
import 'package:quotability/features/quotes/domain/value_objects/speech_verb.dart';

part 'quote_draft.freezed.dart';

/// One line of the add form, as typed. [key] keeps its fields in place when
/// another line is removed.
@freezed
abstract class TurnDraft with _$TurnDraft {
  /// Creates a draft line.
  const factory({
    required int key,
    @Default('') String words,
    @Default('') String speaker,
    @Default('') String verb,
    @Default('') String saidTo,
  }) = _TurnDraft;

  const new _();

  /// The valid turn, or `None` while the words are missing or a part is too
  /// long. Parts left empty are left out.
  Option<Turn> get turn => QuoteWords.create(words).toOption().flatMap(
    (words) => optionalText(speaker, PersonName.create).flatMap(
      (speaker) => optionalText(verb, SpeechVerb.create).flatMap(
        (verb) => optionalText(saidTo, PersonName.create).map(
          (saidTo) =>
              Turn(words: words, speaker: speaker, verb: verb, saidTo: saidTo),
        ),
      ),
    ),
  );
}

/// The whole add form, as typed.
@freezed
abstract class QuoteDraft with _$QuoteDraft {
  /// Creates a draft. Starts with one empty line, said on [saidOn].
  const factory({
    required CalendarDate saidOn,
    @Default([TurnDraft(key: 0)]) List<TurnDraft> turns,
    @Default('') String situation,
    @Default('') String place,
    @Default(false) bool isPrivate,
  }) = _QuoteDraft;

  const new _();

  /// The quote to save, or `None` while any line or detail is not valid.
  /// Saving is only offered when this is `Some`.
  Option<NewQuote> get newQuote =>
      Option.sequenceList([for (final draft in turns) draft.turn])
          .flatMap(NonEmptyList.fromList)
          .flatMap(
            (turns) => optionalText(situation, QuoteSituation.create).flatMap(
              (situation) => optionalText(place, PlaceLabel.create).map(
                (place) => NewQuote(
                  turns: turns,
                  saidOn: saidOn,
                  situation: situation,
                  place: place,
                  isPrivate: isPrivate,
                ),
              ),
            ),
          );

  /// The draft with one more, empty line at the end.
  QuoteDraft withNewTurn() => copyWith(
    turns: [
      ...turns,
      TurnDraft(
        key:
            turns.fold(0, (highest, t) => t.key > highest ? t.key : highest) +
            1,
      ),
    ],
  );

  /// The draft with [change] applied to its line [key].
  ///
  /// A change, not a new line, so two edits made in the same frame (a name
  /// tapped right after typing) both land.
  QuoteDraft updateTurn(int key, TurnDraft Function(TurnDraft) change) =>
      copyWith(
        turns: [
          for (final existing in turns)
            if (existing.key == key) change(existing) else existing,
        ],
      );

  /// The draft without the line [key]. The last line cannot be removed.
  QuoteDraft withoutTurn(int key) => turns.length > 1
      ? copyWith(turns: [...turns.where((t) => t.key != key)])
      : this;

  /// Whether anything has been typed, so closing would lose it.
  bool get hasText =>
      situation.trim().isNotEmpty ||
      place.trim().isNotEmpty ||
      turns.any(
        (t) => [
          t.words,
          t.speaker,
          t.verb,
          t.saidTo,
        ].any((text) => text.trim().isNotEmpty),
      );

  /// Whether a line can be removed (there is more than one).
  bool get canRemoveTurn => turns.length > 1;
}

/// `Some(None())` for text left empty, `Some(Some(value))` for valid text,
/// and `None` for text that is there but not valid.
Option<Option<T>> optionalText<T>(
  String text,
  Either<ValueFailure<String>, T> Function(String) create,
) => text.trim().isEmpty
    ? const Some(None())
    : create(text).toOption().map(Some.new);
