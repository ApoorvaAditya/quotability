import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/people/application/people_use_cases.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/quotes/application/add_quote.dart';
import 'package:quotability/features/quotes/application/get_recent_speakers.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';
import 'package:quotability/features/quotes/domain/value_objects/person_name.dart';

part 'add_quote_bloc.freezed.dart';
part 'add_quote_event.dart';
part 'add_quote_state.dart';

/// Quick capture: offers the people who spoke lately and the saved people,
/// and saves what was typed.
@injectable
class AddQuoteBloc extends Bloc<AddQuoteEvent, AddQuoteState> {
  /// Creates the bloc, ready for input. Dispatch [AddQuoteEvent.started] to
  /// load the names to offer.
  new(this._addQuote, this._getRecentSpeakers, this._getPeople)
    : super(const AddQuoteState()) {
    on<AddQuoteEvent>(_onEvent, transformer: sequential());
  }

  final AddQuote _addQuote;
  final GetRecentSpeakers _getRecentSpeakers;
  final GetPeople _getPeople;

  Future<void> _onEvent(AddQuoteEvent event, Emitter<AddQuoteState> emit) =>
      switch (event) {
        AddQuoteStarted() => _onStarted(emit),
        AddQuoteSaved(:final quote) => _onSaved(quote, emit),
      };

  /// Names are a convenience: when they cannot be read, capture still works,
  /// just without them.
  Future<void> _onStarted(Emitter<AddQuoteState> emit) async {
    final names = await _getRecentSpeakers(const NoParams());
    final people = await _getPeople(const NoParams());
    emit(
      state.copyWith(
        recentSpeakers: names.getOrElse((_) => state.recentSpeakers),
        people: people.match((_) => state.people, PeopleDirectory.new),
      ),
    );
  }

  Future<void> _onSaved(NewQuote quote, Emitter<AddQuoteState> emit) async {
    emit(state.copyWith(status: const AddQuoteStatus.saving()));
    final result = await _addQuote(quote);
    emit(
      state.copyWith(
        status: result.match(AddQuoteStatus.failed, AddQuoteStatus.saved),
      ),
    );
  }
}
