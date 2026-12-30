part of 'deck_bloc.dart';

/// Every state of the deck.
@freezed
sealed class DeckState with _$DeckState {
  /// Dealing for the first time.
  const factory loading() = DeckLoading;

  /// Nothing to deal: no quotes, or only private ones. [saved] counts them.
  const factory empty({required int saved}) = DeckEmpty;

  /// The [cards] in order, with [position] the one in front. [saved] counts
  /// every quote, [today] is the day it was dealt and [people] colour the
  /// cards. [problem] is set when the last change could not be saved.
  const factory ready({
    required NonEmptyList<Quote> cards,
    required int position,
    required int saved,
    required CalendarDate today,
    @Default(PeopleDirectory.empty) PeopleDirectory people,
    @Default(None()) Option<DeckFailure> problem,
  }) = DeckReady;

  /// Dealing failed; dispatch [DeckEvent.started] to retry.
  const factory error(DeckFailure failure) = DeckError;
}

/// The cards as they stack, worked out from a [DeckReady].
extension DeckReadyView on DeckReady {
  /// The card in front.
  Quote get top => cards.items[position];

  /// The cards from the front, the one in front first: at most [count].
  List<Quote> upcoming(int count) => [
    for (var i = 0; i < count && i < cards.length; i++)
      cards.items[(position + i) % cards.length],
  ];
}
