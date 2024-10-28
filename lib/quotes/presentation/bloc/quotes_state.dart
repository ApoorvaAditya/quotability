part of 'quotes_bloc.dart';

@freezed
class QuotesState with _$QuotesState {
  const factory QuotesState.initial() = _Initial;
  const factory QuotesState.addQuoteInProgress({required bool isFormValid}) =
      _AddQuoteInProgress;
  const factory QuotesState.addQuoteCancel() = _AddQuoteCancel;
  const factory QuotesState.addQuoteConfirm() = _AddQuoteConfirm;
}
