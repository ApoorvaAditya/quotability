part of 'quotes_bloc.dart';

abstract interface class QuotesStateCommon {
  List<Quote> get quotes;
}

@freezed
sealed class QuotesState with _$QuotesState implements QuotesStateCommon {
  const factory QuotesState.initial({required List<Quote> quotes}) =
      QuotesStateInitial;

  const factory QuotesState.addQuoteInProgress({
    required List<Quote> quotes,
    required Quote quote,
  }) = QuotesStateAddQuoteInProgress;

  const factory QuotesState.addQuoteCancel({required List<Quote> quotes}) =
      QuotesStateAddQuoteCancel;

  const factory QuotesState.addQuoteConfirm({
    required List<Quote> quotes,
    required Quote quote,
  }) = QuotesStateAddQuoteConfirm;
}
