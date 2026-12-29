part of 'add_quote_bloc.dart';

/// Inputs to [AddQuoteBloc].
@freezed
sealed class AddQuoteEvent with _$AddQuoteEvent {
  /// Load the names to offer.
  const factory started() = AddQuoteStarted;

  /// Save [quote], which is already valid.
  const factory saved(NewQuote quote) = AddQuoteSaved;
}
