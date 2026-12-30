import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quotability/features/quotes/application/add_quote.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/domain/entities/turn.dart';
import 'package:quotability/features/quotes/domain/value_objects/bounded_text.dart';
import 'package:quotability/features/quotes/domain/value_objects/place_label.dart';
import 'package:quotability/features/quotes/domain/value_objects/quote_situation.dart';
import 'package:quotability/features/quotes/domain/value_objects/tag_name.dart';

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

  /// The line [turn] as a draft, at [key].
  factory fromTurn(int key, Turn turn) => TurnDraft(
    key: key,
    words: turn.words.value,
    speaker: turn.speaker.map((name) => name.value).getOrElse(() => ''),
    verb: turn.verb.map((verb) => verb.value).getOrElse(() => ''),
    saidTo: turn.saidTo.map((name) => name.value).getOrElse(() => ''),
  );

  /// The valid turn, or `None` while the words are missing or a part is too
  /// long. Parts left empty are left out.
  Option<Turn> get turn => parseTurn(
    words: words,
    speaker: _typed(speaker),
    verb: _typed(verb),
    saidTo: _typed(saidTo),
  );
}

/// The whole capture form, as typed: a new quote, or a saved one being
/// edited.
@freezed
abstract class QuoteDraft with _$QuoteDraft {
  /// Creates a draft. Starts with one empty line, said on [saidOn].
  const factory({
    required CalendarDate saidOn,
    @Default(IListConst([TurnDraft(key: 0)])) IList<TurnDraft> turns,
    @Default('') String situation,
    @Default('') String place,
    @Default(false) bool isPrivate,
    @Default(IListConst<TagName>([])) IList<TagName> tags,
  }) = _QuoteDraft;

  const new _();

  /// The saved [quote], ready to edit.
  factory fromQuote(Quote quote) => QuoteDraft(
    saidOn: quote.saidOn,
    turns: [
      for (final (index, turn) in quote.turns.items.indexed)
        TurnDraft.fromTurn(index, turn),
    ].lock,
    situation: quote.situation.map((value) => value.value).getOrElse(() => ''),
    place: quote.place.map((value) => value.value).getOrElse(() => ''),
    isPrivate: quote.isPrivate,
    tags: quote.tags,
  );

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
                  tags: tags,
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
    ].lock,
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
        ].lock,
      );

  /// The draft without the line [key]. The last line cannot be removed.
  QuoteDraft withoutTurn(int key) => turns.length > 1
      ? copyWith(turns: turns.removeWhere((t) => t.key == key))
      : this;

  /// Whether anything has been typed, so closing would lose it.
  bool get hasText =>
      tags.isNotEmpty ||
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

  /// The draft with the tag typed as [text], unless it is not a valid tag or
  /// is already there.
  QuoteDraft withTag(String text) => TagName.create(text).match(
    (_) => this,
    (tag) => tags.any(tag.isSameAs) ? this : copyWith(tags: tags.add(tag)),
  );

  /// The draft without [tag].
  QuoteDraft withoutTag(TagName tag) => copyWith(tags: tags.remove(tag));

  /// Whether a line can be removed (there is more than one).
  bool get canRemoveTurn => turns.length > 1;
}

/// [optionalPart] for typed text, where text left empty was left out.
Option<Option<T>> optionalText<T>(
  String text,
  Either<ValueFailure<String>, T> Function(String) create,
) => optionalPart(_typed(text), create);

/// The typed [text], or `None` when it was left empty.
Option<String> _typed(String text) =>
    text.trim().isEmpty ? const None() : Some(text);
