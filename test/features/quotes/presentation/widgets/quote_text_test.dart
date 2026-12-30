import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/features/quotes/presentation/widgets/quote_text.dart';
import 'package:quotability/theme/app_tokens.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/pump_app.dart';

void main() {
  test('verbs set the style; unknown verbs and no verb are plain', () {
    final cases = {
      'yelled': VerbStyle.loud,
      'Shouted': VerbStyle.loud,
      'gritó': VerbStyle.loud,
      'whispered': VerbStyle.quiet,
      'susurró': VerbStyle.quiet,
      'sang': VerbStyle.sung,
      'deadpanned': VerbStyle.plain,
    };
    for (final MapEntry(:key, :value) in cases.entries) {
      expect(VerbStyle.of(Some(verbOf(key))), value, reason: key);
    }
    expect(VerbStyle.of(const None()), VerbStyle.plain);
  });

  test('short lines are set big, long lines small', () {
    expect(QuoteSizes.forLength(40), QuoteSizes.extraLarge);
    expect(QuoteSizes.forLength(41), QuoteSizes.large);
    expect(QuoteSizes.forLength(90), QuoteSizes.large);
    expect(QuoteSizes.forLength(180), QuoteSizes.medium);
    expect(QuoteSizes.forLength(181), QuoteSizes.small);
  });

  test('each verb style has its own type', () {
    const ink = AppInk.night;
    final plain = quoteTextStyle(size: 40, color: ink);
    expect(plain.fontFamily, AppFonts.quote);
    expect(plain.fontStyle, isNull);

    final loud = quoteTextStyle(
      size: 40,
      color: ink,
      verbStyle: VerbStyle.loud,
    );
    expect(loud.fontFamily, AppFonts.ui);
    expect(loud.fontWeight, FontWeight.w800);
    expect(loud.fontSize, 32);

    final quiet = quoteTextStyle(
      size: 40,
      color: ink,
      verbStyle: VerbStyle.quiet,
    );
    expect(quiet.fontStyle, FontStyle.italic);
    expect(quiet.fontSize, lessThan(40));
    expect(quiet.color?.a, lessThan(1));

    final sung = quoteTextStyle(
      size: 40,
      color: ink,
      verbStyle: VerbStyle.sung,
    );
    expect(sung.fontStyle, FontStyle.italic);
    expect(sung.fontSize, 40);
  });

  testWidgets('loud lines are set in capitals, others as typed', (
    tester,
  ) async {
    for (final (style, shown) in [
      (VerbStyle.loud, 'IT IS A BIRD'),
      (VerbStyle.plain, 'It is a bird'),
      (VerbStyle.quiet, 'It is a bird'),
      (VerbStyle.sung, 'It is a bird'),
    ]) {
      await tester.pumpApp(
        QuoteText(
          'It is a bird',
          verbStyle: style,
          style: quoteTextStyle(size: 20, color: AppInk.night),
        ),
      );
      expect(find.text(shown), findsOneWidget);
    }
  });

  test('a speaker has a colour; nobody has none', () {
    expect(hueOf(Some(nameOf('Zoë'))), hueOf(Some(nameOf('zoe'))));
    expect(hueOf(const None()), const None());
  });

  test('names get colours spread over all ten, the same every time', () {
    final hues = {
      for (final name in [
        'sam',
        'mom',
        'dad',
        'priya',
        'raj',
        'kim',
        'jo',
        'ana',
        'li',
        'max',
        'zoe',
        'ben',
      ])
        PersonHue.forName(name),
    };
    expect(hues.length, greaterThan(5));
    expect(PersonHue.forName('sam'), PersonHue.forName('sam'));
  });

  test('light hues carry dark text, the rest white', () {
    for (final hue in PersonHue.values) {
      expect(
        hue.onColor,
        hue.darkText ? AppInk.night : AppInk.paper,
        reason: hue.name,
      );
    }
    expect(PersonHue.values.where((h) => h.darkText), hasLength(3));
  });
}
