import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:quotability/features/deck/domain/failures/deck_failure.dart';

/// When the deck last showed each quote. Never throws.
abstract interface class IDeckHistoryRepository {
  /// When each quote was last shown; quotes never shown are left out.
  @useResult
  Future<Either<DeckFailure, Map<UniqueId, DateTime>>> getLastSeen();

  /// Records that the quote with [id] was shown at [moment].
  @useResult
  Future<Either<DeckFailure, Unit>> markSeen(UniqueId id, DateTime moment);
}
