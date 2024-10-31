part of 'quotes_bloc.dart';

@freezed
class QuotesState with _$QuotesState {
  const factory QuotesState.initial() = _Initial;
  const factory QuotesState.addQuoteInProgress({
    required Quote quote,
  }) = _AddQuoteInProgress;
  const factory QuotesState.addQuoteCancel() = _AddQuoteCancel;
  const factory QuotesState.addQuoteConfirm({
    required Quote quote,
  }) = _AddQuoteConfirm;
}
