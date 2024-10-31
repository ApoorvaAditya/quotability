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
      event.when(
        addQuoteClicked: () => emit(
          QuotesState.addQuoteInProgress(
            quotes: state.quotes,
            quote: const Quote(),
          ),
        ),
        addQuoteFormChanged: (
          quote,
          sayer,
          verb,
          saidTo,
          context,
        ) {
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
        },
        addQuoteCancelClicked: () => emit(
          QuotesState.addQuoteCancel(quotes: state.quotes),
        ),
        addQuoteCancelCompleted: () =>
            emit(QuotesState.initial(quotes: _quotesService.quotes)),
        addQuoteConfirmClicked: (quote) => emit(
          QuotesState.addQuoteConfirm(quotes: state.quotes, quote: quote),
        ),
        addQuoteConfirmCompleted: (quote) {
          _quotesService.addQuote(quote);
          emit(QuotesState.initial(quotes: _quotesService.quotes));
        },
      );
    });
  }

  final IQuotesService _quotesService;
}
