part of 'quote_page_bloc.dart';

/// Inputs to [QuotePageBloc].
@freezed
sealed class QuotePageEvent with _$QuotePageEvent {
  /// Load, after an error, or again after another screen closes.
  const factory started() = QuotePageStarted;

  /// Make [quote] a favourite, or no longer.
  const factory favoriteToggled(Quote quote) = QuotePageFavoriteToggled;

  /// Delete [quote] for good (the screen has already asked).
  const factory deleted(Quote quote) = QuotePageDeleted;
}
