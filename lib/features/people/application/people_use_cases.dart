import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/people/domain/entities/person.dart';
import 'package:quotability/features/people/domain/failures/people_failure.dart';
import 'package:quotability/features/people/domain/repositories/i_people_repository.dart';
import 'package:quotability/features/people/domain/value_objects/person_color.dart';
import 'package:quotability/features/quotes/domain/value_objects/person_name.dart';

part 'people_use_cases.freezed.dart';

/// Loads every saved person, by name.
@injectable
class GetPeople implements UseCase<PeopleFailure, List<Person>, NoParams> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final IPeopleRepository _repository;

  @override
  Future<Either<PeopleFailure, List<Person>>> call(NoParams params) =>
      _repository.getPeople();
}

/// Saves a typed name as a person, with the next free colour. Every quote
/// with that name is theirs from then on.
@injectable
class SaveNameAsPerson implements UseCase<PeopleFailure, Person, PersonName> {
  /// Creates the use case.
  const new(this._repository, this._ids, this._clock);

  final IPeopleRepository _repository;
  final IdGenerator _ids;
  final Clock _clock;

  @override
  Future<Either<PeopleFailure, Person>> call(PersonName params) async {
    final people = await _repository.getPeople();
    switch (people) {
      case Left(:final value):
        return left(value);
      case Right(value: final people):
        final existing = people.where((p) => p.isCalled(params.value));
        if (existing.firstOrNull case final Person person) return right(person);
        final now = _clock.now();
        final person = Person(
          id: _ids.next(),
          name: params,
          color: PersonColor.nextFor(people.map((p) => p.color)),
          createdAt: now,
          updatedAt: now,
        );
        return (await _repository.savePerson(person)).map((_) => person);
    }
  }
}

/// Saves a changed person (a new name or colour), stamping when it changed.
@injectable
class UpdatePerson implements UseCase<PeopleFailure, Person, Person> {
  /// Creates the use case.
  const new(this._repository, this._clock);

  final IPeopleRepository _repository;
  final Clock _clock;

  @override
  Future<Either<PeopleFailure, Person>> call(Person params) async {
    final updated = params.copyWith(updatedAt: _clock.now());
    return (await _repository.savePerson(updated)).map((_) => updated);
  }
}

/// Which person to keep, and which to fold into it.
@freezed
abstract class MergePeopleParams with _$MergePeopleParams {
  /// Keeps [keep], with [remove]'s names, and deletes [remove].
  const factory({required Person keep, required Person remove}) =
      _MergePeopleParams;
}

/// Merges two people who are the same: the kept one takes the other's names
/// (so every quote of either is theirs) and the other is deleted.
@injectable
class MergePeople implements UseCase<PeopleFailure, Person, MergePeopleParams> {
  /// Creates the use case.
  const new(this._repository, this._clock);

  final IPeopleRepository _repository;
  final Clock _clock;

  @override
  Future<Either<PeopleFailure, Person>> call(MergePeopleParams params) async {
    final merged = params.keep
        .mergedWith(params.remove)
        .copyWith(updatedAt: _clock.now());
    // Save first: if deleting then fails, nobody is lost, only listed twice.
    final saved = await _repository.savePerson(merged);
    if (saved case Left(:final value)) return left(value);
    return (await _repository.deletePerson(params.remove.id))
        .map((_) => merged);
  }
}

/// Deletes a saved person. Their quotes keep the names as typed.
@injectable
class DeletePerson implements UseCase<PeopleFailure, Unit, UniqueId> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final IPeopleRepository _repository;

  @override
  Future<Either<PeopleFailure, Unit>> call(UniqueId params) =>
      _repository.deletePerson(params);
}
