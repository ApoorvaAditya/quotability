import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quotability/features/deck/data/datasources/deck_history_local_data_source.dart';
import 'package:quotability/features/deck/data/datasources/deck_history_local_data_source_impl.dart';
import 'package:quotability/features/deck/data/repositories/deck_history_repository_impl.dart';
import 'package:quotability/features/deck/domain/failures/deck_failure.dart';

import '../../../helpers/fixtures.dart';

class _MockSource extends Mock implements DeckHistoryLocalDataSource;

class _MockLogger extends Mock implements AppLogger;

void main() {
  final moment = DateTime.utc(2026, 12, 30, 9, 41);

  group('DeckHistoryLocalDataSourceImpl', () {
    late FakeStorage storage;
    late DeckHistoryLocalDataSourceImpl source;

    setUp(() {
      storage = FakeStorage();
      source = DeckHistoryLocalDataSourceImpl(storage);
    });

    test('stores a moment per quote id, and reads them back', () async {
      expect(
        await source.markSeen('a', '2026-12-30T09:41:00.000Z'),
        right<StorageFailure, Unit>(unit),
      );
      storage.data['__schema_version'] = '1';
      expect((await source.getLastSeen()).getOrElse((f) => fail('$f')), {
        'a': '2026-12-30T09:41:00.000Z',
      });
    });

    test('passes storage failures on', () async {
      storage.failAll(const Some(StorageFailure.unavailable()));
      expect((await source.getLastSeen()).isLeft(), isTrue);
      expect((await source.markSeen('a', 'b')).isLeft(), isTrue);
    });
  });

  group('DeckHistoryRepositoryImpl', () {
    late _MockSource source;
    late _MockLogger logger;
    late DeckHistoryRepositoryImpl repository;

    setUp(() {
      source = _MockSource();
      logger = _MockLogger();
      repository = DeckHistoryRepositoryImpl(source, logger);
    });

    test('reads the moments, leaving out what it cannot understand', () async {
      when(source.getLastSeen).thenAnswer(
        (_) async => right({
          idOf(1).value: moment.toIso8601String(),
          'not an id': moment.toIso8601String(),
          idOf(2).value: 'not a moment',
        }),
      );
      expect((await repository.getLastSeen()).getOrElse((f) => fail('$f')), {
        idOf(1): moment,
      });
    });

    test('stores the moment in UTC', () async {
      when(() => source.markSeen(any(), any()))
          .thenAnswer((_) async => right(unit));
      expect(
        await repository.markSeen(idOf(1), moment.toLocal()),
        right<DeckFailure, Unit>(unit),
      );
      verify(() => source.markSeen(idOf(1).value, '2026-12-30T09:41:00.000Z'))
          .called(1);
    });

    test('every storage failure is a storage failure, and is logged', () async {
      for (final failure in const [
        StorageFailure.unavailable(),
        StorageFailure.corrupted(),
      ]) {
        when(source.getLastSeen).thenAnswer((_) async => left(failure));
        when(() => source.markSeen(any(), any()))
            .thenAnswer((_) async => left(failure));
        expect(
          await repository.getLastSeen(),
          left<DeckFailure, Map<UniqueId, DateTime>>(
            const DeckFailure.storage(),
          ),
        );
        expect(
          await repository.markSeen(idOf(1), moment),
          left<DeckFailure, Unit>(const DeckFailure.storage()),
        );
      }
      verify(() => logger.error(any(), fields: any(named: 'fields'))).called(4);
    });
  });
}
