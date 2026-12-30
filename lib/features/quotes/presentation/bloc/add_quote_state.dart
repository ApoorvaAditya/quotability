part of 'add_quote_bloc.dart';

/// The capture screen: what it captures ([target]), the names and tags it
/// offers, the saved people (for their colours and for suggestions), and
/// where saving stands.
@freezed
abstract class AddQuoteState with _$AddQuoteState {
  /// Creates the state.
  const factory({
    @Default(AddQuoteTarget.newQuote()) AddQuoteTarget target,
    @Default(IListConst<PersonName>([])) IList<PersonName> recentSpeakers,
    @Default(IListConst<TagName>([])) IList<TagName> knownTags,
    @Default(PeopleDirectory.empty) PeopleDirectory people,
    @Default(AddQuoteStatus.editing()) AddQuoteStatus status,
  }) = _AddQuoteState;
}

/// What the screen captures.
@freezed
sealed class AddQuoteTarget with _$AddQuoteTarget {
  /// A new quote.
  const factory newQuote() = AddQuoteNew;

  /// A saved quote, still being loaded.
  const factory loading() = AddQuoteLoading;

  /// The saved [quote], to change.
  const factory editing(Quote quote) = AddQuoteEditingQuote;

  /// The quote to edit is not saved (any more).
  const factory missing() = AddQuoteMissing;

  /// The quote to edit could not be read.
  const factory unavailable(QuotesFailure failure) = AddQuoteUnavailable;
}

/// Where saving stands.
@freezed
sealed class AddQuoteStatus with _$AddQuoteStatus {
  /// Waiting for input.
  const factory editing() = AddQuoteEditing;

  /// Saving.
  const factory saving() = AddQuoteSaving;

  /// [quote] was saved; the screen closes.
  const factory saved(Quote quote) = AddQuoteDone;

  /// Saving failed. What was typed stays, so saving again is one tap.
  const factory failed(QuotesFailure failure) = AddQuoteFailed;
}
