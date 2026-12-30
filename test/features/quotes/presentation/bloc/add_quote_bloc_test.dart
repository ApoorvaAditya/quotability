import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quotability/features/people/application/people_use_cases.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/people/domain/failures/people_failure.dart';
import 'package:quotability/features/quotes/application/add_quote.dart';
import 'package:quotability/features/quotes/application/get_recent_speakers.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';
import 'package:quotability/features/quotes/presentation/bloc/add_quote_bloc.dart';

import '../../../../helpers/fixtures.dart';

class _MockAdd extends Mock implements AddQuote;

class _MockSpeakers extends Mock implements GetRecentSpeakers;

class _MockPeople extends Mock implements GetPeople;

void main() {
  late _MockAdd add;
  late _MockSpeakers speakers;
  late _MockPeople people;
  const failure = QuotesFailure.storage();
  final input = NewQuote(
    turns: NonEmptyList.of(turnOf('Hi')),
    saidOn: dayOf('2026-12-29'),
  );
  final saved = quoteOf(1);

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(input);
  });

  setUp(() {
    add = _MockAdd();
    speakers = _MockSpeakers();
    people = _MockPeople();
    when(() => people(any())).thenAnswer((_) async => right(const []));
  });

  AddQuoteBloc build() => AddQuoteBloc(add, speakers, people);

  blocTest<AddQuoteBloc, AddQuoteState>(
    'offers the recent speakers',
    setUp: () =>
        when(() => speakers(any()))
            .thenAnswer((_) async => right([nameOf('Sam')])),
    build: build,
    act: (bloc) => bloc.add(const AddQuoteEvent.started()),
    expect: () => [
      AddQuoteState(recentSpeakers: [nameOf('Sam')]),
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
      AddQuoteState(people: PeopleDirectory([personOf(1, 'Mom')])),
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
}
