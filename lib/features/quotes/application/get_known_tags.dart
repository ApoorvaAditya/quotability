import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';
import 'package:quotability/features/quotes/domain/repositories/i_quotes_repository.dart';
import 'package:quotability/features/quotes/domain/value_objects/tag_name.dart';

/// Every tag already on a quote, the most used first, each once (as first
/// typed): the tags offered when tagging.
@injectable
class GetKnownTags implements UseCase<QuotesFailure, List<TagName>, NoParams> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final IQuotesRepository _repository;

  @override
  Future<Either<QuotesFailure, List<TagName>>> call(NoParams params) async =>
      (await _repository.getQuotes()).map((quotes) {
        final counts = <SearchText, (TagName, int)>{};
        for (final quote in quotes) {
          for (final tag in quote.tags) {
            final key = SearchText.of(tag.value);
            final (first, count) = counts[key] ?? (tag, 0);
            counts[key] = (first, count + 1);
          }
        }
        final ranked = counts.values.toList()
          ..sort((a, b) => b.$2.compareTo(a.$2));
        return [for (final (tag, _) in ranked) tag];
      });
}
