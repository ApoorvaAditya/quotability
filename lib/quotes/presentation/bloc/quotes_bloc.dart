import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quotability/quotes/domain/domain.dart';

part 'quotes_event.dart';
part 'quotes_state.dart';
part 'quotes_bloc.freezed.dart';

class QuotesBloc extends Bloc<QuotesEvent, QuotesState> {
  QuotesBloc() : super(const QuotesState.initial()) {
    on<QuotesEvent>((event, emit) {
      event.map(
        addQuoteClicked: (event) => _onAddQuoteClicked(event, emit),
        cancelAddingQuote: (event) => _onCancelAddingQuote(event, emit),
        addQuote: (event) => _onAddQuote(event, emit),
      );
    });
  }

  void _onAddQuoteClicked(_AddQuoteClicked _, Emitter<QuotesState> emit) {
    emit(const QuotesState.addingQuote());
  }

  void _onCancelAddingQuote(_CancelAddingQuote _, Emitter<QuotesState> emit) {
    emit(const QuotesState.initial());
  }

  void _onAddQuote(_AddQuote event, Emitter<QuotesState> emit) {
    emit(const QuotesState.initial());
  }
}
