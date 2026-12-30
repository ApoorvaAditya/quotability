import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';

/// Local storage contract for when the deck last showed each quote: one
/// entry per quote id, holding a UTC ISO 8601 moment. Never throws.
abstract interface class DeckHistoryLocalDataSource {
  /// Every stored entry, raw: quote id to moment as written.
  @useResult
  Future<Either<StorageFailure, Map<String, String>>> getLastSeen();

  /// Stores [moment] for the quote with [id], replacing any earlier one.
  @useResult
  Future<Either<StorageFailure, Unit>> markSeen(String id, String moment);
}
