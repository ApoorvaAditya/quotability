import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quotability/features/quotes/application/add_quote.dart';
import 'package:quotability/features/quotes/application/delete_quote.dart';
import 'package:quotability/features/quotes/application/get_known_tags.dart';
import 'package:quotability/features/quotes/application/get_quotes.dart';
import 'package:quotability/features/quotes/application/get_recent_speakers.dart';
import 'package:quotability/features/quotes/application/update_quote.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';
import 'package:quotability/features/quotes/domain/repositories/i_quotes_repository.dart';
import 'package:quotability/features/quotes/domain/value_objects/person_name.dart';

import '../../../helpers/fixtures.dart';

class _MockRepository extends Mock implements IQuotesRepository;

void main() {
  late _MockRepository repository;
  const failure = QuotesFailure.storage();

  setUpAll(() => registerFallbackValue(quoteOf(0)));

  setUp(() => repository = _MockRepository());

  test('GetQuotes returns what the repository has', () async {
    final quotes = [quoteOf(1)];
    when(repository.getQuotes).thenAnswer((_) async => right(quotes));
    expect(
      await GetQuotes(repository)(const NoParams()),
      right<QuotesFailure, List<Quote>>(quotes),
    );
  });

  group('AddQuote', () {
    final clock = FakeClock(DateTime.utc(2026, 12, 29, 20, 14));
    final ids = SequentialIdGenerator();
    final input = NewQuote(
      turns: NonEmptyList.of(turnOf('Hi')),
      saidOn: dayOf('2026-12-29'),
      place: Some(placeOf('Chicago')),
      isPrivate: true,
      tags: [tagOf('family')].lock,
    );

    test('saves a quote with a new id and the time it was saved', () async {
      when(() => repository.saveQuote(any()))
          .thenAnswer((_) async => right(unit));
      final result = await AddQuote(repository, ids, clock)(input);
      final quote = result.getOrElse((f) => fail('$f'));
      expect(quote.turns, input.turns);
      expect(quote.saidOn, input.saidOn);
      expect(quote.place, input.place);
      expect(quote.situation, const None());
      expect(quote.isPrivate, isTrue);
      expect(quote.isFavorite, isFalse);
      expect(quote.tags, [tagOf('family')]);
      expect(quote.createdAt, clock.time);
      expect(quote.updatedAt, clock.time);
      verify(() => repository.saveQuote(quote)).called(1);
    });

    test('passes a failure on', () async {
      when(() => repository.saveQuote(any()))
          .thenAnswer((_) async => left(failure));
      expect(
        await AddQuote(repository, ids, clock)(input),
        left<QuotesFailure, Quote>(failure),
      );
    });
  });

  group('UpdateQuote', () {
    final clock = FakeClock(DateTime.utc(2027));

    test('stamps when it changed, and saves it', () async {
      when(() => repository.saveQuote(any()))
          .thenAnswer((_) async => right(unit));
      final quote = quoteOf(1, isFavorite: true);
      final updated = (await UpdateQuote(repository, clock)(quote))
          .getOrElse((f) => fail('$f'));
      expect(updated, quote.copyWith(updatedAt: clock.time));
      verify(() => repository.saveQuote(updated)).called(1);
    });

    test('passes a failure on', () async {
      when(() => repository.saveQuote(any()))
          .thenAnswer((_) async => left(failure));
      expect(
        (await UpdateQuote(repository, clock)(quoteOf(1))).isLeft(),
        isTrue,
      );
    });
  });

  test('DeleteQuote deletes by id', () async {
    when(() => repository.deleteQuote(idOf(1)))
        .thenAnswer((_) async => right(unit));
    expect(
      await DeleteQuote(repository)(idOf(1)),
      right<QuotesFailure, Unit>(unit),
    );
  });

  group('GetRecentSpeakers', () {
    test(
      'lists each speaker once, most recent first, up to the limit',
      () async {
        when(repository.getQuotes).thenAnswer(
          (_) async => right([
            quoteOf(
              1,
              turns: [
                turnOf('a', speaker: 'Zoë'),
                turnOf('b'),
                turnOf('c', speaker: 'Raj'),
              ],
            ),
            quoteOf(2, turns: [turnOf('d', speaker: 'zoe')]),
            for (var i = 0; i < 10; i++)
              quoteOf(10 + i, turns: [turnOf('e', speaker: 'P$i')]),
          ]),
        );
        final names = (await GetRecentSpeakers(repository)(const NoParams()))
            .getOrElse((f) => fail('$f'));
        expect(names.map((n) => n.value), [
          'Zoë',
          'Raj',
          'P0',
          'P1',
          'P2',
          'P3',
          'P4',
          'P5',
        ]);
        expect(names, hasLength(GetRecentSpeakers.limit));
      },
    );

    test('passes a failure on', () async {
      when(repository.getQuotes).thenAnswer((_) async => left(failure));
      expect(
        await GetRecentSpeakers(repository)(const NoParams()),
        left<QuotesFailure, List<PersonName>>(failure),
      );
    });
  });

  group('GetKnownTags', () {
    test('lists each tag once, as first typed, the most used first', () async {
      when(repository.getQuotes).thenAnswer(
        (_) async => right([
          quoteOf(1, tags: ['Work', 'family']),
          quoteOf(2, tags: ['family']),
          quoteOf(3, tags: ['FAMILY', 'trips']),
          quoteOf(4),
        ]),
      );
      final tags = (await GetKnownTags(repository)(const NoParams()))
          .getOrElse((f) => fail('$f'));
      expect(tags.first.value, 'family');
      expect(tags.map((t) => t.value).toSet(), {'family', 'Work', 'trips'});
      expect(tags, hasLength(3));
    });

    test('passes a failure on', () async {
      when(repository.getQuotes).thenAnswer((_) async => left(failure));
      expect(
        (await GetKnownTags(repository)(const NoParams())).isLeft(),
        isTrue,
      );
    });
  });
}
