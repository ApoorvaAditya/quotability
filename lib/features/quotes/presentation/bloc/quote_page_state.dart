part of 'quote_page_bloc.dart';

/// Every state of the quote page.
@freezed
sealed class QuotePageState with _$QuotePageState {
  /// Loading for the first time.
  const factory loading() = QuotePageLoading;

  /// Every quote, newest first, so the page can move to the one said before
  /// or after; [people] colour who said what. [problem] is set when the last
  /// change could not be saved.
  const factory ready({
    required IList<Quote> quotes,
    @Default(PeopleDirectory.empty) PeopleDirectory people,
    @Default(None()) Option<QuotesFailure> problem,
  }) = QuotePageReady;

  /// The quote shown was deleted: the page closes.
  const factory deleted() = QuotePageDeletedState;

  /// Loading failed; dispatch [QuotePageEvent.started] to retry.
  const factory error(QuotesFailure failure) = QuotePageError;
}
