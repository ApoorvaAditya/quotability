import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/infrastructure/storage/app_storage_namespace.dart';

/// DI name of the deck's [KeyValueStorage].
const String deckHistoryStorage = 'deck_history';

/// Registers the deck's own storage, opened before the app starts.
@module
abstract class DeckDataModule {
  /// The deck's isolated store.
  @preResolve
  @singleton
  @Named(deckHistoryStorage)
  Future<KeyValueStorage> deckHistoryKeyValueStorage(
    KeyValueStorageFactory factory,
  ) => factory.open(AppStorageNamespace.deckHistory);
}
