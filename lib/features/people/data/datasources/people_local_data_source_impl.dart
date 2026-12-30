import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/people/data/datasources/people_local_data_source.dart';
import 'package:quotability/features/people/data/models/person_model.dart';
import 'package:quotability/features/people/data/people_data_module.dart';

/// One JSON entry per person, keyed by id, in the feature's own
/// [KeyValueStorage].
@LazySingleton(as: PeopleLocalDataSource)
final class PeopleLocalDataSourceImpl implements PeopleLocalDataSource {
  /// Creates the data source on top of the feature's [_storage].
  new(@Named(peopleStorage) this._storage);

  final KeyValueStorage _storage;

  @override
  Future<Either<StorageFailure, StoredPeople>> getPeople() async =>
      (await _storage.readAll()).map((entries) {
        final decoded = [
          for (final raw in entries.values)
            decodeJsonModel(raw, PersonModel.fromJson),
        ];
        return (
          models: [
            for (final model in decoded)
              if (model case Some(:final value)) value,
          ],
          unreadable: decoded.where((model) => model.isNone()).length,
        );
      });

  @override
  Future<Either<StorageFailure, Unit>> savePerson(PersonModel model) =>
      _storage.write(model.id, jsonEncode(model.toJson()));

  @override
  Future<Either<StorageFailure, Unit>> deletePerson(String id) =>
      _storage.delete(id);
}
