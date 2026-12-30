import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quotability/features/people/application/get_people.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/people/domain/failures/people_failure.dart';
import 'package:quotability/features/quotes/application/delete_quote.dart';
import 'package:quotability/features/quotes/application/get_quotes.dart';
import 'package:quotability/features/quotes/application/update_quote.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';
import 'package:quotability/features/quotes/presentation/bloc/quote_page_bloc.dart';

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
  final two = quoteOf(2);
  final sam = personOf(1, 'Sam');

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
    when(() => get(any())).thenAnswer((_) async => right([one, two]));
    when(() => people(any())).thenAnswer((_) async => right([sam]));
  });

  QuotePageBloc build() => QuotePageBloc(get, update, delete, people);

  QuotePageState ready(
    List<Quote> quotes, {
    Option<QuotesFailure> problem = const None(),
  }) => QuotePageState.ready(
    quotes: quotes.lock,
    people: PeopleDirectory.of([sam]),
    problem: problem,
  );

  blocTest<QuotePageBloc, QuotePageState>(
    'loads every quote and the people',
    build: build,
    act: (bloc) => bloc.add(const QuotePageEvent.started()),
    expect: () => [
      ready([one, two]),
    ],
  );

  blocTest<QuotePageBloc, QuotePageState>(
    'still loads without the people',
    setUp: () =>
        when(() => people(any()))
            .thenAnswer((_) async => left(const PeopleFailure.storage())),
    build: build,
    act: (bloc) => bloc.add(const QuotePageEvent.started()),
    expect: () => [
      QuotePageState.ready(quotes: [one, two].lock),
    ],
  );

  blocTest<QuotePageBloc, QuotePageState>(
    'shows an error, and retries from it with a spinner',
    setUp: () => when(() => get(any())).thenAnswer((_) async => left(failure)),
    build: build,
    act: (bloc) => bloc
      ..add(const QuotePageEvent.started())
      ..add(const QuotePageEvent.started()),
    expect: () => [
      const QuotePageState.error(failure),
      const QuotePageState.loading(),
      const QuotePageState.error(failure),
    ],
  );

  blocTest<QuotePageBloc, QuotePageState>(
    'a favourite is saved and shows',
    setUp: () => when(() => update(any())).thenAnswer(
      (invocation) async =>
          right(invocation.positionalArguments.first as Quote),
    ),
    build: build,
    seed: () => ready([one, two], problem: const Some(failure)),
    act: (bloc) => bloc.add(QuotePageEvent.favoriteToggled(two)),
    expect: () => [
      ready([one, two.copyWith(isFavorite: true)]),
    ],
  );

  blocTest<QuotePageBloc, QuotePageState>(
    'a favourite that cannot be saved is reported',
    setUp: () =>
        when(() => update(any())).thenAnswer((_) async => left(failure)),
    build: build,
    seed: () => ready([one]),
    act: (bloc) => bloc.add(QuotePageEvent.favoriteToggled(one)),
    expect: () => [
      ready([one], problem: const Some(failure)),
    ],
  );

  blocTest<QuotePageBloc, QuotePageState>(
    'deleting closes the page',
    setUp: () => when(() => delete(any())).thenAnswer((_) async => right(unit)),
    build: build,
    seed: () => ready([one, two]),
    act: (bloc) => bloc.add(QuotePageEvent.deleted(one)),
    expect: () => [const QuotePageState.deleted()],
    verify: (_) => verify(() => delete(one.id)).called(1),
  );

  blocTest<QuotePageBloc, QuotePageState>(
    'a delete that fails is reported',
    setUp: () =>
        when(() => delete(any())).thenAnswer((_) async => left(failure)),
    build: build,
    seed: () => ready([one]),
    act: (bloc) => bloc.add(QuotePageEvent.deleted(one)),
    expect: () => [
      ready([one], problem: const Some(failure)),
    ],
  );

  for (final (name, seed) in [
    ('loading', const QuotePageState.loading()),
    ('deleted', const QuotePageState.deleted()),
    ('an error', const QuotePageState.error(failure)),
  ]) {
    blocTest<QuotePageBloc, QuotePageState>(
      'favourite and delete do nothing while $name',
      build: build,
      seed: () => seed,
      act: (bloc) => bloc
        ..add(QuotePageEvent.favoriteToggled(one))
        ..add(QuotePageEvent.deleted(one)),
      expect: () => <QuotePageState>[],
      verify: (_) {
        verifyNever(() => update(any()));
        verifyNever(() => delete(any()));
      },
    );
  }
}
