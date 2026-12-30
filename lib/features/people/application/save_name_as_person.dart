import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/people/domain/entities/person.dart';
import 'package:quotability/features/people/domain/failures/people_failure.dart';
import 'package:quotability/features/people/domain/repositories/i_people_repository.dart';
import 'package:quotability/features/people/domain/value_objects/person_color.dart';
import 'package:quotability/features/quotes/domain/value_objects/person_name.dart';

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
        final existing = PeopleDirectory.of(people).personCalled(params.value);
        if (existing case Some(value: final person)) return right(person);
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
