import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quotability/features/people/application/delete_person.dart';
import 'package:quotability/features/people/application/get_people.dart';
import 'package:quotability/features/people/application/merge_people.dart';
import 'package:quotability/features/people/application/save_name_as_person.dart';
import 'package:quotability/features/people/application/update_person.dart';
import 'package:quotability/features/people/domain/entities/person.dart';
import 'package:quotability/features/people/domain/failures/people_failure.dart';
import 'package:quotability/features/people/domain/repositories/i_people_repository.dart';
import 'package:quotability/features/people/domain/value_objects/person_color.dart';

import '../../../helpers/fixtures.dart';

class _MockRepository extends Mock implements IPeopleRepository;

void main() {
  late _MockRepository repository;
  const failure = PeopleFailure.storage();
  final clock = FakeClock(DateTime.utc(2026, 12, 29, 20));

  setUpAll(() {
    registerFallbackValue(personOf(0, 'Fallback'));
    registerFallbackValue(idOf(0));
  });

  setUp(() {
    repository = _MockRepository();
    when(() => repository.savePerson(any()))
        .thenAnswer((_) async => right(unit));
    when(() => repository.deletePerson(any()))
        .thenAnswer((_) async => right(unit));
  });

  test('GetPeople returns what the repository has', () async {
    final people = [personOf(1, 'Sam')];
    when(repository.getPeople).thenAnswer((_) async => right(people));
    expect(
      await GetPeople(repository)(const NoParams()),
      right<PeopleFailure, List<Person>>(people),
    );
  });

  group('SaveNameAsPerson', () {
    SaveNameAsPerson useCase() =>
        SaveNameAsPerson(repository, SequentialIdGenerator(), clock);

    test('saves a new person with the next colour', () async {
      when(repository.getPeople).thenAnswer(
        (_) async => right([personOf(1, 'Sam', color: PersonColor.tomato)]),
      );
      final person = (await useCase()(nameOf('Dad')))
          .getOrElse((f) => fail('$f'));
      expect(person.name, nameOf('Dad'));
      expect(person.color, PersonColor.cobalt);
      expect(person.aliases, isEmpty);
      expect(person.createdAt, clock.time);
      expect(person.updatedAt, clock.time);
      verify(() => repository.savePerson(person)).called(1);
    });

    test('returns the saved person who already has that name', () async {
      final sam = personOf(1, 'Sam', aliases: ['Sammy']);
      when(repository.getPeople).thenAnswer((_) async => right([sam]));
      expect(
        await useCase()(nameOf('sammy')),
        right<PeopleFailure, Person>(sam),
      );
      verifyNever(() => repository.savePerson(any()));
    });

    test('passes failures on', () async {
      when(repository.getPeople).thenAnswer((_) async => left(failure));
      expect((await useCase()(nameOf('Dad'))).isLeft(), isTrue);
      when(repository.getPeople).thenAnswer((_) async => right(const []));
      when(() => repository.savePerson(any()))
          .thenAnswer((_) async => left(failure));
      expect((await useCase()(nameOf('Dad'))).isLeft(), isTrue);
    });
  });

  test('UpdatePerson stamps when it changed, and saves it', () async {
    final person = personOf(1, 'Sam');
    final updated = (await UpdatePerson(repository, clock)(person))
        .getOrElse((f) => fail('$f'));
    expect(updated, person.copyWith(updatedAt: clock.time));
    verify(() => repository.savePerson(updated)).called(1);
  });

  group('MergePeople', () {
    final keep = personOf(1, 'Priya');
    final remove = personOf(2, 'Pirya');
    final params = MergePeopleParams(keep: keep, remove: remove);

    test('keeps one with both names, and deletes the other', () async {
      final merged = (await MergePeople(repository, clock)(params))
          .getOrElse((f) => fail('$f'));
      expect(merged.id, keep.id);
      expect(merged.aliases, [nameOf('Pirya')]);
      expect(merged.updatedAt, clock.time);
      verifyInOrder([
        () => repository.savePerson(merged),
        () => repository.deletePerson(remove.id),
      ]);
    });

    test('deletes nobody when saving fails', () async {
      when(() => repository.savePerson(any()))
          .thenAnswer((_) async => left(failure));
      expect(
        await MergePeople(repository, clock)(params),
        left<PeopleFailure, Person>(failure),
      );
      verifyNever(() => repository.deletePerson(any()));
    });

    test('passes a failed delete on', () async {
      when(() => repository.deletePerson(any()))
          .thenAnswer((_) async => left(failure));
      expect(
        await MergePeople(repository, clock)(params),
        left<PeopleFailure, Person>(failure),
      );
    });
  });

  test('DeletePerson deletes by id', () async {
    expect(
      await DeletePerson(repository)(idOf(3)),
      right<PeopleFailure, Unit>(unit),
    );
    verify(() => repository.deletePerson(idOf(3))).called(1);
  });
}
