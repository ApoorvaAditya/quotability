import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/infrastructure/storage/app_storage_namespace.dart';

/// DI name of the quotes feature's [KeyValueStorage].
const String quotesStorage = 'quotes';

/// Registers the feature's own storage, opened before the app starts.
@module
abstract class QuotesDataModule {
  /// The feature's isolated store.
  @preResolve
  @singleton
  @Named(quotesStorage)
  Future<KeyValueStorage> quotesKeyValueStorage(
    KeyValueStorageFactory factory,
  ) => factory.open(AppStorageNamespace.quotes);
}
