import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quotability/features/people/application/get_people.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/people/domain/failures/people_failure.dart';
import 'package:quotability/features/quotes/application/add_quote.dart';
import 'package:quotability/features/quotes/application/get_known_tags.dart';
import 'package:quotability/features/quotes/application/get_quotes.dart';
import 'package:quotability/features/quotes/application/get_recent_speakers.dart';
import 'package:quotability/features/quotes/application/update_quote.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';
import 'package:quotability/features/quotes/presentation/bloc/add_quote_bloc.dart';

import '../../../../helpers/fixtures.dart';

class _MockAdd extends Mock implements AddQuote;

class _MockSpeakers extends Mock implements GetRecentSpeakers;

class _MockPeople extends Mock implements GetPeople;

class _MockUpdate extends Mock implements UpdateQuote;

class _MockGetQuotes extends Mock implements GetQuotes;

class _MockTags extends Mock implements GetKnownTags;

void main() {
  late _MockAdd add;
  late _MockSpeakers speakers;
  late _MockPeople people;
  late _MockUpdate update;
  late _MockGetQuotes getQuotes;
  late _MockTags tags;
  const failure = QuotesFailure.storage();
  final input = NewQuote(
    turns: NonEmptyList.of(turnOf('Hi')),
    saidOn: dayOf('2026-12-29'),
  );
  final saved = quoteOf(1);

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(input);
    registerFallbackValue(quoteOf(0));
  });

  setUp(() {
    add = _MockAdd();
    speakers = _MockSpeakers();
    people = _MockPeople();
    update = _MockUpdate();
    getQuotes = _MockGetQuotes();
    tags = _MockTags();
    when(() => people(any())).thenAnswer((_) async => right(const []));
    when(() => tags(any())).thenAnswer((_) async => right(const []));
  });

  AddQuoteBloc build() =>
      AddQuoteBloc(add, update, getQuotes, speakers, tags, people);

  blocTest<AddQuoteBloc, AddQuoteState>(
    'offers the recent speakers',
    setUp: () =>
        when(() => speakers(any()))
            .thenAnswer((_) async => right([nameOf('Sam')])),
    build: build,
    act: (bloc) => bloc.add(const AddQuoteEvent.started()),
    expect: () => [
      AddQuoteState(recentSpeakers: [nameOf('Sam')].lock),
    ],
  );

  blocTest<AddQuoteBloc, AddQuoteState>(
    'offers the saved people too',
    setUp: () {
      when(() => speakers(any())).thenAnswer((_) async => right(const []));
      when(() => people(any()))
          .thenAnswer((_) async => right([personOf(1, 'Mom')]));
    },
    build: build,
    act: (bloc) => bloc.add(const AddQuoteEvent.started()),
    expect: () => [
      AddQuoteState(people: PeopleDirectory.of([personOf(1, 'Mom')])),
    ],
  );

  blocTest<AddQuoteBloc, AddQuoteState>(
    'without people when they cannot be read',
    setUp: () {
      when(() => speakers(any())).thenAnswer((_) async => right(const []));
      when(() => people(any()))
          .thenAnswer((_) async => left(const PeopleFailure.storage()));
    },
    build: build,
    act: (bloc) => bloc.add(const AddQuoteEvent.started()),
    expect: () => [const AddQuoteState()],
  );

  blocTest<AddQuoteBloc, AddQuoteState>(
    'without names when they cannot be read',
    setUp: () =>
        when(() => speakers(any())).thenAnswer((_) async => left(failure)),
    build: build,
    act: (bloc) => bloc.add(const AddQuoteEvent.started()),
    expect: () => [const AddQuoteState()],
  );

  blocTest<AddQuoteBloc, AddQuoteState>(
    'saves, then says it is saved',
    setUp: () => when(() => add(any())).thenAnswer((_) async => right(saved)),
    build: build,
    act: (bloc) => bloc.add(AddQuoteEvent.saved(input)),
    expect: () => [
      const AddQuoteState(status: AddQuoteStatus.saving()),
      AddQuoteState(status: AddQuoteStatus.saved(saved)),
    ],
    verify: (_) => verify(() => add(input)).called(1),
  );

  blocTest<AddQuoteBloc, AddQuoteState>(
    'reports a failed save',
    setUp: () => when(() => add(any())).thenAnswer((_) async => left(failure)),
    build: build,
    act: (bloc) => bloc.add(AddQuoteEvent.saved(input)),
    expect: () => [
      const AddQuoteState(status: AddQuoteStatus.saving()),
      const AddQuoteState(status: AddQuoteStatus.failed(failure)),
    ],
  );

  blocTest<AddQuoteBloc, AddQuoteState>(
    'offers the tags in use, and goes on without them',
    setUp: () {
      when(() => speakers(any())).thenAnswer((_) async => right(const []));
      when(() => tags(any())).thenAnswer((_) async => right([tagOf('family')]));
    },
    build: build,
    act: (bloc) => bloc.add(const AddQuoteEvent.started()),
    expect: () => [
      AddQuoteState(knownTags: [tagOf('family')].lock),
    ],
  );

  blocTest<AddQuoteBloc, AddQuoteState>(
    'keeps the tags it had when they cannot be read',
    setUp: () {
      when(() => speakers(any())).thenAnswer((_) async => right(const []));
      when(() => tags(any())).thenAnswer((_) async => left(failure));
    },
    build: build,
    seed: () => AddQuoteState(knownTags: [tagOf('work')].lock),
    act: (bloc) => bloc.add(const AddQuoteEvent.started()),
    expect: () => <AddQuoteState>[],
  );

  group('editing', () {
    final original = quoteOf(
      7,
      isFavorite: true,
      turns: [turnOf('Old words', speaker: 'Sam')],
    );

    setUp(() {
      when(() => speakers(any())).thenAnswer((_) async => right(const []));
      when(() => getQuotes(any())).thenAnswer((_) async => right([original]));
    });

    blocTest<AddQuoteBloc, AddQuoteState>(
      'loads the saved quote to edit',
      build: build,
      act: (bloc) =>
          bloc.add(AddQuoteEvent.started(editing: Some(original.id.value))),
      expect: () => [
        const AddQuoteState(target: AddQuoteTarget.loading()),
        AddQuoteState(target: AddQuoteTarget.editing(original)),
      ],
    );

    blocTest<AddQuoteBloc, AddQuoteState>(
      'a quote that is not saved is missing',
      build: build,
      act: (bloc) =>
          bloc.add(AddQuoteEvent.started(editing: Some(idOf(9).value))),
      expect: () => [
        const AddQuoteState(target: AddQuoteTarget.loading()),
        const AddQuoteState(target: AddQuoteTarget.missing()),
      ],
    );

    blocTest<AddQuoteBloc, AddQuoteState>(
      'an address that is no id is missing too',
      build: build,
      act: (bloc) =>
          bloc.add(const AddQuoteEvent.started(editing: Some('nope'))),
      expect: () => [
        const AddQuoteState(target: AddQuoteTarget.loading()),
        const AddQuoteState(target: AddQuoteTarget.missing()),
      ],
      verify: (_) => verifyNever(() => getQuotes(any())),
    );

    blocTest<AddQuoteBloc, AddQuoteState>(
      'says when the quotes cannot be read',
      setUp: () =>
          when(() => getQuotes(any())).thenAnswer((_) async => left(failure)),
      build: build,
      act: (bloc) =>
          bloc.add(AddQuoteEvent.started(editing: Some(original.id.value))),
      expect: () => [
        const AddQuoteState(target: AddQuoteTarget.loading()),
        const AddQuoteState(target: AddQuoteTarget.unavailable(failure)),
      ],
    );

    blocTest<AddQuoteBloc, AddQuoteState>(
      'saves over the quote, keeping its id and favourite',
      setUp: () => when(() => update(any())).thenAnswer(
        (invocation) async =>
            right(invocation.positionalArguments.first as Quote),
      ),
      build: build,
      seed: () => AddQuoteState(target: AddQuoteTarget.editing(original)),
      act: (bloc) => bloc.add(AddQuoteEvent.saved(input)),
      expect: () => [
        AddQuoteState(
          target: AddQuoteTarget.editing(original),
          status: const AddQuoteStatus.saving(),
        ),
        AddQuoteState(
          target: AddQuoteTarget.editing(original),
          status: AddQuoteStatus.saved(input.applyTo(original)),
        ),
      ],
      verify: (_) {
        verify(() => update(input.applyTo(original))).called(1);
        verifyNever(() => add(any()));
      },
    );
  });

  for (final target in const [
    AddQuoteTarget.loading(),
    AddQuoteTarget.missing(),
    AddQuoteTarget.unavailable(QuotesFailure.storage()),
  ]) {
    blocTest<AddQuoteBloc, AddQuoteState>(
      'saves nothing while there is no form ($target)',
      build: build,
      seed: () => AddQuoteState(target: target),
      act: (bloc) => bloc.add(AddQuoteEvent.saved(input)),
      expect: () => <AddQuoteState>[],
      verify: (_) {
        verifyNever(() => add(any()));
        verifyNever(() => update(any()));
      },
    );
  }
}
