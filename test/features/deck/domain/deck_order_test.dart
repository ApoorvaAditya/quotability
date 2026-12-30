import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quotability/features/deck/domain/deck_order.dart';
import 'package:quotability/features/deck/domain/failures/deck_failure.dart';

import '../../../helpers/fixtures.dart';

void main() {
  final today = dayOf('2026-12-30');
  final now = DateTime.utc(2026, 12, 30, 12);

  test('this day in past years first, the most recent year first', () {
    final dealt = orderDeck(
      quotes: [
        quoteOf(1, saidOn: '2026-11-01'),
        quoteOf(2, saidOn: '2024-12-30'),
        quoteOf(3, saidOn: '2025-12-30'),
        quoteOf(4, saidOn: '2026-12-30'),
      ],
      today: today,
      now: now,
      lastSeen: const {},
      random: FixedRandomSource(const [0]),
    );
    expect(dealt.take(2).map((q) => q.id), [idOf(3), idOf(2)]);
    expect(dealt, hasLength(4));
  });

  test('then favourites not seen for a week, the longest unseen first', () {
    final dealt = orderDeck(
      quotes: [
        quoteOf(1),
        quoteOf(2, isFavorite: true),
        quoteOf(3, isFavorite: true),
        quoteOf(4, isFavorite: true),
        quoteOf(5, isFavorite: true),
        quoteOf(6, isFavorite: true, saidOn: '2025-12-30'),
      ],
      today: today,
      now: now,
      lastSeen: {
        idOf(2): now.subtract(const Duration(days: 8)),
        idOf(3): now.subtract(const Duration(days: 30)),
        idOf(4): now.subtract(const Duration(days: 1)),
      },
      random: FixedRandomSource(const [0]),
    );
    expect(dealt.take(4).map((q) => q.id), [
      idOf(6),
      idOf(5),
      idOf(3),
      idOf(2),
    ]);
    expect(dealt.skip(4).map((q) => q.id).toSet(), {idOf(1), idOf(4)});
  });

  test('two favourites never seen keep their order', () {
    final dealt = orderDeck(
      quotes: [quoteOf(1, isFavorite: true), quoteOf(2, isFavorite: true)],
      today: today,
      now: now,
      lastSeen: const {},
      random: FixedRandomSource(const [0]),
    );
    expect(dealt.map((q) => q.id), [idOf(1), idOf(2)]);
  });

  test('a favourite seen before one never seen comes after it', () {
    for (final quotes in [
      [quoteOf(1, isFavorite: true), quoteOf(2, isFavorite: true)],
      [quoteOf(2, isFavorite: true), quoteOf(1, isFavorite: true)],
    ]) {
      final dealt = orderDeck(
        quotes: quotes,
        today: today,
        now: now,
        lastSeen: {idOf(1): now.subtract(const Duration(days: 9))},
        random: FixedRandomSource(const [0]),
      );
      expect(dealt.map((q) => q.id), [idOf(2), idOf(1)]);
    }
  });

  test('the rest is shuffled by the random source', () {
    final quotes = [for (var i = 1; i <= 4; i++) quoteOf(i)];
    List<UniqueId> dealt(List<double> random) => orderDeck(
      quotes: quotes,
      today: today,
      now: now,
      lastSeen: const {},
      random: FixedRandomSource(random),
    ).map((q) => q.id).toList();
    // Each step swaps the last unshuffled card with the first.
    expect(dealt(const [0]), [idOf(2), idOf(3), idOf(4), idOf(1)]);
    // Each step swaps a card with itself.
    expect(dealt(const [0.99]), [idOf(1), idOf(2), idOf(3), idOf(4)]);
  });

  test('private quotes stay out', () {
    final dealt = orderDeck(
      quotes: [
        quoteOf(1, isPrivate: true),
        quoteOf(2, isPrivate: true, saidOn: '2025-12-30'),
        quoteOf(3),
      ],
      today: today,
      now: now,
      lastSeen: const {},
      random: FixedRandomSource(const [0]),
    );
    expect(dealt.map((q) => q.id), [idOf(3)]);
  });

  test('how many years ago today a quote was said', () {
    expect(yearsAgoToday(quoteOf(1, saidOn: '2025-12-30'), today), 1);
    expect(yearsAgoToday(quoteOf(1, saidOn: '2016-12-30'), today), 10);
    expect(yearsAgoToday(quoteOf(1, saidOn: '2026-12-30'), today), 0);
    expect(yearsAgoToday(quoteOf(1, saidOn: '2025-12-29'), today), 0);
    expect(yearsAgoToday(quoteOf(1, saidOn: '2025-11-30'), today), 0);
  });

  test('DeckFailure has one kind', () {
    expect(const DeckFailure.storage(), isA<DeckStorageFailure>());
  });
}
