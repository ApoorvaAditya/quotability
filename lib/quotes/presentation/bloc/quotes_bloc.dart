import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'quotes_event.dart';
part 'quotes_state.dart';
part 'quotes_bloc.freezed.dart';

class QuotesBloc extends Bloc<QuotesEvent, QuotesState> {
  QuotesBloc() : super(const QuotesState.initial()) {
    on<QuotesEvent>((event, emit) {
      event.when(
        addQuoteClicked: () =>
            emit(const QuotesState.addQuoteInProgress(isFormValid: false)),
        addQuoteFormChanged: (
          quote,
          sayer,
          verb,
          saidTo,
          context,
        ) {
          final isFormValid = !(quote.isEmpty &&
              sayer.isEmpty &&
              verb.isEmpty &&
              saidTo.isEmpty &&
              context.isEmpty);
          emit(QuotesState.addQuoteInProgress(isFormValid: isFormValid));
        },
        addQuoteCancelClicked: () => emit(const QuotesState.addQuoteCancel()),
        addQuoteCancelCompleted: () => emit(const QuotesState.initial()),
        addQuoteConfirmClicked: () => emit(const QuotesState.addQuoteConfirm()),
        addQuoteConfirmCompleted: () => emit(const QuotesState.initial()),
      );
    });
  }
}
