part of 'quotes_bloc.dart';

abstract interface class QuotesStateCommon {
  List<Quote> get quotes;
}

@freezed
class QuotesState with _$QuotesState implements QuotesStateCommon {
  const factory QuotesState.initial({required List<Quote> quotes}) = _Initial;

  const factory QuotesState.addQuoteInProgress({
    required List<Quote> quotes,
    required Quote quote,
  }) = _AddQuoteInProgress;

  const factory QuotesState.addQuoteCancel({required List<Quote> quotes}) =
      _AddQuoteCancel;

  const factory QuotesState.addQuoteConfirm({
    required List<Quote> quotes,
    required Quote quote,
  }) = _AddQuoteConfirm;
}
