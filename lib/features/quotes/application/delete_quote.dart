import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';
import 'package:quotability/features/quotes/domain/repositories/i_quotes_repository.dart';

/// Deletes a quote for good. There is no bin: the screen asks first.
@injectable
class DeleteQuote implements UseCase<QuotesFailure, Unit, UniqueId> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final IQuotesRepository _repository;

  @override
  Future<Either<QuotesFailure, Unit>> call(UniqueId params) =>
      _repository.deleteQuote(params);
}
