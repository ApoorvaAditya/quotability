import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';

import '../../../helpers/fixtures.dart';

void main() {
  group('Turn.matches', () {
    final turn = turnOf('Not today, Satan', speaker: 'Zoë', saidTo: 'Raj');

    test('finds the start of a word of the words, speaker or said-to', () {
      for (final query in ['today', 'sat', 'zoe', 'ZOË', 'raj', '']) {
        expect(turn.matches(SearchText.of(query)), isTrue, reason: query);
      }
    });

    test('does not find the middle of a word or what is not there', () {
      for (final query in ['oday', 'mom']) {
        expect(turn.matches(SearchText.of(query)), isFalse, reason: query);
      }
    });
  });

  group('Quote.matches', () {
    final quote = quoteOf(
      1,
      turns: [
        turnOf('Hello there'),
        turnOf('General Kenobi', speaker: 'Ben'),
      ],
      place: 'Kitchen',
      situation: 'Thanksgiving dinner',
    );

    test('looks through every line, the place and the situation', () {
      for (final query in ['hello', 'kenobi', 'ben', 'kitchen', 'thanks']) {
        expect(quote.matches(SearchText.of(query)), isTrue, reason: query);
      }
    });

    test('finds nothing that is not there', () {
      expect(quote.matches(SearchText.of('garage')), isFalse);
      expect(quoteOf(2).matches(SearchText.of('kitchen')), isFalse);
    });
  });

  test('newestFirst orders by the day said, then by when it was saved', () {
    final older = quoteOf(1, saidOn: '2026-01-01');
    final sameDayEarly = quoteOf(
      2,
      saidOn: '2026-06-01',
      createdAt: DateTime.utc(2026, 6, 1, 8),
    );
    final sameDayLate = quoteOf(
      3,
      saidOn: '2026-06-01',
      createdAt: DateTime.utc(2026, 6, 1, 20),
    );
    expect([older, sameDayEarly, sameDayLate]..sort(Quote.newestFirst), [
      sameDayLate,
      sameDayEarly,
      older,
    ]);
  });
}
