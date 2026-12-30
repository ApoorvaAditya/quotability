import 'package:material_ui/material_ui.dart';

/// Quotability's own design values: how quotes are set, and the shapes,
/// lines and movements of its cards, chips and people.
///
/// Read it with `context.quoteTokens`. The app registers it in its
/// `ThemeData` next to `appDesignTokens`; without that, [regular] is used, so
/// a widget can always read it.
@immutable
final class AppQuoteTokens extends ThemeExtension<AppQuoteTokens> {
  /// Creates the tokens.
  const new({
    required this.textExtraLarge,
    required this.textLarge,
    required this.textMedium,
    required this.textSmall,
    required this.rowText,
    required this.personName,
    required this.lineHeight,
    required this.quietLineHeight,
    required this.quietOpacity,
    required this.inputRadius,
    required this.cardRadius,
    required this.pillRadius,
    required this.cardBorder,
    required this.selectionRing,
    required this.personDotRadius,
    required this.stamp,
    required this.cardFlyOff,
  }) : assert(
         textSmall > 0 &&
             textMedium > textSmall &&
             textLarge > textMedium &&
             textExtraLarge > textLarge,
         'Quote sizes must grow from textSmall to textExtraLarge.',
       );

  /// Quotability's values.
  static const AppQuoteTokens regular = AppQuoteTokens(
    textExtraLarge: 56,
    textLarge: 40,
    textMedium: 28,
    textSmall: 22,
    rowText: 22,
    personName: 72,
    lineHeight: 1.05,
    quietLineHeight: 1.1,
    quietOpacity: 0.75,
    inputRadius: 12,
    cardRadius: 28,
    pillRadius: 999,
    cardBorder: 2,
    selectionRing: 3,
    personDotRadius: 12,
    stamp: Duration(milliseconds: 220),
    cardFlyOff: Duration(milliseconds: 200),
  );

  /// A quote up to 40 characters long.
  final double textExtraLarge;

  /// A quote up to 90 characters long, and the empty deck's line.
  final double textLarge;

  /// A quote up to 180 characters long.
  final double textMedium;

  /// A longer quote.
  final double textSmall;

  /// A quote's first line in the list.
  final double rowText;

  /// A person's name at the top of their page.
  final double personName;

  /// The line height of quotes and names set in the serif.
  final double lineHeight;

  /// The line height of a quote said quietly (whispered).
  final double quietLineHeight;

  /// How strong the ink of a quiet quote is.
  final double quietOpacity;

  /// Text fields and a list row's tag.
  final double inputRadius;

  /// Quote cards and a person's card.
  final double cardRadius;

  /// Chips and the capture button: fully round.
  final double pillRadius;

  /// The edge between the cards stacked in the deck.
  final double cardBorder;

  /// The ring around the chosen colour.
  final double selectionRing;

  /// A person's colour dot in a list.
  final double personDotRadius;

  /// A favourite's star or heart swelling.
  final Duration stamp;

  /// A card flying off the deck.
  final Duration cardFlyOff;

  /// The size a quote [length] characters long is set at: short lines are
  /// big.
  double textFor(int length) => switch (length) {
    <= 40 => textExtraLarge,
    <= 90 => textLarge,
    <= 180 => textMedium,
    _ => textSmall,
  };

  @override
  AppQuoteTokens copyWith({
    double? textExtraLarge,
    double? textLarge,
    double? textMedium,
    double? textSmall,
    double? rowText,
    double? personName,
    double? lineHeight,
    double? quietLineHeight,
    double? quietOpacity,
    double? inputRadius,
    double? cardRadius,
    double? pillRadius,
    double? cardBorder,
    double? selectionRing,
    double? personDotRadius,
    Duration? stamp,
    Duration? cardFlyOff,
  }) => AppQuoteTokens(
    textExtraLarge: textExtraLarge ?? this.textExtraLarge,
    textLarge: textLarge ?? this.textLarge,
    textMedium: textMedium ?? this.textMedium,
    textSmall: textSmall ?? this.textSmall,
    rowText: rowText ?? this.rowText,
    personName: personName ?? this.personName,
    lineHeight: lineHeight ?? this.lineHeight,
    quietLineHeight: quietLineHeight ?? this.quietLineHeight,
    quietOpacity: quietOpacity ?? this.quietOpacity,
    inputRadius: inputRadius ?? this.inputRadius,
    cardRadius: cardRadius ?? this.cardRadius,
    pillRadius: pillRadius ?? this.pillRadius,
    cardBorder: cardBorder ?? this.cardBorder,
    selectionRing: selectionRing ?? this.selectionRing,
    personDotRadius: personDotRadius ?? this.personDotRadius,
    stamp: stamp ?? this.stamp,
    cardFlyOff: cardFlyOff ?? this.cardFlyOff,
  );

  @override
  AppQuoteTokens lerp(covariant AppQuoteTokens? other, double progress) {
    if (other == null) return this;
    // Curves that overshoot would extrapolate past either end; a duration
    // does not blend, so the nearer theme's wins.
    final t = progress.clamp(0.0, 1.0);
    final nearer = t >= 0.5 ? other : this;
    return AppQuoteTokens(
      textExtraLarge:
          textExtraLarge + (other.textExtraLarge - textExtraLarge) * t,
      textLarge: textLarge + (other.textLarge - textLarge) * t,
      textMedium: textMedium + (other.textMedium - textMedium) * t,
      textSmall: textSmall + (other.textSmall - textSmall) * t,
      rowText: rowText + (other.rowText - rowText) * t,
      personName: personName + (other.personName - personName) * t,
      lineHeight: lineHeight + (other.lineHeight - lineHeight) * t,
      quietLineHeight:
          quietLineHeight + (other.quietLineHeight - quietLineHeight) * t,
      quietOpacity: quietOpacity + (other.quietOpacity - quietOpacity) * t,
      inputRadius: inputRadius + (other.inputRadius - inputRadius) * t,
      cardRadius: cardRadius + (other.cardRadius - cardRadius) * t,
      pillRadius: pillRadius + (other.pillRadius - pillRadius) * t,
      cardBorder: cardBorder + (other.cardBorder - cardBorder) * t,
      selectionRing: selectionRing + (other.selectionRing - selectionRing) * t,
      personDotRadius:
          personDotRadius + (other.personDotRadius - personDotRadius) * t,
      stamp: nearer.stamp,
      cardFlyOff: nearer.cardFlyOff,
    );
  }
}

/// Reads [AppQuoteTokens] from the theme.
extension QuoteTokens on BuildContext {
  /// The active [AppQuoteTokens], or [AppQuoteTokens.regular] when the theme
  /// has none.
  AppQuoteTokens get quoteTokens =>
      Theme.of(this).extension<AppQuoteTokens>() ?? AppQuoteTokens.regular;
}
