import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';
import 'package:quotability/features/quotes/domain/repositories/i_quotes_repository.dart';

/// Loads every saved quote, newest first.
@injectable
class GetQuotes implements UseCase<QuotesFailure, List<Quote>, NoParams> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final IQuotesRepository _repository;

  @override
  Future<Either<QuotesFailure, List<Quote>>> call(NoParams params) =>
      _repository.getQuotes();
}
