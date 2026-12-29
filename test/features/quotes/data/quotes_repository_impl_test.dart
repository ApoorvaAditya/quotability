import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quotability/features/quotes/data/datasources/quotes_local_data_source.dart';
import 'package:quotability/features/quotes/data/models/quote_model.dart';
import 'package:quotability/features/quotes/data/repositories/quotes_repository_impl.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';

import '../../../helpers/fixtures.dart';

class _MockSource extends Mock implements QuotesLocalDataSource;

class _MockLogger extends Mock implements AppLogger;

void main() {
  late _MockSource source;
  late _MockLogger logger;
  late QuotesRepositoryImpl repository;

  setUpAll(() => registerFallbackValue(QuoteModel.fromDomain(quoteOf(0))));

  setUp(() {
    source = _MockSource();
    logger = _MockLogger();
    repository = QuotesRepositoryImpl(source, logger);
  });

  test('returns the stored quotes newest first', () async {
    final older = quoteOf(1, saidOn: '2025-01-01');
    final newer = quoteOf(2, saidOn: '2026-01-01');
    when(source.getQuotes).thenAnswer(
      (_) async => right((
        models: [QuoteModel.fromDomain(older), QuoteModel.fromDomain(newer)],
        unreadable: 0,
      )),
    );
    expect((await repository.getQuotes()).getOrElse((f) => fail('$f')), [
      newer,
      older,
    ]);
    verifyNever(() => logger.warning(any(), fields: any(named: 'fields')));
  });

  test('leaves out what is not a valid quote, and reports it', () async {
    final good = quoteOf(1);
    when(source.getQuotes).thenAnswer(
      (_) async => right((
        models: [
          QuoteModel.fromDomain(good),
          QuoteModel.fromDomain(good).copyWith(id: 'bad'),
        ],
        unreadable: 2,
      )),
    );
    expect((await repository.getQuotes()).getOrElse((f) => fail('$f')), [good]);
    verify(() => logger.warning(any(), fields: {'count': 3})).called(1);
  });

  test('saves and deletes through the data source', () async {
    final quote = quoteOf(1);
    when(() => source.saveQuote(any())).thenAnswer((_) async => right(unit));
    when(() => source.deleteQuote(any())).thenAnswer((_) async => right(unit));
    expect(await repository.saveQuote(quote), right<QuotesFailure, Unit>(unit));
    verify(() => source.saveQuote(QuoteModel.fromDomain(quote))).called(1);
    expect(
      await repository.deleteQuote(quote.id),
      right<QuotesFailure, Unit>(unit),
    );
    verify(() => source.deleteQuote(quote.id.value)).called(1);
  });

  test('every storage failure is a storage failure, and is logged', () async {
    for (final failure in const [
      StorageFailure.unavailable(),
      StorageFailure.corrupted(),
    ]) {
      when(source.getQuotes).thenAnswer((_) async => left(failure));
      when(() => source.saveQuote(any()))
          .thenAnswer((_) async => left(failure));
      when(() => source.deleteQuote(any()))
          .thenAnswer((_) async => left(failure));
      expect((await repository.getQuotes()).isLeft(), isTrue);
      expect(
        await repository.saveQuote(quoteOf(1)),
        left<QuotesFailure, Unit>(const QuotesFailure.storage()),
      );
      expect(
        await repository.deleteQuote(idOf(1)),
        left<QuotesFailure, Unit>(const QuotesFailure.storage()),
      );
    }
    verify(() => logger.error(any(), fields: any(named: 'fields'))).called(6);
  });
}
