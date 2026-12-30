import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quotability/features/people/application/people_use_cases.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/people/domain/failures/people_failure.dart';
import 'package:quotability/features/quotes/application/delete_quote.dart';
import 'package:quotability/features/quotes/application/get_quotes.dart';
import 'package:quotability/features/quotes/application/update_quote.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';
import 'package:quotability/features/quotes/presentation/bloc/quotes_bloc.dart';

import '../../../../helpers/fixtures.dart';

class _MockGet extends Mock implements GetQuotes;

class _MockUpdate extends Mock implements UpdateQuote;

class _MockDelete extends Mock implements DeleteQuote;

class _MockPeople extends Mock implements GetPeople;

void main() {
  late _MockGet get;
  late _MockUpdate update;
  late _MockDelete delete;
  late _MockPeople people;
  const failure = QuotesFailure.storage();
  final one = quoteOf(1);
  final two = quoteOf(2, turns: [turnOf('Something else')]);
  final everything = SearchText.of('');

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(one);
    registerFallbackValue(idOf(0));
  });

  setUp(() {
    get = _MockGet();
    update = _MockUpdate();
    delete = _MockDelete();
    people = _MockPeople();
    when(() => people(any())).thenAnswer((_) async => right(const []));
  });

  QuotesBloc build() => QuotesBloc(get, update, delete, people);

  QuotesState loaded(List<Quote> quotes, [SearchText? query]) =>
      QuotesState.loaded(
        quotes: NonEmptyList.of(quotes.first, quotes.skip(1).toList()),
        query: query ?? everything,
      );

  blocTest<QuotesBloc, QuotesState>(
    'loads the quotes',
    setUp: () => when(() => get(any())).thenAnswer((_) async => right([one])),
    build: build,
    act: (bloc) => bloc.add(const QuotesEvent.started()),
    expect: () => [
      const QuotesState.loading(),
      loaded([one]),
    ],
  );

  blocTest<QuotesBloc, QuotesState>(
    'shows the empty state when nothing is saved',
    setUp: () => when(() => get(any())).thenAnswer((_) async => right([])),
    build: build,
    act: (bloc) => bloc.add(const QuotesEvent.started()),
    expect: () => [const QuotesState.loading(), const QuotesState.empty()],
  );

  blocTest<QuotesBloc, QuotesState>(
    'shows an error, and retries from it with a spinner',
    setUp: () => when(() => get(any())).thenAnswer((_) async => left(failure)),
    build: build,
    act: (bloc) => bloc
      ..add(const QuotesEvent.started())
      ..add(const QuotesEvent.started()),
    expect: () => [
      const QuotesState.loading(),
      const QuotesState.error(failure),
      const QuotesState.loading(),
      const QuotesState.error(failure),
    ],
  );

  blocTest<QuotesBloc, QuotesState>(
    'reloads in place, keeping the search',
    setUp: () =>
        when(() => get(any())).thenAnswer((_) async => right([two, one])),
    build: build,
    seed: () => loaded([one], SearchText.of('quote')),
    act: (bloc) => bloc.add(const QuotesEvent.started()),
    expect: () => [
      loaded([two, one], SearchText.of('quote')),
    ],
  );

  blocTest<QuotesBloc, QuotesState>(
    'search narrows what is visible',
    build: build,
    seed: () => loaded([one, two]),
    act: (bloc) => bloc.add(const QuotesEvent.searchChanged('else')),
    expect: () => [
      loaded([one, two], SearchText.of('else')),
    ],
    verify: (bloc) => expect(bloc.state.visibleQuotes, [two]),
  );

  blocTest<QuotesBloc, QuotesState>(
    'search does nothing before the quotes are loaded',
    build: build,
    act: (bloc) => bloc.add(const QuotesEvent.searchChanged('x')),
    expect: () => <QuotesState>[],
  );

  blocTest<QuotesBloc, QuotesState>(
    'toggling a favourite saves it and shows it',
    setUp: () => when(() => update(any())).thenAnswer(
      (invocation) async =>
          right(invocation.positionalArguments.single as Quote),
    ),
    build: build,
    seed: () => loaded([one, two]),
    act: (bloc) => bloc.add(QuotesEvent.favoriteToggled(one)),
    expect: () => [
      loaded([one.copyWith(isFavorite: true), two]),
    ],
  );

  blocTest<QuotesBloc, QuotesState>(
    'a change that fails keeps the list and reports it',
    setUp: () =>
        when(() => update(any())).thenAnswer((_) async => left(failure)),
    build: build,
    seed: () => loaded([one]),
    act: (bloc) => bloc.add(QuotesEvent.favoriteToggled(one)),
    expect: () => [
      QuotesState.loaded(
        quotes: NonEmptyList.of(one),
        query: everything,
        problem: const Some(failure),
      ),
    ],
  );

  blocTest<QuotesBloc, QuotesState>(
    'a change that fails before anything is loaded is an error',
    setUp: () =>
        when(() => delete(any())).thenAnswer((_) async => left(failure)),
    build: build,
    act: (bloc) => bloc.add(QuotesEvent.deleted(one)),
    expect: () => [const QuotesState.error(failure)],
  );

  blocTest<QuotesBloc, QuotesState>(
    'deleting removes the quote, and the last one leaves it empty',
    setUp: () => when(() => delete(any())).thenAnswer((_) async => right(unit)),
    build: build,
    seed: () => loaded([one, two]),
    act: (bloc) => bloc
      ..add(QuotesEvent.deleted(one))
      ..add(QuotesEvent.deleted(two)),
    expect: () => [
      loaded([two]),
      const QuotesState.empty(),
    ],
  );

  for (final seed in [
    const QuotesState.initial(),
    const QuotesState.loading(),
    const QuotesState.empty(),
    const QuotesState.error(failure),
  ]) {
    blocTest<QuotesBloc, QuotesState>(
      'a change before a list is shown, from $seed',
      setUp: () =>
          when(() => delete(any())).thenAnswer((_) async => right(unit)),
      build: build,
      seed: () => seed,
      act: (bloc) => bloc.add(QuotesEvent.deleted(one)),
      expect: () => [
        if (seed != const QuotesState.empty()) const QuotesState.empty(),
      ],
    );

    blocTest<QuotesBloc, QuotesState>(
      'a failed change before a list is shown, from $seed',
      setUp: () =>
          when(() => delete(any())).thenAnswer((_) async => left(failure)),
      build: build,
      seed: () => seed,
      act: (bloc) => bloc.add(QuotesEvent.deleted(one)),
      expect: () => [
        if (seed != const QuotesState.error(failure))
          const QuotesState.error(failure),
      ],
    );
  }

  blocTest<QuotesBloc, QuotesState>(
    'colours the list with the saved people, and keeps them on a change',
    setUp: () {
      when(() => get(any())).thenAnswer((_) async => right([one, two]));
      when(() => people(any()))
          .thenAnswer((_) async => right([personOf(1, 'Sam')]));
      when(() => delete(any())).thenAnswer((_) async => right(unit));
    },
    build: build,
    act: (bloc) => bloc
      ..add(const QuotesEvent.started())
      ..add(QuotesEvent.deleted(one)),
    skip: 1,
    expect: () => [
      QuotesState.loaded(
        quotes: NonEmptyList.of(one, [two]),
        query: everything,
        people: PeopleDirectory([personOf(1, 'Sam')]),
      ),
      QuotesState.loaded(
        quotes: NonEmptyList.of(two),
        query: everything,
        people: PeopleDirectory([personOf(1, 'Sam')]),
      ),
    ],
  );

  blocTest<QuotesBloc, QuotesState>(
    'shows the quotes when the people cannot be read',
    setUp: () {
      when(() => get(any())).thenAnswer((_) async => right([one]));
      when(() => people(any()))
          .thenAnswer((_) async => left(const PeopleFailure.storage()));
    },
    build: build,
    act: (bloc) => bloc.add(const QuotesEvent.started()),
    expect: () => [
      const QuotesState.loading(),
      loaded([one]),
    ],
  );

  test('only a loaded state has visible quotes', () {
    expect(const QuotesState.initial().visibleQuotes, isEmpty);
    expect(const QuotesState.loading().visibleQuotes, isEmpty);
    expect(const QuotesState.empty().visibleQuotes, isEmpty);
    expect(const QuotesState.error(failure).visibleQuotes, isEmpty);
  });
}
