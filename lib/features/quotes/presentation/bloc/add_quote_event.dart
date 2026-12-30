part of 'add_quote_bloc.dart';

/// Inputs to [AddQuoteBloc].
@freezed
sealed class AddQuoteEvent with _$AddQuoteEvent {
  /// Load the names and tags to offer; with [editing], also the saved quote
  /// with that id (as it is in the address, so it may not be a valid id), to
  /// edit it.
  const factory started({@Default(None()) Option<String> editing}) =
      AddQuoteStarted;

  /// Save [quote], which is already valid: as a new quote, or over the one
  /// being edited.
  const factory saved(NewQuote quote) = AddQuoteSaved;
}
