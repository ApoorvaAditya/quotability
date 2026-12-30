import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/people/data/datasources/people_local_data_source.dart';
import 'package:quotability/features/people/data/models/person_model.dart';
import 'package:quotability/features/people/domain/entities/person.dart';
import 'package:quotability/features/people/domain/failures/people_failure.dart';
import 'package:quotability/features/people/domain/repositories/i_people_repository.dart';

/// [IPeopleRepository] backed by a [PeopleLocalDataSource]. Maps storage
/// failures to [PeopleFailure], logging each; an entry that is not a valid
/// person is left out and reported, and stays on disk.
@LazySingleton(as: IPeopleRepository)
final class PeopleRepositoryImpl implements IPeopleRepository {
  /// Creates the repository.
  new(this._localDataSource, this._logger);

  final PeopleLocalDataSource _localDataSource;
  final AppLogger _logger;

  @override
  Future<Either<PeopleFailure, List<Person>>> getPeople() async =>
      (await _localDataSource.getPeople())
          .mapLeft((failure) => _failed('read', failure))
          .map((stored) {
            final people = [
              for (final model in stored.models)
                if (model.toDomain() case Some(:final value)) value,
            ];
            final invalid =
                stored.unreadable + stored.models.length - people.length;
            if (invalid > 0) {
              _logger.warning(
                'Skipped stored people that are not valid',
                fields: {'count': invalid},
              );
            }
            return people..sort(
              (a, b) =>
                  SearchText.of(a.name.value)
                      .compareTo(SearchText.of(b.name.value)),
            );
          });

  @override
  Future<Either<PeopleFailure, Unit>> savePerson(Person person) async =>
      (await _localDataSource.savePerson(PersonModel.fromDomain(person)))
          .mapLeft((failure) => _failed('save', failure));

  @override
  Future<Either<PeopleFailure, Unit>> deletePerson(UniqueId id) async =>
      (await _localDataSource.deletePerson(id.value))
          .mapLeft((failure) => _failed('delete', failure));

  PeopleFailure _failed(String operation, StorageFailure failure) {
    _logger.error(
      'Could not $operation people',
      fields: {'failure': '$failure'},
    );
    return switch (failure) {
      StorageUnavailable() ||
      StorageCorrupted() => const PeopleFailure.storage(),
    };
  }
}
