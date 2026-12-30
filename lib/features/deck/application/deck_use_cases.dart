import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/deck/domain/deck_order.dart';
import 'package:quotability/features/deck/domain/failures/deck_failure.dart';
import 'package:quotability/features/deck/domain/repositories/i_deck_history_repository.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';
import 'package:quotability/features/quotes/domain/repositories/i_quotes_repository.dart';

/// A dealt deck: the `cards` in the order to show them, how many quotes are
/// `saved` in all (private ones too, which the deck leaves out), and the day
/// it was dealt, `today`, to say how long ago a card was said.
typedef Deal = ({List<Quote> cards, int saved, CalendarDate today});

/// Deals the deck: every saved quote, in [orderDeck]'s order. Each call
/// shuffles again.
@injectable
class GetDeck implements UseCase<DeckFailure, Deal, NoParams> {
  /// Creates the use case.
  const new(this._quotes, this._history, this._clock, this._random);

  final IQuotesRepository _quotes;
  final IDeckHistoryRepository _history;
  final Clock _clock;
  final RandomSource _random;

  @override
  Future<Either<DeckFailure, Deal>> call(NoParams params) async {
    final quotes = await _quotes.getQuotes();
    switch (quotes) {
      case Left(value: QuotesStorageFailure()):
        return left(const DeckFailure.storage());
      case Right(value: final quotes):
        // Without the history the deck still deals, just less cleverly.
        final lastSeen = (await _history.getLastSeen()).getOrElse(
          (_) => const {},
        );
        final now = _clock.now();
        final today = CalendarDate.of(now);
        return right((
          cards: orderDeck(
            quotes: quotes,
            today: today,
            now: now,
            lastSeen: lastSeen,
            random: _random,
          ),
          saved: quotes.length,
          today: today,
        ));
    }
  }
}

/// Records that the deck showed a quote now, so a favourite rests a while.
@injectable
class MarkQuoteSeen implements UseCase<DeckFailure, Unit, UniqueId> {
  /// Creates the use case.
  const new(this._history, this._clock);

  final IDeckHistoryRepository _history;
  final Clock _clock;

  @override
  Future<Either<DeckFailure, Unit>> call(UniqueId params) =>
      _history.markSeen(params, _clock.now());
}
