import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/quotes/application/application.dart';
import 'package:quotability/quotes/domain/domain.dart';

part 'quotes_event.dart';
part 'quotes_state.dart';
part 'quotes_bloc.freezed.dart';

@injectable
class QuotesBloc extends Bloc<QuotesEvent, QuotesState> {
  QuotesBloc({required IQuotesService quotesService})
      : _quotesService = quotesService,
        super(QuotesState.initial(quotes: quotesService.quotes)) {
    on<QuotesEvent>((event, emit) {
      switch (event) {
        case QuotesEventAddQuoteClicked():
          emit(
            QuotesState.addQuoteInProgress(
              quotes: state.quotes,
              quote: const Quote(),
            ),
          );
        case QuotesEventAddQuoteFormChanged(
            :final quote,
            :final sayer,
            :final verb,
            :final saidTo,
            :final context,
          ):
          emit(
            QuotesState.addQuoteInProgress(
              quotes: state.quotes,
              quote: Quote(
                turns: [
                  Turn(
                    utterance: quote,
                    sayer: Person(name: sayer),
                    verb: verb,
                    saidTo: Person(name: saidTo),
                    context: context,
                  ),
                ],
              ),
            ),
          );
        case QuotesEventAddQuoteCancelClicked():
          emit(
            QuotesState.addQuoteCancel(quotes: state.quotes),
          );
        case QuotesEventAddQuoteCancelCompleted():
          emit(QuotesState.initial(quotes: _quotesService.quotes));
        case QuotesEventAddQuoteConfirmClicked(:final quote):
          emit(
            QuotesState.addQuoteConfirm(quotes: state.quotes, quote: quote),
          );
        case QuotesEventAddQuoteConfirmCompleted(:final quote):
          _quotesService.addQuote(quote);
          emit(QuotesState.initial(quotes: _quotesService.quotes));
      }
    });
  }

  final IQuotesService _quotesService;
}
