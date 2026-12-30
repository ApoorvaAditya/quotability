import 'package:quotability/features/deck/domain/failures/deck_failure.dart';
import 'package:quotability/l10n/l10n.dart';

/// Localized, user-facing text for [DeckFailure].
extension DeckFailureMessage on DeckFailure {
  /// Localized description of this failure.
  String message(AppLocalizations l10n) => switch (this) {
    DeckStorageFailure() => l10n.deckErrorStorage,
  };
}
