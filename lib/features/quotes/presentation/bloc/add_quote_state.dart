part of 'add_quote_bloc.dart';

/// The add screen: the names it offers, the saved people (for their colours
/// and for suggestions), and where saving stands.
@freezed
abstract class AddQuoteState with _$AddQuoteState {
  /// Creates the state.
  const factory({
    @Default([]) List<PersonName> recentSpeakers,
    @Default(PeopleDirectory.empty) PeopleDirectory people,
    @Default(AddQuoteStatus.editing()) AddQuoteStatus status,
  }) = _AddQuoteState;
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
