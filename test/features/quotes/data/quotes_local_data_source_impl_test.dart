import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:quotability/features/quotes/data/datasources/quotes_local_data_source_impl.dart';
import 'package:quotability/features/quotes/data/models/quote_model.dart';

import '../../../helpers/fixtures.dart';

void main() {
  late FakeStorage storage;
  late QuotesLocalDataSourceImpl source;
  final model = QuoteModel.fromDomain(quoteOf(1));

  setUp(() {
    storage = FakeStorage();
    source = QuotesLocalDataSourceImpl(storage);
  });

  test('stores each quote under its own id, as JSON', () async {
    expect(await source.saveQuote(model), right<StorageFailure, Unit>(unit));
    expect(storage.data.keys, [model.id]);
    expect(
      QuoteModel.fromJson(
        Map<String, dynamic>.from(
          jsonDecode(storage.data[model.id] ?? '') as Map,
        ),
      ),
      model,
    );
  });

  test('reads every quote back, and counts what it cannot read', () async {
    await source.saveQuote(model);
    storage.data
      ..['broken'] = '{not json'
      ..['wrong'] = '{"id": 3}'
      ..['__schema_version'] = '1';
    final stored = (await source.getQuotes()).getOrElse((f) => fail('$f'));
    expect(stored.models, [model]);
    expect(stored.unreadable, 2);
  });

  test('deletes by id', () async {
    await source.saveQuote(model);
    expect(
      await source.deleteQuote(model.id),
      right<StorageFailure, Unit>(unit),
    );
    expect(storage.data, isEmpty);
  });

  test('passes storage failures on', () async {
    storage.failAll(const Some(StorageFailure.unavailable()));
    expect((await source.getQuotes()).isLeft(), isTrue);
    expect((await source.saveQuote(model)).isLeft(), isTrue);
    expect((await source.deleteQuote(model.id)).isLeft(), isTrue);
  });
}
