import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:quotability/features/quotes/domain/value_objects/bounded_text.dart';
import 'package:quotability/features/quotes/domain/value_objects/person_name.dart';
import 'package:quotability/features/quotes/domain/value_objects/place_label.dart';
import 'package:quotability/features/quotes/domain/value_objects/quote_situation.dart';
import 'package:quotability/features/quotes/domain/value_objects/quote_words.dart';
import 'package:quotability/features/quotes/domain/value_objects/speech_verb.dart';

void main() {
  group('boundedText', () {
    test('trims, and keeps text up to the limit', () {
      expect(
        boundedText('  hi  ', maxLength: 2),
        right<ValueFailure<String>, String>('hi'),
      );
    });

    test('rejects empty and blank text', () {
      for (final input in ['', '   ', '\n']) {
        expect(
          boundedText(input, maxLength: 5),
          left<ValueFailure<String>, String>(
            ValueFailure.invalidFormat(failedValue: input),
          ),
        );
      }
    });

    test('rejects text over the limit', () {
      expect(
        boundedText('abc', maxLength: 2),
        left<ValueFailure<String>, String>(
          const ValueFailure.aboveMaximum(failedValue: 'abc', max: '2'),
        ),
      );
    });
  });

  test('every text value object trims and checks its own limit', () {
    final cases = <(String, int, Option<String> Function(String))>[
      (
        'words',
        QuoteWords.maxLength,
        (t) => QuoteWords.create(t).toOption().map((v) => v.value),
      ),
      (
        'name',
        PersonName.maxLength,
        (t) => PersonName.create(t).toOption().map((v) => v.value),
      ),
      (
        'verb',
        SpeechVerb.maxLength,
        (t) => SpeechVerb.create(t).toOption().map((v) => v.value),
      ),
      (
        'situation',
        QuoteSituation.maxLength,
        (t) => QuoteSituation.create(t).toOption().map((v) => v.value),
      ),
      (
        'place',
        PlaceLabel.maxLength,
        (t) => PlaceLabel.create(t).toOption().map((v) => v.value),
      ),
    ];
    for (final (name, max, create) in cases) {
      expect(create(' ok '), const Some('ok'), reason: name);
      expect(create('x' * max), Some('x' * max), reason: name);
      expect(create('x' * (max + 1)), const None(), reason: name);
      expect(create(' '), const None(), reason: name);
    }
  });

  test('the limits leave room for real use', () {
    expect(QuoteWords.maxLength, greaterThanOrEqualTo(1000));
    expect(PersonName.maxLength, greaterThanOrEqualTo(50));
  });
}
