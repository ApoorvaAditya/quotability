part of 'quotes_bloc.dart';

@freezed
class QuotesEvent with _$QuotesEvent {
  const factory QuotesEvent.addQuoteClicked() = _AddQuoteClicked;
  const factory QuotesEvent.addQuoteFormChanged({
    required String quote,
    required String sayer,
    required String verb,
    required String saidTo,
    required String context,
  }) = _AddQuoteFormChanged;
  const factory QuotesEvent.addQuoteCancelClicked() = _AddQuoteCancelClicked;
  const factory QuotesEvent.addQuoteCancelCompleted() =
      _AddQuoteCancelCompleted;
  const factory QuotesEvent.addQuoteConfirmClicked({
    required Quote quote,
  }) = _AddQuoteConfirmClicked;
  const factory QuotesEvent.addQuoteConfirmCompleted({required Quote quote}) =
      _AddQuoteConfirmCompleted;
}
