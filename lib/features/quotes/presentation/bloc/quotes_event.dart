part of 'quotes_bloc.dart';

/// Inputs to [QuotesBloc].
@freezed
sealed class QuotesEvent with _$QuotesEvent {
  /// Load, or reload after an error or after a quote was added.
  const factory started() = QuotesStarted;

  /// The search box now holds [text].
  const factory searchChanged(String text) = QuotesSearchChanged;

  /// Mark [quote] as a favourite, or no longer.
  const factory favoriteToggled(Quote quote) = QuotesFavoriteToggled;

  /// Delete [quote] for good (the screen has already asked).
  const factory deleted(Quote quote) = QuotesDeleted;
}
