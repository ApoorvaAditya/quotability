import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/people/application/delete_person.dart';
import 'package:quotability/features/people/application/get_people.dart';
import 'package:quotability/features/people/application/merge_people.dart';
import 'package:quotability/features/people/application/save_name_as_person.dart';
import 'package:quotability/features/people/application/update_person.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/people/domain/entities/person.dart';
import 'package:quotability/features/people/domain/failures/people_failure.dart';
import 'package:quotability/features/people/domain/near_matches.dart';
import 'package:quotability/features/people/domain/value_objects/person_color.dart';
import 'package:quotability/features/quotes/application/get_quotes.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/domain/value_objects/person_name.dart';

part 'people_bloc.freezed.dart';
part 'people_event.dart';
part 'people_state.dart';

/// Saved people and the names not saved yet: saving a name as a person,
/// renaming, recolouring, merging and deleting.
@injectable
class PeopleBloc extends Bloc<PeopleEvent, PeopleState> {
  /// Creates the bloc. Dispatch [PeopleEvent.started] to load.
  new(
    this._getPeople,
    this._getQuotes,
    this._saveNameAsPerson,
    this._updatePerson,
    this._mergePeople,
    this._deletePerson,
  ) : super(const PeopleState.loading()) {
    on<PeopleEvent>(_onEvent, transformer: sequential());
  }

  final GetPeople _getPeople;
  final GetQuotes _getQuotes;
  final SaveNameAsPerson _saveNameAsPerson;
  final UpdatePerson _updatePerson;
  final MergePeople _mergePeople;
  final DeletePerson _deletePerson;

  Future<void> _onEvent(PeopleEvent event, Emitter<PeopleState> emit) =>
      switch (event) {
        PeopleStarted() => _load(emit),
        PeopleNameSaved(:final name) => _change(
          () async => (await _saveNameAsPerson(name)).map((_) => unit),
          emit,
        ),
        PeopleRenamed(:final person, :final name) => _change(
          () async =>
              (await _updatePerson(person.renamedTo(name))).map((_) => unit),
          emit,
        ),
        PeopleRecoloured(:final person, :final color) => _change(
          () async =>
              (await _updatePerson(person.copyWith(color: color)))
                  .map((_) => unit),
          emit,
        ),
        PeopleMerged(:final keep, :final remove) => _change(
          () async => (await _mergePeople(
            MergePeopleParams(keep: keep, remove: remove),
          )).map((_) => unit),
          emit,
        ),
        PeopleDeleted(:final person) => _change(
          () => _deletePerson(person.id),
          emit,
        ),
      };

  Future<void> _load(Emitter<PeopleState> emit) async {
    final people = await _getPeople(const NoParams());
    // Without the quotes the people still show, just without their counts.
    final quotes = (await _getQuotes(const NoParams()))
        .getOrElse((_) => const []);
    emit(
      people.match(
        PeopleState.error,
        (people) => PeopleState.ready(people: people.lock, quotes: quotes.lock),
      ),
    );
  }

  /// Runs [change], then shows what is stored now; a failure keeps the last
  /// list and is reported.
  Future<void> _change(
    Future<Either<PeopleFailure, Unit>> Function() change,
    Emitter<PeopleState> emit,
  ) async {
    final result = await change();
    switch (result) {
      case Left(:final value):
        emit(switch (state) {
          final PeopleReady ready => ready.copyWith(problem: Some(value)),
          PeopleLoading() || PeopleError() => PeopleState.error(value),
        });
      case Right():
        await _load(emit);
    }
  }
}
