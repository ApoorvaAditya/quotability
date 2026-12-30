import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/quotes/data/datasources/quotes_local_data_source.dart';
import 'package:quotability/features/quotes/data/models/quote_model.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';
import 'package:quotability/features/quotes/domain/repositories/i_quotes_repository.dart';

/// [IQuotesRepository] backed by a [QuotesLocalDataSource].
///
/// The data source never throws; this maps its `StorageFailure`s to a
/// [QuotesFailure], logging each. A stored entry that is not a valid quote
/// does not hide the others: it is left out and reported, and stays on disk
/// so a later version can still recover it.
@LazySingleton(as: IQuotesRepository)
final class QuotesRepositoryImpl implements IQuotesRepository {
  /// Creates the repository.
  new(this._localDataSource, this._logger);

  final QuotesLocalDataSource _localDataSource;
  final AppLogger _logger;

  @override
  Future<Either<QuotesFailure, List<Quote>>> getQuotes() async =>
      (await _localDataSource.getQuotes())
          .mapLeft((failure) => _failed('read', failure))
          .map((stored) {
            final quotes = [
              for (final model in stored.models)
                if (model.toDomain() case Some(:final value)) value,
            ];
            final invalid =
                stored.unreadable + stored.models.length - quotes.length;
            if (invalid > 0) {
              _logger.warning(
                'Skipped stored quotes that are not valid',
                fields: {'count': invalid},
              );
            }
            return quotes..sort(Quote.newestFirst);
          });

  @override
  Future<Either<QuotesFailure, Unit>> saveQuote(Quote quote) async =>
      (await _localDataSource.saveQuote(QuoteModel.fromDomain(quote)))
          .mapLeft((failure) => _failed('save', failure));

  @override
  Future<Either<QuotesFailure, Unit>> deleteQuote(UniqueId id) async =>
      (await _localDataSource.deleteQuote(id.value))
          .mapLeft((failure) => _failed('delete', failure));

  QuotesFailure _failed(String operation, StorageFailure failure) {
    _logger.error(
      'Could not $operation quotes',
      fields: {'failure': '$failure'},
    );
    return switch (failure) {
      StorageUnavailable() ||
      StorageCorrupted() => const QuotesFailure.storage(),
    };
  }
}
