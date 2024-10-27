import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'quotes_event.dart';
part 'quotes_state.dart';
part 'quotes_bloc.freezed.dart';

class QuotesBloc extends Bloc<QuotesEvent, QuotesState> {
  QuotesBloc() : super(const QuotesState.initial()) {
    on<QuotesEvent>((event, emit) {
      event.map(
        addQuoteClicked: (event) => _onAddQuoteClicked(event, emit),
        cancelAddingQuote: (event) => _onCancelAddingQuote(event, emit),
        confirmAddingQuote: (event) => _onConfirmAddingQuote(event, emit),
      );
    });
  }

  void _onAddQuoteClicked(_AddQuoteClicked _, Emitter<QuotesState> emit) {
    emit(const QuotesState.addQuoteInProgress());
  }

  void _onCancelAddingQuote(_CancelAddingQuote _, Emitter<QuotesState> emit) {
    emit(const QuotesState.initial());
  }

  void _onConfirmAddingQuote(
    _ConfirmAddingQuote event,
    Emitter<QuotesState> emit,
  ) {
    emit(const QuotesState.initial());
  }
}
