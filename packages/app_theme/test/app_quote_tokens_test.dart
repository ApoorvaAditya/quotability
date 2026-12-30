import 'package:app_theme/app_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const a = AppQuoteTokens.regular;
  const b = AppQuoteTokens(
    textExtraLarge: 112,
    textLarge: 80,
    textMedium: 56,
    textSmall: 44,
    rowText: 44,
    personName: 144,
    lineHeight: 2.1,
    quietLineHeight: 2.2,
    quietOpacity: 1.5,
    inputRadius: 24,
    cardRadius: 56,
    pillRadius: 1998,
    cardBorder: 4,
    selectionRing: 6,
    personDotRadius: 24,
    stamp: Duration(seconds: 1),
    cardFlyOff: Duration(seconds: 1),
  );

  test('copyWith keeps what is not given and replaces what is', () {
    final same = a.copyWith();
    final changed = a.copyWith(
      textExtraLarge: b.textExtraLarge,
      textLarge: b.textLarge,
      textMedium: b.textMedium,
      textSmall: b.textSmall,
      rowText: b.rowText,
      personName: b.personName,
      lineHeight: b.lineHeight,
      quietLineHeight: b.quietLineHeight,
      quietOpacity: b.quietOpacity,
      inputRadius: b.inputRadius,
      cardRadius: b.cardRadius,
      pillRadius: b.pillRadius,
      cardBorder: b.cardBorder,
      selectionRing: b.selectionRing,
      personDotRadius: b.personDotRadius,
      stamp: b.stamp,
      cardFlyOff: b.cardFlyOff,
    );
    expect(same.textExtraLarge, a.textExtraLarge);
    expect(changed.textExtraLarge, b.textExtraLarge);
    expect(same.textLarge, a.textLarge);
    expect(changed.textLarge, b.textLarge);
    expect(same.textMedium, a.textMedium);
    expect(changed.textMedium, b.textMedium);
    expect(same.textSmall, a.textSmall);
    expect(changed.textSmall, b.textSmall);
    expect(same.rowText, a.rowText);
    expect(changed.rowText, b.rowText);
    expect(same.personName, a.personName);
    expect(changed.personName, b.personName);
    expect(same.lineHeight, a.lineHeight);
    expect(changed.lineHeight, b.lineHeight);
    expect(same.quietLineHeight, a.quietLineHeight);
    expect(changed.quietLineHeight, b.quietLineHeight);
    expect(same.quietOpacity, a.quietOpacity);
    expect(changed.quietOpacity, b.quietOpacity);
    expect(same.inputRadius, a.inputRadius);
    expect(changed.inputRadius, b.inputRadius);
    expect(same.cardRadius, a.cardRadius);
    expect(changed.cardRadius, b.cardRadius);
    expect(same.pillRadius, a.pillRadius);
    expect(changed.pillRadius, b.pillRadius);
    expect(same.cardBorder, a.cardBorder);
    expect(changed.cardBorder, b.cardBorder);
    expect(same.selectionRing, a.selectionRing);
    expect(changed.selectionRing, b.selectionRing);
    expect(same.personDotRadius, a.personDotRadius);
    expect(changed.personDotRadius, b.personDotRadius);
    expect(same.stamp, a.stamp);
    expect(changed.stamp, b.stamp);
    expect(same.cardFlyOff, a.cardFlyOff);
    expect(changed.cardFlyOff, b.cardFlyOff);
  });

  test('lerp blends sizes and switches durations halfway', () {
    expect(a.lerp(null, 0.5), same(a));
    final half = a.lerp(b, 0.5);
    expect(half.textExtraLarge, closeTo(a.textExtraLarge * 1.5, 1e-9));
    expect(half.textLarge, closeTo(a.textLarge * 1.5, 1e-9));
    expect(half.textMedium, closeTo(a.textMedium * 1.5, 1e-9));
    expect(half.textSmall, closeTo(a.textSmall * 1.5, 1e-9));
    expect(half.rowText, closeTo(a.rowText * 1.5, 1e-9));
    expect(half.personName, closeTo(a.personName * 1.5, 1e-9));
    expect(half.lineHeight, closeTo(a.lineHeight * 1.5, 1e-9));
    expect(half.quietLineHeight, closeTo(a.quietLineHeight * 1.5, 1e-9));
    expect(half.quietOpacity, closeTo(a.quietOpacity * 1.5, 1e-9));
    expect(half.inputRadius, closeTo(a.inputRadius * 1.5, 1e-9));
    expect(half.cardRadius, closeTo(a.cardRadius * 1.5, 1e-9));
    expect(half.pillRadius, closeTo(a.pillRadius * 1.5, 1e-9));
    expect(half.cardBorder, closeTo(a.cardBorder * 1.5, 1e-9));
    expect(half.selectionRing, closeTo(a.selectionRing * 1.5, 1e-9));
    expect(half.personDotRadius, closeTo(a.personDotRadius * 1.5, 1e-9));
    expect(half.stamp, b.stamp);
    expect(a.lerp(b, 0.25).stamp, a.stamp);
    expect(half.cardFlyOff, b.cardFlyOff);
    expect(a.lerp(b, 0.25).cardFlyOff, a.cardFlyOff);
    // Overshooting curves are clamped to the two ends.
    expect(a.lerp(b, 2).textSmall, b.textSmall);
    expect(a.lerp(b, -1).textSmall, a.textSmall);
  });

  test('short quotes are set big', () {
    expect(a.textFor(40), a.textExtraLarge);
    expect(a.textFor(41), a.textLarge);
    expect(a.textFor(90), a.textLarge);
    expect(a.textFor(180), a.textMedium);
    expect(a.textFor(181), a.textSmall);
  });

  test('quote sizes that do not grow cannot be built', () {
    expect(
      () => a.copyWith(textMedium: a.textSmall),
      throwsA(isA<AssertionError>()),
    );
  });

  testWidgets('is read from the theme, with a fallback', (tester) async {
    late BuildContext withTokens;
    late BuildContext without;
    await tester.pumpWidget(
      Column(
        children: [
          Theme(
            data: ThemeData(extensions: const [b]),
            child: Builder(
              builder: (context) {
                withTokens = context;
                return const SizedBox.shrink();
              },
            ),
          ),
          Theme(
            data: ThemeData(),
            child: Builder(
              builder: (context) {
                without = context;
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
    expect(withTokens.quoteTokens, same(b));
    expect(without.quoteTokens, same(a));
  });
}
