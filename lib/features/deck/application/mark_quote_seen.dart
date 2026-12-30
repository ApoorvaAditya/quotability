import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/deck/domain/failures/deck_failure.dart';
import 'package:quotability/features/deck/domain/repositories/i_deck_history_repository.dart';

/// Records that the deck showed a quote now, so a favourite rests a while.
@injectable
class MarkQuoteSeen implements UseCase<DeckFailure, Unit, UniqueId> {
  /// Creates the use case.
  const new(this._history, this._clock);

  final IDeckHistoryRepository _history;
  final Clock _clock;

  @override
  Future<Either<DeckFailure, Unit>> call(UniqueId params) =>
      _history.markSeen(params, _clock.now());
}
