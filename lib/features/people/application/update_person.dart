import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/people/domain/entities/person.dart';
import 'package:quotability/features/people/domain/failures/people_failure.dart';
import 'package:quotability/features/people/domain/repositories/i_people_repository.dart';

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
