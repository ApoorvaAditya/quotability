part of 'quotes_bloc.dart';

@freezed
sealed class QuotesEvent with _$QuotesEvent {
  const factory QuotesEvent.addQuoteClicked() = QuotesEventAddQuoteClicked;
  const factory QuotesEvent.addQuoteFormChanged({
    required String quote,
    required String sayer,
    required String verb,
    required String saidTo,
    required String context,
  }) = QuotesEventAddQuoteFormChanged;
  const factory QuotesEvent.addQuoteCancelClicked() =
      QuotesEventAddQuoteCancelClicked;
  const factory QuotesEvent.addQuoteCancelCompleted() =
      QuotesEventAddQuoteCancelCompleted;
  const factory QuotesEvent.addQuoteConfirmClicked({
    required Quote quote,
  }) = QuotesEventAddQuoteConfirmClicked;
  const factory QuotesEvent.addQuoteConfirmCompleted({required Quote quote}) =
      QuotesEventAddQuoteConfirmCompleted;
}
