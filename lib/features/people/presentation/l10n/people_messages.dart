import 'package:quotability/features/people/domain/failures/people_failure.dart';
import 'package:quotability/features/people/domain/value_objects/person_color.dart';
import 'package:quotability/l10n/l10n.dart';

/// Localized, user-facing text for [PeopleFailure].
extension PeopleFailureMessage on PeopleFailure {
  /// Localized description of this failure.
  String message(AppLocalizations l10n) => switch (this) {
    PeopleStorageFailure() => l10n.peopleErrorStorage,
  };
}

/// The name of a [PersonColor], for screen readers.
extension PersonColorLabel on PersonColor {
  /// Localized name of this colour.
  String label(AppLocalizations l10n) => switch (this) {
    PersonColor.tomato => l10n.colorTomato,
    PersonColor.cobalt => l10n.colorCobalt,
    PersonColor.pink => l10n.colorPink,
    PersonColor.lime => l10n.colorLime,
    PersonColor.sun => l10n.colorSun,
    PersonColor.teal => l10n.colorTeal,
    PersonColor.plum => l10n.colorPlum,
    PersonColor.orange => l10n.colorOrange,
    PersonColor.sky => l10n.colorSky,
    PersonColor.forest => l10n.colorForest,
  };
}
