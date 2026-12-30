import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quotability/features/people/data/datasources/people_local_data_source.dart';
import 'package:quotability/features/people/data/datasources/people_local_data_source_impl.dart';
import 'package:quotability/features/people/data/models/person_model.dart';
import 'package:quotability/features/people/data/repositories/people_repository_impl.dart';
import 'package:quotability/features/people/domain/failures/people_failure.dart';
import 'package:quotability/features/people/domain/value_objects/person_color.dart';

import '../../../helpers/fixtures.dart';

class _MockSource extends Mock implements PeopleLocalDataSource;

class _MockLogger extends Mock implements AppLogger;

void main() {
  final priya = personOf(1, 'Priya', color: PersonColor.pink, aliases: ['Pri']);

  group('PersonModel', () {
    test('a person survives the trip to JSON and back', () {
      final json = jsonDecode(
        jsonEncode(PersonModel.fromDomain(priya).toJson()),
      );
      final decoded = PersonModel.fromJson(
        Map<String, dynamic>.from(json as Map),
      );
      expect(decoded.toDomain(), Some(priya));
    });

    test('the stored shape is pinned: it is what is on disk', () {
      expect(jsonDecode(jsonEncode(PersonModel.fromDomain(priya).toJson())), {
        'id': priya.id.value,
        'name': 'Priya',
        'color': 'pink',
        'createdAt': '2026-12-01T00:00:00.000Z',
        'updatedAt': '2026-12-01T00:00:00.000Z',
        'aliases': ['Pri'],
      });
    });

    test('anything invalid reads as None', () {
      final model = PersonModel.fromDomain(priya);
      for (final broken in [
        model.copyWith(id: 'bad'),
        model.copyWith(name: ' '),
        model.copyWith(color: 'chartreuse'),
        model.copyWith(createdAt: 'yesterday'),
        model.copyWith(updatedAt: 'today'),
        model.copyWith(aliases: ['Ok', '']),
      ]) {
        expect(broken.toDomain(), const None(), reason: '$broken');
      }
    });
  });

  group('PeopleLocalDataSourceImpl', () {
    late FakeStorage storage;
    late PeopleLocalDataSourceImpl source;
    final model = PersonModel.fromDomain(priya);

    setUp(() {
      storage = FakeStorage();
      source = PeopleLocalDataSourceImpl(storage);
    });

    test(
      'stores each person under their own id, and reads them back',
      () async {
        expect(
          await source.savePerson(model),
          right<StorageFailure, Unit>(unit),
        );
        expect(storage.data.keys, [model.id]);
        storage.data
          ..['broken'] = '{not json'
          ..['__schema_version'] = '1';
        final stored = (await source.getPeople()).getOrElse((f) => fail('$f'));
        expect(stored.models, [model]);
        expect(stored.unreadable, 1);
      },
    );

    test('deletes by id', () async {
      await source.savePerson(model);
      expect(
        await source.deletePerson(model.id),
        right<StorageFailure, Unit>(unit),
      );
      expect(storage.data, isEmpty);
    });

    test('passes storage failures on', () async {
      storage.failAll(const Some(StorageFailure.unavailable()));
      expect((await source.getPeople()).isLeft(), isTrue);
      expect((await source.savePerson(model)).isLeft(), isTrue);
      expect((await source.deletePerson(model.id)).isLeft(), isTrue);
    });
  });

  group('PeopleRepositoryImpl', () {
    late _MockSource source;
    late _MockLogger logger;
    late PeopleRepositoryImpl repository;

    setUpAll(() => registerFallbackValue(PersonModel.fromDomain(priya)));

    setUp(() {
      source = _MockSource();
      logger = _MockLogger();
      repository = PeopleRepositoryImpl(source, logger);
    });

    test('returns the stored people by name', () async {
      final sam = personOf(2, 'sam');
      final ana = personOf(3, 'Ána');
      when(source.getPeople).thenAnswer(
        (_) async => right((
          models: [sam, priya, ana].map(PersonModel.fromDomain).toList(),
          unreadable: 0,
        )),
      );
      expect((await repository.getPeople()).getOrElse((f) => fail('$f')), [
        ana,
        priya,
        sam,
      ]);
      verifyNever(() => logger.warning(any(), fields: any(named: 'fields')));
    });

    test('leaves out what is not a valid person, and reports it', () async {
      when(source.getPeople).thenAnswer(
        (_) async => right((
          models: [
            PersonModel.fromDomain(priya),
            PersonModel.fromDomain(priya).copyWith(id: 'bad'),
          ],
          unreadable: 1,
        )),
      );
      expect((await repository.getPeople()).getOrElse((f) => fail('$f')), [
        priya,
      ]);
      verify(() => logger.warning(any(), fields: {'count': 2})).called(1);
    });

    test('saves and deletes through the data source', () async {
      when(() => source.savePerson(any())).thenAnswer((_) async => right(unit));
      when(() => source.deletePerson(any()))
          .thenAnswer((_) async => right(unit));
      expect(
        await repository.savePerson(priya),
        right<PeopleFailure, Unit>(unit),
      );
      verify(() => source.savePerson(PersonModel.fromDomain(priya))).called(1);
      expect(
        await repository.deletePerson(priya.id),
        right<PeopleFailure, Unit>(unit),
      );
      verify(() => source.deletePerson(priya.id.value)).called(1);
    });

    test('every storage failure is a storage failure, and is logged', () async {
      for (final failure in const [
        StorageFailure.unavailable(),
        StorageFailure.corrupted(),
      ]) {
        when(source.getPeople).thenAnswer((_) async => left(failure));
        when(() => source.savePerson(any()))
            .thenAnswer((_) async => left(failure));
        when(() => source.deletePerson(any()))
            .thenAnswer((_) async => left(failure));
        expect((await repository.getPeople()).isLeft(), isTrue);
        expect(
          await repository.savePerson(priya),
          left<PeopleFailure, Unit>(const PeopleFailure.storage()),
        );
        expect(
          await repository.deletePerson(priya.id),
          left<PeopleFailure, Unit>(const PeopleFailure.storage()),
        );
      }
      verify(() => logger.error(any(), fields: any(named: 'fields'))).called(6);
    });
  });
}
