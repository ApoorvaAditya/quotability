import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/people/domain/failures/people_failure.dart';
import 'package:quotability/features/people/domain/repositories/i_people_repository.dart';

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
