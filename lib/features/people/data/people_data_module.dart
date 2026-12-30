import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/infrastructure/storage/app_storage_namespace.dart';

/// DI name of the people feature's [KeyValueStorage].
const String peopleStorage = 'people';

/// Registers the feature's own storage, opened before the app starts.
@module
abstract class PeopleDataModule {
  /// The feature's isolated store.
  @preResolve
  @singleton
  @Named(peopleStorage)
  Future<KeyValueStorage> peopleKeyValueStorage(
    KeyValueStorageFactory factory,
  ) => factory.open(AppStorageNamespace.people);
}
