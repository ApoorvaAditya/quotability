import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';
import 'package:quotability/features/quotes/domain/repositories/i_quotes_repository.dart';
import 'package:quotability/features/quotes/domain/value_objects/person_name.dart';

/// The people who said something lately, most recent first, each once: the
/// names offered as one-tap chips when capturing.
@injectable
class GetRecentSpeakers
    implements UseCase<QuotesFailure, List<PersonName>, NoParams> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  /// How many names are offered at most.
  static const int limit = 8;

  final IQuotesRepository _repository;

  @override
  Future<Either<QuotesFailure, List<PersonName>>> call(NoParams params) async =>
      (await _repository.getQuotes()).map((quotes) {
        final seen = <String>{};
        return [
          for (final quote in quotes)
            for (final turn in quote.turns.items)
              if (turn.speaker case Some(:final value))
                if (seen.add(SearchText.of(value.value).folded)) value,
        ].take(limit).toList();
      });
}
