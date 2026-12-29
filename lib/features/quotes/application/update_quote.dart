import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';
import 'package:quotability/features/quotes/domain/repositories/i_quotes_repository.dart';

/// Saves a changed quote, stamping when it changed (the newest edit wins when
/// copies are merged later), and returns it.
@injectable
class UpdateQuote implements UseCase<QuotesFailure, Quote, Quote> {
  /// Creates the use case.
  const new(this._repository, this._clock);

  final IQuotesRepository _repository;
  final Clock _clock;

  @override
  Future<Either<QuotesFailure, Quote>> call(Quote params) async {
    final updated = params.copyWith(updatedAt: _clock.now());
    return (await _repository.saveQuote(updated)).map((_) => updated);
  }
}
