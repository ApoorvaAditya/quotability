import 'package:app_theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/theme/app_tokens.dart';

/// Single source of truth for the app's look on every platform.
///
/// - Paper and ink: a monochrome scheme with white (or near-black) ground and
///   ink as the only action colour. The colour in the app comes from the
///   people (`PersonHue`), not from the theme.
/// - Inter Tight for everything but quotes, which are set in Instrument Serif
///   by the quotes feature.
/// - Page transitions, scrollbars and tap-target sizes are left to Flutter's
///   platform-aware defaults; `VisualDensity.adaptivePlatformDensity` makes
///   desktop and web denser.
/// - High-contrast variants are provided for the OS accessibility setting.
/// - Every gap, radius, size, stroke, opacity and duration is a design token
///   from `app_theme` (`appDesignTokens`): change a value there, or register
///   a copy here, to re-skin every screen and package at once.
abstract final class AppTheme {
  /// The ink everything is drawn in, light mode.
  static const Color seedColor = AppInk.night;

  /// Light theme.
  static ThemeData light() => _build(Brightness.light);

  /// Dark theme.
  static ThemeData dark() => _build(Brightness.dark);

  /// Light theme used when the OS requests high contrast.
  static ThemeData highContrastLight() =>
      _build(Brightness.light, highContrast: true);

  /// Dark theme used when the OS requests high contrast.
  static ThemeData highContrastDark() =>
      _build(Brightness.dark, highContrast: true);

  static ThemeData _build(Brightness brightness, {bool highContrast = false}) {
    final light = brightness == Brightness.light;
    final ink = light ? AppInk.night : AppInk.chalk;
    final ground = light ? AppInk.paper : AppInk.night;
    final soft = light ? AppInk.soft : AppInk.softNight;
    final dim = switch ((light, highContrast)) {
      (true, false) => AppInk.dim,
      (false, false) => AppInk.dimNight,
      (true, true) => AppInk.night,
      (false, true) => AppInk.chalk,
    };
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: brightness,
          dynamicSchemeVariant: DynamicSchemeVariant.monochrome,
          contrastLevel: highContrast ? 1 : 0,
        ).copyWith(
          primary: ink,
          onPrimary: ground,
          primaryContainer: soft,
          onPrimaryContainer: ink,
          secondaryContainer: soft,
          onSecondaryContainer: ink,
          surface: ground,
          onSurface: ink,
          onSurfaceVariant: dim,
          surfaceContainerLowest: ground,
          surfaceContainerLow: soft,
          surfaceContainer: soft,
          surfaceContainerHigh: soft,
          surfaceContainerHighest: soft,
          outline: dim,
          outlineVariant: light ? AppInk.line : AppInk.lineNight,
          error: light ? AppInk.danger : AppInk.dangerNight,
          onError: ground,
        );
    final base = ThemeData(
      colorScheme: colorScheme,
      scaffoldBackgroundColor: ground,
      fontFamily: AppFonts.ui,
      visualDensity: VisualDensity.adaptivePlatformDensity,
      extensions: const [...appDesignTokens, AppQuoteTokens.regular],
    );
    return base.copyWith(
      textTheme: _withWeights(base.textTheme),
      primaryTextTheme: _withWeights(base.primaryTextTheme),
      appBarTheme: AppBarTheme(
        backgroundColor: ground,
        surfaceTintColor: ground,
        scrolledUnderElevation: 0,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: soft,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            AppQuoteTokens.regular.cardRadius,
          ),
        ),
      ),
      // A chosen chip is ink with paper text, like the capture button.
      chipTheme: ChipThemeData(
        backgroundColor: soft,
        selectedColor: ink,
        checkmarkColor: ground,
        secondaryLabelStyle: TextStyle(color: ground),
        side: BorderSide.none,
        shape: const StadiumBorder(),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: soft,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(
            AppQuoteTokens.regular.inputRadius,
          ),
          borderSide: BorderSide.none,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: ink,
        foregroundColor: ground,
        elevation: 0,
        shape: const StadiumBorder(),
      ),
    );
  }

  /// Inter Tight is one variable font: give each style the weight axis that
  /// matches its `fontWeight`, so medium and bold text is drawn as such.
  static TextTheme _withWeights(TextTheme theme) => theme
      .apply(fontFamily: AppFonts.ui)
      .copyWith(
        displayLarge: _weighted(theme.displayLarge),
        displayMedium: _weighted(theme.displayMedium),
        displaySmall: _weighted(theme.displaySmall),
        headlineLarge: _weighted(theme.headlineLarge),
        headlineMedium: _weighted(theme.headlineMedium),
        headlineSmall: _weighted(theme.headlineSmall),
        titleLarge: _weighted(theme.titleLarge),
        titleMedium: _weighted(theme.titleMedium),
        titleSmall: _weighted(theme.titleSmall),
        bodyLarge: _weighted(theme.bodyLarge),
        bodyMedium: _weighted(theme.bodyMedium),
        bodySmall: _weighted(theme.bodySmall),
        labelLarge: _weighted(theme.labelLarge),
        labelMedium: _weighted(theme.labelMedium),
        labelSmall: _weighted(theme.labelSmall),
      );

  static TextStyle? _weighted(TextStyle? style) => style?.copyWith(
    fontFamily: AppFonts.ui,
    fontVariations: [
      FontVariation.weight((style.fontWeight ?? FontWeight.w400).value * 1.0),
    ],
  );
}
