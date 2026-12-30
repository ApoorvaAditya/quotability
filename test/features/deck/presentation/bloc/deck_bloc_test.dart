import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quotability/features/deck/application/get_deck.dart';
import 'package:quotability/features/deck/application/mark_quote_seen.dart';
import 'package:quotability/features/deck/domain/failures/deck_failure.dart';
import 'package:quotability/features/deck/presentation/bloc/deck_bloc.dart';
import 'package:quotability/features/people/application/get_people.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/people/domain/failures/people_failure.dart';
import 'package:quotability/features/quotes/application/update_quote.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';

import '../../../../helpers/fixtures.dart';

class _MockGetDeck extends Mock implements GetDeck;

class _MockSeen extends Mock implements MarkQuoteSeen;

class _MockUpdate extends Mock implements UpdateQuote;

class _MockPeople extends Mock implements GetPeople;

void main() {
  late _MockGetDeck getDeck;
  late _MockSeen seen;
  late _MockUpdate update;
  late _MockPeople people;
  const failure = DeckFailure.storage();
  final today = dayOf('2026-12-30');
  final one = quoteOf(1);
  final two = quoteOf(2);
  final three = quoteOf(3);
  final sam = personOf(1, 'Sam');

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(one);
    registerFallbackValue(idOf(0));
  });

  Deal deal(List<Quote> cards, {int? saved}) =>
      (cards: cards, saved: saved ?? cards.length, today: today);

  setUp(() {
    getDeck = _MockGetDeck();
    seen = _MockSeen();
    update = _MockUpdate();
    people = _MockPeople();
    when(() => getDeck(any())).thenAnswer((_) async => right(deal([one, two])));
    when(() => seen(any())).thenAnswer((_) async => right(unit));
    when(() => people(any())).thenAnswer((_) async => right([sam]));
  });

  DeckBloc build() => DeckBloc(getDeck, seen, update, people);

  DeckState ready(
    List<Quote> cards, {
    int position = 0,
    Option<DeckFailure> problem = const None(),
  }) => DeckState.ready(
    cards: NonEmptyList.of(cards.first, cards.skip(1).toList()),
    position: position,
    saved: cards.length,
    today: today,
    people: PeopleDirectory.of([sam]),
    problem: problem,
  );

  blocTest<DeckBloc, DeckState>(
    'deals, and records the card in front as seen',
    build: build,
    act: (bloc) => bloc.add(const DeckEvent.started()),
    expect: () => [
      ready([one, two]),
    ],
    verify: (_) => verify(() => seen(one.id)).called(1),
  );

  blocTest<DeckBloc, DeckState>(
    'still deals without the people',
    setUp: () =>
        when(() => people(any()))
            .thenAnswer((_) async => left(const PeopleFailure.storage())),
    build: build,
    act: (bloc) => bloc.add(const DeckEvent.started()),
    expect: () => [
      DeckState.ready(
        cards: NonEmptyList.of(one, [two]),
        position: 0,
        saved: 2,
        today: today,
      ),
    ],
  );

  blocTest<DeckBloc, DeckState>(
    'is empty when nothing can be dealt, counting what is saved',
    setUp: () =>
        when(() => getDeck(any()))
            .thenAnswer((_) async => right(deal(const [], saved: 3))),
    build: build,
    act: (bloc) => bloc.add(const DeckEvent.started()),
    expect: () => [const DeckState.empty(saved: 3)],
  );

  blocTest<DeckBloc, DeckState>(
    'shows an error, and retries from it with a spinner',
    setUp: () =>
        when(() => getDeck(any())).thenAnswer((_) async => left(failure)),
    build: build,
    act: (bloc) => bloc
      ..add(const DeckEvent.started())
      ..add(const DeckEvent.started()),
    expect: () => [
      const DeckState.error(failure),
      const DeckState.loading(),
      const DeckState.error(failure),
    ],
  );

  blocTest<DeckBloc, DeckState>(
    'next shows the next card, then the first again',
    build: build,
    seed: () => ready([one, two]),
    act: (bloc) => bloc
      ..add(const DeckEvent.next())
      ..add(const DeckEvent.next()),
    expect: () => [
      ready([one, two], position: 1),
      ready([one, two]),
    ],
    verify: (_) {
      verify(() => seen(two.id)).called(1);
      verify(() => seen(one.id)).called(1);
    },
  );

  blocTest<DeckBloc, DeckState>(
    'next clears a reported problem',
    build: build,
    seed: () => ready([one, two], problem: const Some(failure)),
    act: (bloc) => bloc.add(const DeckEvent.next()),
    expect: () => [
      ready([one, two], position: 1),
    ],
  );

  blocTest<DeckBloc, DeckState>(
    'shuffle deals again from the front',
    setUp: () =>
        when(() => getDeck(any()))
            .thenAnswer((_) async => right(deal([three, one, two]))),
    build: build,
    seed: () => ready([one, two], position: 1),
    act: (bloc) => bloc.add(const DeckEvent.shuffled()),
    expect: () => [
      ready([three, one, two]),
    ],
  );

  blocTest<DeckBloc, DeckState>(
    'a favourite is saved and shows on its card',
    setUp: () => when(() => update(any())).thenAnswer(
      (invocation) async =>
          right(invocation.positionalArguments.first as Quote),
    ),
    build: build,
    seed: () => ready([one, two], position: 1),
    act: (bloc) => bloc.add(DeckEvent.favoriteToggled(two)),
    expect: () => [
      ready([one, two.copyWith(isFavorite: true)], position: 1),
    ],
  );

  blocTest<DeckBloc, DeckState>(
    'a favourite that cannot be saved is reported',
    setUp: () =>
        when(() => update(any()))
            .thenAnswer((_) async => left(const QuotesFailure.storage())),
    build: build,
    seed: () => ready([one, two]),
    act: (bloc) => bloc.add(DeckEvent.favoriteToggled(one)),
    expect: () => [
      ready([one, two], problem: const Some(failure)),
    ],
  );

  for (final (name, seed) in [
    ('loading', const DeckState.loading()),
    ('empty', const DeckState.empty(saved: 0)),
    ('an error', const DeckState.error(failure)),
  ]) {
    blocTest<DeckBloc, DeckState>(
      'next and favourite do nothing while $name',
      build: build,
      seed: () => seed,
      act: (bloc) => bloc
        ..add(const DeckEvent.next())
        ..add(DeckEvent.favoriteToggled(one)),
      expect: () => <DeckState>[],
      verify: (_) => verifyNever(() => update(any())),
    );
  }

  test(
    'the cards from the front wrap around, at most as many as there are',
    () {
      final state = DeckReady(
        cards: NonEmptyList.of(one, [two, three]),
        position: 2,
        saved: 3,
        today: today,
      );
      expect(state.top, three);
      expect(state.upcoming(3), [three, one, two]);
      expect(state.upcoming(5), [three, one, two]);
    },
  );
}
