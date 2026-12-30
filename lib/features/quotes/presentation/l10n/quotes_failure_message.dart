import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';
import 'package:quotability/l10n/l10n.dart';

/// Localized, user-facing text for [QuotesFailure].
extension QuotesFailureMessage on QuotesFailure {
  /// Localized description of this failure.
  String message(AppLocalizations l10n) => switch (this) {
    QuotesStorageFailure() => l10n.quotesErrorStorage,
  };
}
