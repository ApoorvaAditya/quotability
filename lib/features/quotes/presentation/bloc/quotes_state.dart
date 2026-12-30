part of 'quotes_bloc.dart';

/// Every state the quotes screen can be in.
@freezed
sealed class QuotesState with _$QuotesState {
  /// Nothing requested yet.
  const factory initial() = QuotesInitial;

  /// Loading.
  const factory loading() = QuotesLoading;

  /// Loaded, and no quote has been saved yet.
  const factory empty() = QuotesEmpty;

  /// The saved [quotes] (at least one), newest first, and what is being
  /// searched for. [problem] is set when the last change could not be saved;
  /// the list then still shows what is stored.
  const factory loaded({
    required NonEmptyList<Quote> quotes,
    required SearchText query,
    @Default(PeopleDirectory.empty) PeopleDirectory people,
    @Default(None()) Option<QuotesFailure> problem,
  }) = QuotesLoaded;

  /// Loading failed; dispatch [QuotesEvent.started] to retry.
  const factory error(QuotesFailure failure) = QuotesError;

  const new _();

  /// The quotes that match the search, newest first. Empty when nothing
  /// matches.
  List<Quote> get visibleQuotes => switch (this) {
    QuotesLoaded(:final quotes, :final query) => [
      ...quotes.items.where((quote) => quote.matches(query)),
    ],
    QuotesInitial() ||
    QuotesLoading() ||
    QuotesEmpty() ||
    QuotesError() => const [],
  };
}
