import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';

/// Persistence contract for [Quote]s. Never throws.
abstract interface class IQuotesRepository {
  /// Every saved quote, newest first. Empty when none has been saved.
  @useResult
  Future<Either<QuotesFailure, List<Quote>>> getQuotes();

  /// Saves [quote], replacing any saved quote with the same id.
  @useResult
  Future<Either<QuotesFailure, Unit>> saveQuote(Quote quote);

  /// Deletes the quote with [id] for good. Succeeds when there is none.
  @useResult
  Future<Either<QuotesFailure, Unit>> deleteQuote(UniqueId id);
}
