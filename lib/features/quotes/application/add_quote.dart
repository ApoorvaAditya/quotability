import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/domain/entities/turn.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';
import 'package:quotability/features/quotes/domain/repositories/i_quotes_repository.dart';
import 'package:quotability/features/quotes/domain/value_objects/place_label.dart';
import 'package:quotability/features/quotes/domain/value_objects/quote_situation.dart';

part 'add_quote.freezed.dart';

/// What someone typed for a new quote. The id and the moments it was saved
/// come from [AddQuote], so they cannot be made up by the caller.
@freezed
abstract class NewQuote with _$NewQuote {
  /// Creates the input from already-validated parts.
  const factory({
    required NonEmptyList<Turn> turns,
    required CalendarDate saidOn,
    @Default(None()) Option<QuoteSituation> situation,
    @Default(None()) Option<PlaceLabel> place,
    @Default(false) bool isPrivate,
  }) = _NewQuote;
}

/// Saves a new quote with a fresh id, and returns it.
@injectable
class AddQuote implements UseCase<QuotesFailure, Quote, NewQuote> {
  /// Creates the use case.
  const new(this._repository, this._ids, this._clock);

  final IQuotesRepository _repository;
  final IdGenerator _ids;
  final Clock _clock;

  @override
  Future<Either<QuotesFailure, Quote>> call(NewQuote params) async {
    final now = _clock.now();
    final quote = Quote(
      id: _ids.next(),
      turns: params.turns,
      saidOn: params.saidOn,
      situation: params.situation,
      place: params.place,
      isPrivate: params.isPrivate,
      createdAt: now,
      updatedAt: now,
    );
    return (await _repository.saveQuote(quote)).map((_) => quote);
  }
}
