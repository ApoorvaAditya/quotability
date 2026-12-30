import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/deck/application/get_deck.dart';
import 'package:quotability/features/deck/application/mark_quote_seen.dart';
import 'package:quotability/features/deck/domain/failures/deck_failure.dart';
import 'package:quotability/features/people/application/get_people.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/quotes/application/update_quote.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';

part 'deck_bloc.freezed.dart';
part 'deck_event.dart';
part 'deck_state.dart';

/// The deck on the home screen: deals the quotes, moves to the next card,
/// shuffles and toggles favourites. Each card in front is recorded as seen.
@injectable
class DeckBloc extends Bloc<DeckEvent, DeckState> {
  /// Creates the bloc. Dispatch [DeckEvent.started] to deal.
  new(this._getDeck, this._markSeen, this._updateQuote, this._getPeople)
    : super(const DeckState.loading()) {
    on<DeckEvent>(_onEvent, transformer: sequential());
  }

  final GetDeck _getDeck;
  final MarkQuoteSeen _markSeen;
  final UpdateQuote _updateQuote;
  final GetPeople _getPeople;

  Future<void> _onEvent(DeckEvent event, Emitter<DeckState> emit) =>
      switch (event) {
        DeckStarted() || DeckShuffled() => _deal(emit),
        DeckNext() => _next(emit),
        DeckFavoriteToggled(:final quote) => _toggleFavorite(quote, emit),
      };

  Future<void> _deal(Emitter<DeckState> emit) async {
    if (state case DeckError()) emit(const DeckState.loading());
    final deal = await _getDeck(const NoParams());
    // People only colour the cards: without them the deck still deals.
    final people = PeopleDirectory(
      (await _getPeople(const NoParams())).getOrElse((_) => const []),
    );
    switch (deal) {
      case Left(:final value):
        emit(DeckState.error(value));
      case Right(value: (:final cards, :final saved, :final today)):
        switch (NonEmptyList.fromList(cards)) {
          case None():
            emit(DeckState.empty(saved: saved));
          case Some(value: final cards):
            emit(
              DeckState.ready(
                cards: cards,
                position: 0,
                saved: saved,
                today: today,
                people: people,
              ),
            );
            await _seen(cards.first);
        }
    }
  }

  Future<void> _next(Emitter<DeckState> emit) async {
    if (state case final DeckReady ready) {
      final next = ready.copyWith(
        position: (ready.position + 1) % ready.cards.length,
        problem: const None(),
      );
      emit(next);
      await _seen(next.top);
    }
  }

  Future<void> _toggleFavorite(Quote quote, Emitter<DeckState> emit) async {
    if (state case final DeckReady ready) {
      final result = await _updateQuote(
        quote.copyWith(isFavorite: !quote.isFavorite),
      );
      emit(
        result.match(
          (_) => ready.copyWith(problem: const Some(DeckFailure.storage())),
          (updated) => ready.copyWith(
            cards: NonEmptyList.of(_replace(ready.cards.first, updated), [
              for (final card in ready.cards.items.skip(1))
                _replace(card, updated),
            ]),
            problem: const None(),
          ),
        ),
      );
    }
  }

  static Quote _replace(Quote card, Quote updated) =>
      card.id == updated.id ? updated : card;

  /// Seen is only a hint for the next deal: a failure to record it is not
  /// worth reporting.
  Future<void> _seen(Quote quote) async {
    final _ = await _markSeen(quote.id);
  }
}
