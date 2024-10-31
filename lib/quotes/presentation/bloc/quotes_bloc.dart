import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/quotes/application/quotes_service/quotes_service.dart';
import 'package:quotability/quotes/domain/domain.dart';

part 'quotes_event.dart';
part 'quotes_state.dart';
part 'quotes_bloc.freezed.dart';

@injectable
class QuotesBloc extends Bloc<QuotesEvent, QuotesState> {
  QuotesBloc({required QuotesService quotesService})
      : _quotesService = quotesService,
        super(const QuotesState.initial()) {
    on<QuotesEvent>((event, emit) {
      event.when(
        addQuoteClicked: () => emit(
          const QuotesState.addQuoteInProgress(quote: Quote()),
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
        addQuoteCancelClicked: () => emit(const QuotesState.addQuoteCancel()),
        addQuoteCancelCompleted: () => emit(const QuotesState.initial()),
        addQuoteConfirmClicked: (quote) =>
            emit(QuotesState.addQuoteConfirm(quote: quote)),
        addQuoteConfirmCompleted: (quote) {
          _quotesService.addQuote(quote);
          emit(const QuotesState.initial());
        },
      );
    });
  }

  final QuotesService _quotesService;
}
