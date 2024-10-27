part of 'quotes_bloc.dart';

@freezed
class QuotesEvent with _$QuotesEvent {
  const factory QuotesEvent.addQuoteClicked() = _AddQuoteClicked;
  const factory QuotesEvent.cancelAddingQuote() = _CancelAddingQuote;
  const factory QuotesEvent.addQuote({required Quote quote}) = _AddQuote;
}
