part of 'quotes_bloc.dart';

@freezed
class QuotesEvent with _$QuotesEvent {
  const factory QuotesEvent.addQuoteClicked() = _AddQuoteClicked;
  const factory QuotesEvent.addQuoteCancelClicked() = _AddQuoteCancelClicked;
  const factory QuotesEvent.addQuoteCancelCompleted() =
      _AddQuoteCancelCompleted;
  const factory QuotesEvent.addQuoteConfirmClicked() = _AddQuoteConfirmClicked;
  const factory QuotesEvent.addQuoteConfirmCompleted() =
      _AddQuoteConfirmCompleted;
}
