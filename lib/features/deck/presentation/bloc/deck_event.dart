part of 'deck_bloc.dart';

/// Inputs to [DeckBloc].
@freezed
sealed class DeckEvent with _$DeckEvent {
  /// Deal the deck: on opening, after an error, or after coming back from
  /// another screen (keeps showing the last deck while it deals).
  const factory started() = DeckStarted;

  /// Show the next card (swiped away), or the first again after the last.
  const factory next() = DeckNext;

  /// Deal again in a new order.
  const factory shuffled() = DeckShuffled;

  /// Make [quote] a favourite, or no longer.
  const factory favoriteToggled(Quote quote) = DeckFavoriteToggled;
}
