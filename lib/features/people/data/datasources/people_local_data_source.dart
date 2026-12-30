import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:quotability/features/people/data/models/person_model.dart';

/// What is stored: the people that could be read, and how many entries could
/// not be understood (kept on disk, but not shown).
typedef StoredPeople = ({List<PersonModel> models, int unreadable});

/// Local storage contract for [PersonModel]s, one entry per person. Never
/// throws: every problem is a [StorageFailure].
abstract interface class PeopleLocalDataSource {
  /// Every stored person.
  @useResult
  Future<Either<StorageFailure, StoredPeople>> getPeople();

  /// Stores [model], replacing any previous one with the same id.
  @useResult
  Future<Either<StorageFailure, Unit>> savePerson(PersonModel model);

  /// Removes the person with [id]. Succeeds when there is none.
  @useResult
  Future<Either<StorageFailure, Unit>> deletePerson(String id);
}
