import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/quotes/data/datasources/quotes_local_data_source.dart';
import 'package:quotability/features/quotes/data/models/quote_model.dart';
import 'package:quotability/features/quotes/data/quotes_data_module.dart';

/// One JSON entry per quote, keyed by its id, in the feature's own
/// [KeyValueStorage].
@LazySingleton(as: QuotesLocalDataSource)
final class QuotesLocalDataSourceImpl implements QuotesLocalDataSource {
  /// Creates the data source on top of the feature's [_storage].
  new(@Named(quotesStorage) this._storage);

  final KeyValueStorage _storage;

  @override
  Future<Either<StorageFailure, StoredQuotes>> getQuotes() async =>
      (await _storage.readAll()).map((entries) {
        final decoded = [
          for (final raw in entries.values)
            decodeJsonModel(raw, QuoteModel.fromJson),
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
  Future<Either<StorageFailure, Unit>> saveQuote(QuoteModel model) =>
      _storage.write(model.id, jsonEncode(model.toJson()));

  @override
  Future<Either<StorageFailure, Unit>> deleteQuote(String id) =>
      _storage.delete(id);
}
