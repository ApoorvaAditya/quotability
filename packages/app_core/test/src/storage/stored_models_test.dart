import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:fpdart/fpdart.dart';
import 'package:test/test.dart';

void main() {
  int fromJson(Map<String, dynamic> json) => json['n'] as int;

  group('readJsonModels', () {
    test('decodes each entry and counts the ones it cannot read', () async {
      final storage = FakeStorage({
        'a': '{"n": 1}',
        'b': 'not json',
        'c': '{"n": "x"}',
        'd': '{"n": 4}',
      });

      final stored = (await storage.readJsonModels(fromJson))
          .getOrElse((failure) => fail('$failure'));

      expect(stored.models, [1, 4]);
      expect(stored.unreadable, 2);
    });

    test('a failed read is the storage failure', () async {
      final storage = FakeStorage()
        ..readAllFailure = const Some(StorageFailure.unavailable());

      expect(
        await storage.readJsonModels(fromJson),
        left<StorageFailure, StoredModels<int>>(
          const StorageFailure.unavailable(),
        ),
      );
    });
  });

  group('valid', () {
    Option<int> positive(int n) => n > 0 ? Some(n) : const None();

    test('keeps what toDomain accepts and reports the rest', () {
      final skipped = <int>[];
      const stored = (models: [3, -1, 2], unreadable: 2);

      expect(stored.valid(positive, onSkipped: skipped.add), [3, 2]);
      expect(skipped, [3]);
    });

    test('says nothing when every entry is valid', () {
      final skipped = <int>[];
      const stored = (models: [1, 2], unreadable: 0);

      expect(stored.valid(positive, onSkipped: skipped.add), [1, 2]);
      expect(skipped, isEmpty);
    });
  });
}
