import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/people/application/get_people.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/quotes/application/delete_quote.dart';
import 'package:quotability/features/quotes/application/get_quotes.dart';
import 'package:quotability/features/quotes/application/update_quote.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';

part 'quote_page_bloc.freezed.dart';
part 'quote_page_event.dart';
part 'quote_page_state.dart';

/// One quote on its own page, with the ones said before and after it a
/// swipe away: loads them, toggles a favourite and deletes.
@injectable
class QuotePageBloc extends Bloc<QuotePageEvent, QuotePageState> {
  /// Creates the bloc. Dispatch [QuotePageEvent.started] to load.
  new(this._getQuotes, this._updateQuote, this._deleteQuote, this._getPeople)
    : super(const QuotePageState.loading()) {
    on<QuotePageEvent>(_onEvent, transformer: sequential());
  }

  final GetQuotes _getQuotes;
  final UpdateQuote _updateQuote;
  final DeleteQuote _deleteQuote;
  final GetPeople _getPeople;

  Future<void> _onEvent(QuotePageEvent event, Emitter<QuotePageState> emit) =>
      switch (event) {
        QuotePageStarted() => _load(emit),
        QuotePageFavoriteToggled(:final quote) => _toggle(quote, emit),
        QuotePageDeleted(:final quote) => _delete(quote, emit),
      };

  Future<void> _load(Emitter<QuotePageState> emit) async {
    if (state case QuotePageError()) emit(const QuotePageState.loading());
    final quotes = await _getQuotes(const NoParams());
    // People only colour the names: without them the quote still shows.
    final people = PeopleDirectory.of(
      (await _getPeople(const NoParams())).getOrElse((_) => const []),
    );
    emit(
      quotes.match(
        QuotePageState.error,
        (quotes) => QuotePageState.ready(quotes: quotes.lock, people: people),
      ),
    );
  }

  Future<void> _toggle(Quote quote, Emitter<QuotePageState> emit) async {
    if (state case final QuotePageReady ready) {
      final result = await _updateQuote(quote.toggledFavorite());
      emit(
        result.match(
          (failure) => ready.copyWith(problem: Some(failure)),
          (updated) => ready.copyWith(
            quotes: [
              for (final q in ready.quotes)
                if (q.id == updated.id) updated else q,
            ].lock,
            problem: const None(),
          ),
        ),
      );
    }
  }

  Future<void> _delete(Quote quote, Emitter<QuotePageState> emit) async {
    if (state case final QuotePageReady ready) {
      final result = await _deleteQuote(quote.id);
      emit(
        result.match(
          (failure) => ready.copyWith(problem: Some(failure)),
          (_) => const QuotePageState.deleted(),
        ),
      );
    }
  }
}
