import 'package:material_ui/material_ui.dart';

// The design tokens (`context.spacing`, `context.radii`, `context.sizes`,
// ...) come with this file, so a widget needs one import for its whole look.
export 'package:app_theme/app_theme.dart';

/// Short-hands for reading the theme from a [BuildContext].
extension ThemeContext on BuildContext {
  /// The active [ThemeData].
  ThemeData get theme => Theme.of(this);

  /// The active [ColorScheme].
  ColorScheme get colorScheme => theme.colorScheme;

  /// The active [TextTheme].
  TextTheme get textTheme => theme.textTheme;
}
