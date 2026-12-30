import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/people/application/get_people.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/quotes/application/add_quote.dart';
import 'package:quotability/features/quotes/application/get_known_tags.dart';
import 'package:quotability/features/quotes/application/get_quotes.dart';
import 'package:quotability/features/quotes/application/get_recent_speakers.dart';
import 'package:quotability/features/quotes/application/update_quote.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';
import 'package:quotability/features/quotes/domain/value_objects/person_name.dart';
import 'package:quotability/features/quotes/domain/value_objects/tag_name.dart';

part 'add_quote_bloc.freezed.dart';
part 'add_quote_event.dart';
part 'add_quote_state.dart';

/// Quick capture, and editing a saved quote: offers the people who spoke
/// lately, the saved people and the tags in use, and saves what was typed.
@injectable
class AddQuoteBloc extends Bloc<AddQuoteEvent, AddQuoteState> {
  /// Creates the bloc, ready for input. Dispatch [AddQuoteEvent.started] to
  /// load the names to offer.
  new(
    this._addQuote,
    this._updateQuote,
    this._getQuotes,
    this._getRecentSpeakers,
    this._getKnownTags,
    this._getPeople,
  ) : super(const AddQuoteState()) {
    on<AddQuoteEvent>(_onEvent, transformer: sequential());
  }

  final AddQuote _addQuote;
  final UpdateQuote _updateQuote;
  final GetQuotes _getQuotes;
  final GetRecentSpeakers _getRecentSpeakers;
  final GetKnownTags _getKnownTags;
  final GetPeople _getPeople;

  Future<void> _onEvent(AddQuoteEvent event, Emitter<AddQuoteState> emit) =>
      switch (event) {
        AddQuoteStarted(:final editing) => _onStarted(editing, emit),
        AddQuoteSaved(:final quote) => _onSaved(quote, emit),
      };

  /// Names and tags are a convenience: when they cannot be read, capture
  /// still works, just without them.
  Future<void> _onStarted(
    Option<String> editing,
    Emitter<AddQuoteState> emit,
  ) async {
    if (editing case Some(value: final raw)) {
      emit(state.copyWith(target: const AddQuoteTarget.loading()));
      emit(state.copyWith(target: await _find(raw)));
    }
    final names = await _getRecentSpeakers(const NoParams());
    final tags = await _getKnownTags(const NoParams());
    final people = await _getPeople(const NoParams());
    emit(
      state.copyWith(
        recentSpeakers: names.match((_) => state.recentSpeakers, IList.new),
        knownTags: tags.match((_) => state.knownTags, IList.new),
        people: people.match((_) => state.people, PeopleDirectory.of),
      ),
    );
  }

  /// The saved quote with the id [raw], to edit.
  Future<AddQuoteTarget> _find(String raw) async {
    switch (UniqueId.create(raw).toOption()) {
      case None():
        return const AddQuoteTarget.missing();
      case Some(value: final id):
        final quotes = await _getQuotes(const NoParams());
        return quotes.match<AddQuoteTarget>(
          AddQuoteTarget.unavailable,
          (quotes) => switch (quotes.where((q) => q.id == id).firstOrNull) {
            final Quote quote => AddQuoteTarget.editing(quote),
            null => const AddQuoteTarget.missing(),
          },
        );
    }
  }

  Future<void> _onSaved(NewQuote quote, Emitter<AddQuoteState> emit) async {
    // Saving needs a form: none shows while a quote to edit is loading, or
    // when it is not there.
    final save = switch (state.target) {
      AddQuoteEditingQuote(quote: final original) => () => _updateQuote(
        quote.applyTo(original),
      ),
      AddQuoteNew() => () => _addQuote(quote),
      AddQuoteLoading() || AddQuoteMissing() || AddQuoteUnavailable() => null,
    };
    if (save == null) return;
    emit(state.copyWith(status: const AddQuoteStatus.saving()));
    final result = await save();
    emit(
      state.copyWith(
        status: result.match(AddQuoteStatus.failed, AddQuoteStatus.saved),
      ),
    );
  }
}
