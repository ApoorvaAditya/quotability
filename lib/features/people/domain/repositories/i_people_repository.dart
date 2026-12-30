import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:quotability/features/people/domain/entities/person.dart';
import 'package:quotability/features/people/domain/failures/people_failure.dart';

/// Persistence contract for saved [Person]s. Never throws.
abstract interface class IPeopleRepository {
  /// Every saved person, by name.
  @useResult
  Future<Either<PeopleFailure, List<Person>>> getPeople();

  /// Saves [person], replacing any saved person with the same id.
  @useResult
  Future<Either<PeopleFailure, Unit>> savePerson(Person person);

  /// Deletes the person with [id]. Their quotes keep the names as typed.
  @useResult
  Future<Either<PeopleFailure, Unit>> deletePerson(UniqueId id);
}
