import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/people/domain/entities/person.dart';
import 'package:quotability/features/people/domain/failures/people_failure.dart';
import 'package:quotability/features/people/domain/repositories/i_people_repository.dart';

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
