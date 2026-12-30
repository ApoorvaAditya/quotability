import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:quotability/features/quotes/data/models/quote_model.dart';

/// What is stored: the quotes that could be read, and how many entries could
/// not be understood (they are kept on disk, but not shown).
typedef StoredQuotes = ({List<QuoteModel> models, int unreadable});

/// Local storage contract for [QuoteModel]s, one entry per quote. Never
/// throws: every problem is a [StorageFailure].
abstract interface class QuotesLocalDataSource {
  /// Every stored quote.
  @useResult
  Future<Either<StorageFailure, StoredQuotes>> getQuotes();

  /// Stores [model], replacing any previous one with the same id.
  @useResult
  Future<Either<StorageFailure, Unit>> saveQuote(QuoteModel model);

  /// Removes the quote with [id]. Succeeds when there is none.
  @useResult
  Future<Either<StorageFailure, Unit>> deleteQuote(String id);
}
