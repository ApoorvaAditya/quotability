import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/deck/data/datasources/deck_history_local_data_source.dart';
import 'package:quotability/features/deck/domain/failures/deck_failure.dart';
import 'package:quotability/features/deck/domain/repositories/i_deck_history_repository.dart';

/// [IDeckHistoryRepository] backed by a [DeckHistoryLocalDataSource]. An
/// entry that is not a quote id and a moment is left out: at worst that
/// quote comes back a little early.
@LazySingleton(as: IDeckHistoryRepository)
final class DeckHistoryRepositoryImpl implements IDeckHistoryRepository {
  /// Creates the repository.
  new(this._localDataSource, this._logger);

  final DeckHistoryLocalDataSource _localDataSource;
  final AppLogger _logger;

  @override
  Future<Either<DeckFailure, Map<UniqueId, DateTime>>> getLastSeen() async =>
      (await _localDataSource.getLastSeen())
          .mapLeft((failure) => _failed('read', failure))
          .map(
            (entries) => {
              for (final MapEntry(:key, :value) in entries.entries)
                if ((
                      UniqueId.create(key).toOption(),
                      Option.fromNullable(DateTime.tryParse(value)),
                    )
                    case (Some(value: final id), Some(value: final moment)))
                  id: moment,
            },
          );

  @override
  Future<Either<DeckFailure, Unit>> markSeen(
    UniqueId id,
    DateTime moment,
  ) async => (await _localDataSource.markSeen(
    id.value,
    moment.toUtc().toIso8601String(),
  )).mapLeft((failure) => _failed('save', failure));

  DeckFailure _failed(String operation, StorageFailure failure) {
    _logger.error(
      'Could not $operation the deck history',
      fields: {'failure': '$failure'},
    );
    return switch (failure) {
      StorageUnavailable() || StorageCorrupted() => const DeckFailure.storage(),
    };
  }
}
