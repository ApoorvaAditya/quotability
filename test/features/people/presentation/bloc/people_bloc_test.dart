import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quotability/features/people/application/delete_person.dart';
import 'package:quotability/features/people/application/get_people.dart';
import 'package:quotability/features/people/application/merge_people.dart';
import 'package:quotability/features/people/application/save_name_as_person.dart';
import 'package:quotability/features/people/application/update_person.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/people/domain/entities/person.dart';
import 'package:quotability/features/people/domain/failures/people_failure.dart';
import 'package:quotability/features/people/domain/value_objects/person_color.dart';
import 'package:quotability/features/people/presentation/bloc/people_bloc.dart';
import 'package:quotability/features/quotes/application/get_quotes.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';

import '../../../../helpers/fixtures.dart';

class _MockGetPeople extends Mock implements GetPeople;

class _MockGetQuotes extends Mock implements GetQuotes;

class _MockSave extends Mock implements SaveNameAsPerson;

class _MockUpdate extends Mock implements UpdatePerson;

class _MockMerge extends Mock implements MergePeople;

class _MockDelete extends Mock implements DeletePerson;

void main() {
  late _MockGetPeople getPeople;
  late _MockGetQuotes getQuotes;
  late _MockSave save;
  late _MockUpdate update;
  late _MockMerge merge;
  late _MockDelete delete;
  const failure = PeopleFailure.storage();
  final priya = personOf(1, 'Priya');
  final pirya = personOf(2, 'Pirya', color: PersonColor.lime);
  final quote = quoteOf(1, turns: [turnOf('Hi', speaker: 'Priya')]);

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(priya);
    registerFallbackValue(nameOf('Fallback'));
    registerFallbackValue(idOf(0));
    registerFallbackValue(MergePeopleParams(keep: priya, remove: pirya));
  });

  setUp(() {
    getPeople = _MockGetPeople();
    getQuotes = _MockGetQuotes();
    save = _MockSave();
    update = _MockUpdate();
    merge = _MockMerge();
    delete = _MockDelete();
    when(() => getPeople(any())).thenAnswer((_) async => right([priya]));
    when(() => getQuotes(any())).thenAnswer((_) async => right([quote]));
  });

  PeopleBloc build() =>
      PeopleBloc(getPeople, getQuotes, save, update, merge, delete);

  final ready = PeopleState.ready(people: [priya].lock, quotes: [quote].lock);

  blocTest<PeopleBloc, PeopleState>(
    'loads the people and their quotes',
    build: build,
    act: (bloc) => bloc.add(const PeopleEvent.started()),
    expect: () => [ready],
  );

  blocTest<PeopleBloc, PeopleState>(
    'still shows the people when the quotes cannot be read',
    setUp: () =>
        when(() => getQuotes(any()))
            .thenAnswer((_) async => left(const QuotesFailure.storage())),
    build: build,
    act: (bloc) => bloc.add(const PeopleEvent.started()),
    expect: () => [
      PeopleState.ready(people: [priya].lock, quotes: const IListConst([])),
    ],
  );

  blocTest<PeopleBloc, PeopleState>(
    'shows an error when the people cannot be read',
    setUp: () =>
        when(() => getPeople(any())).thenAnswer((_) async => left(failure)),
    build: build,
    act: (bloc) => bloc.add(const PeopleEvent.started()),
    expect: () => [const PeopleState.error(failure)],
  );

  group('each change runs, then reloads', () {
    final changes = <String, (PeopleEvent, void Function())>{
      'save a name': (
        PeopleEvent.nameSaved(nameOf('Sam')),
        () => verify(() => save(nameOf('Sam'))).called(1),
      ),
      'rename': (
        PeopleEvent.renamed(priya, nameOf('Priya S')),
        () =>
            verify(() => update(priya.renamedTo(nameOf('Priya S')))).called(1),
      ),
      'recolour': (
        PeopleEvent.recoloured(priya, PersonColor.sun),
        () =>
            verify(() => update(priya.copyWith(color: PersonColor.sun)))
                .called(1),
      ),
      'merge': (
        PeopleEvent.merged(keep: priya, remove: pirya),
        () =>
            verify(() => merge(MergePeopleParams(keep: priya, remove: pirya)))
                .called(1),
      ),
      'delete': (
        PeopleEvent.deleted(pirya),
        () => verify(() => delete(pirya.id)).called(1),
      ),
    };

    void answer(
      Either<PeopleFailure, Person> person,
      Either<PeopleFailure, Unit> done,
    ) {
      when(() => save(any())).thenAnswer((_) async => person);
      when(() => update(any())).thenAnswer((_) async => person);
      when(() => merge(any())).thenAnswer((_) async => person);
      when(() => delete(any())).thenAnswer((_) async => done);
    }

    for (final MapEntry(key: name, value: (event, verified))
        in changes.entries) {
      blocTest<PeopleBloc, PeopleState>(
        '$name, then shows what is stored',
        setUp: () => answer(right(priya), right(unit)),
        build: build,
        seed: () => PeopleState.ready(
          people: [priya, pirya].lock,
          quotes: const IListConst([]),
        ),
        act: (bloc) => bloc.add(event),
        expect: () => [ready],
        verify: (_) => verified(),
      );

      blocTest<PeopleBloc, PeopleState>(
        '$name that fails keeps the list and reports it',
        setUp: () => answer(left(failure), left(failure)),
        build: build,
        seed: () => ready,
        act: (bloc) => bloc.add(event),
        expect: () => [
          PeopleState.ready(
            people: [priya].lock,
            quotes: [quote].lock,
            problem: const Some(failure),
          ),
        ],
      );

      blocTest<PeopleBloc, PeopleState>(
        '$name that fails before anything loaded shows an error',
        setUp: () => answer(left(failure), left(failure)),
        build: build,
        act: (bloc) => bloc.add(event),
        expect: () => [const PeopleState.error(failure)],
      );
    }
  });

  group('what the screens show', () {
    final sam = personOf(3, 'Sam', aliases: ['Sammy']);
    final view = PeopleReady(
      people: [priya, pirya, sam].lock,
      quotes: [
        quoteOf(
          1,
          turns: [
            turnOf('Hi', speaker: 'priya'),
            turnOf('Hey', speaker: 'Dad'),
            turnOf('Yo'),
          ],
        ),
        quoteOf(
          2,
          turns: [
            turnOf('One', speaker: 'Mom'),
            turnOf('Two', speaker: 'mom'),
            turnOf('Three', speaker: 'Sammy'),
          ],
        ),
      ].lock,
    );

    test('a directory of the saved people', () {
      expect(view.directory, PeopleDirectory.of([priya, pirya, sam]));
    });

    test('a person by id', () {
      expect(view.personWithId(sam.id), Some(sam));
      expect(view.personWithId(idOf(9)), const None());
    });

    test("a person's quotes, under any of their names", () {
      expect(view.quotesOf(priya), [view.quotes.first]);
      expect(view.quotesOf(sam), [view.quotes.last]);
      expect(view.quotesOf(pirya), isEmpty);
    });

    test('names nobody saved, most lines first, each once', () {
      expect(view.unsavedNames, [
        (name: nameOf('Mom'), lines: 2),
        (name: nameOf('Dad'), lines: 1),
      ]);
    });

    test('other people who may be the same person', () {
      expect(view.nearMatchesOf(priya), [pirya]);
      expect(view.nearMatchesOf(sam), isEmpty);
    });
  });
}
