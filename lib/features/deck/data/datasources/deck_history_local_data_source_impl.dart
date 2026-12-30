import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/deck/data/datasources/deck_history_local_data_source.dart';
import 'package:quotability/features/deck/data/deck_data_module.dart';

/// One entry per quote in the deck's own [KeyValueStorage].
@LazySingleton(as: DeckHistoryLocalDataSource)
final class DeckHistoryLocalDataSourceImpl
    implements DeckHistoryLocalDataSource {
  /// Creates the data source on top of the deck's [_storage].
  new(@Named(deckHistoryStorage) this._storage);

  final KeyValueStorage _storage;

  @override
  Future<Either<StorageFailure, Map<String, String>>> getLastSeen() =>
      _storage.readAll();

  @override
  Future<Either<StorageFailure, Unit>> markSeen(String id, String moment) =>
      _storage.write(id, moment);
}
