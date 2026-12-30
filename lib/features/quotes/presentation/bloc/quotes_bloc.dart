import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/people/application/people_use_cases.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/quotes/application/delete_quote.dart';
import 'package:quotability/features/quotes/application/get_quotes.dart';
import 'package:quotability/features/quotes/application/update_quote.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';

part 'quotes_bloc.freezed.dart';
part 'quotes_event.dart';
part 'quotes_state.dart';

/// The list of quotes: loading, searching, favouriting and deleting.
@injectable
class QuotesBloc extends Bloc<QuotesEvent, QuotesState> {
  /// Creates the bloc. Dispatch [QuotesEvent.started] to load.
  new(this._getQuotes, this._updateQuote, this._deleteQuote, this._getPeople)
    : super(const QuotesState.initial()) {
    on<QuotesEvent>(_onEvent, transformer: sequential());
  }

  final GetQuotes _getQuotes;
  final UpdateQuote _updateQuote;
  final DeleteQuote _deleteQuote;
  final GetPeople _getPeople;

  Future<void> _onEvent(QuotesEvent event, Emitter<QuotesState> emit) =>
      switch (event) {
        QuotesStarted() => _onStarted(emit),
        QuotesSearchChanged(:final text) => _onSearchChanged(text, emit),
        QuotesFavoriteToggled(:final quote) => _onFavoriteToggled(quote, emit),
        QuotesDeleted(:final quote) => _onDeleted(quote, emit),
      };

  SearchText get _query => switch (state) {
    QuotesLoaded(:final query) => query,
    QuotesInitial() ||
    QuotesLoading() ||
    QuotesEmpty() ||
    QuotesError() => SearchText.of(''),
  };

  Future<void> _onStarted(Emitter<QuotesState> emit) async {
    final query = _query;
    if (state case QuotesInitial() || QuotesError()) {
      emit(const QuotesState.loading());
    }
    final result = await _getQuotes(const NoParams());
    // People only colour the list: without them it still shows the quotes.
    final people = PeopleDirectory(
      (await _getPeople(const NoParams())).getOrElse((_) => const []),
    );
    emit(
      result.match(
        QuotesState.error,
        (quotes) => _listOf(quotes, query, people),
      ),
    );
  }

  Future<void> _onSearchChanged(String text, Emitter<QuotesState> emit) async {
    if (state case final QuotesLoaded loaded) {
      emit(loaded.copyWith(query: SearchText.of(text), problem: const None()));
    }
  }

  Future<void> _onFavoriteToggled(
    Quote quote,
    Emitter<QuotesState> emit,
  ) async {
    final result = await _updateQuote(
      quote.copyWith(isFavorite: !quote.isFavorite),
    );
    _afterChange(
      result.map(
        (updated) => [
          for (final existing in _quotes)
            if (existing.id == updated.id) updated else existing,
        ],
      ),
      emit,
    );
  }

  Future<void> _onDeleted(Quote quote, Emitter<QuotesState> emit) async {
    final result = await _deleteQuote(quote.id);
    _afterChange(
      result.map((_) => [..._quotes.where((q) => q.id != quote.id)]),
      emit,
    );
  }

  List<Quote> get _quotes => switch (state) {
    QuotesLoaded(:final quotes) => quotes.items,
    QuotesInitial() ||
    QuotesLoading() ||
    QuotesEmpty() ||
    QuotesError() => const [],
  };

  /// Shows the changed list, or keeps the last one and reports the failure.
  void _afterChange(
    Either<QuotesFailure, List<Quote>> result,
    Emitter<QuotesState> emit,
  ) => emit(
    result.match(
      (failure) => switch (state) {
        final QuotesLoaded loaded => loaded.copyWith(problem: Some(failure)),
        QuotesInitial() ||
        QuotesLoading() ||
        QuotesEmpty() ||
        QuotesError() => QuotesState.error(failure),
      },
      (quotes) => _listOf(quotes, _query, _people),
    ),
  );

  PeopleDirectory get _people => switch (state) {
    QuotesLoaded(:final people) => people,
    QuotesInitial() ||
    QuotesLoading() ||
    QuotesEmpty() ||
    QuotesError() => PeopleDirectory.empty,
  };

  static QuotesState _listOf(
    List<Quote> quotes,
    SearchText query,
    PeopleDirectory people,
  ) => NonEmptyList.fromList(quotes).match(
    QuotesState.empty,
    (quotes) =>
        QuotesState.loaded(quotes: quotes, query: query, people: people),
  );
}
