import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/people/domain/failures/people_failure.dart';
import 'package:quotability/features/people/domain/near_matches.dart';
import 'package:quotability/features/people/domain/value_objects/person_color.dart';

import '../../../helpers/fixtures.dart';

void main() {
  group('PersonColor', () {
    test('is stored by a name that reads back', () {
      for (final color in PersonColor.values) {
        expect(PersonColor.fromWire(color.wireName), Some(color));
      }
      expect(PersonColor.fromWire('chartreuse'), const None());
    });

    test('hands out the colours in order, then the least used', () {
      expect(PersonColor.nextFor(const []), PersonColor.tomato);
      expect(
        PersonColor.nextFor(const [PersonColor.tomato]),
        PersonColor.cobalt,
      );
      expect(
        PersonColor.nextFor([...PersonColor.values, PersonColor.tomato]),
        PersonColor.cobalt,
      );
    });
  });

  group('Person', () {
    final priya = personOf(1, 'Priya', aliases: ['Pri']);

    test('goes by every name, case and accents aside', () {
      expect(priya.names.map((n) => n.value), ['Priya', 'Pri']);
      expect(priya.isCalled('PRIYA'), isTrue);
      expect(priya.isCalled('pri'), isTrue);
      expect(priya.isCalled('Sam'), isFalse);
    });

    test('keeps the old name as an alias when renamed', () {
      final renamed = priya.renamedTo(nameOf('Priya S'));
      expect(renamed.name, nameOf('Priya S'));
      expect(renamed.aliases, [nameOf('Priya'), nameOf('Pri')]);
    });

    test('renamed to one of its aliases, swaps them', () {
      final renamed = priya.renamedTo(nameOf('Pri'));
      expect(renamed.name, nameOf('Pri'));
      expect(renamed.aliases, [nameOf('Priya')]);
    });

    test('merged, takes the other names without repeats', () {
      final other = personOf(2, 'Pirya', aliases: ['priya', 'P']);
      final merged = priya.mergedWith(other);
      expect(merged.id, priya.id);
      expect(merged.name, priya.name);
      expect(merged.aliases.map((n) => n.value), ['Pri', 'Pirya', 'P']);
    });
  });

  group('PeopleDirectory', () {
    final directory = PeopleDirectory.of([
      personOf(1, 'Priya Shah', aliases: ['Pri']),
      personOf(2, 'Sam'),
    ]);

    test('finds who a name belongs to', () {
      expect(directory.personCalled('pri'), Some(directory.people.first));
      expect(directory.personCalled('Dad'), const None());
      expect(PeopleDirectory.empty.personCalled('Sam'), const None());
    });

    test('searches every name from the start of a word', () {
      expect(directory.search('sha'), [directory.people.first]);
      expect(directory.search('s'), directory.people);
      expect(directory.search('am'), isEmpty);
    });
  });

  group('areNearMatches', () {
    test('a name and the same name with more words', () {
      expect(areNearMatches('Sam', 'Sam Lee'), isTrue);
      expect(areNearMatches('Sam Lee', 'sam'), isTrue);
    });

    test('one letter apart', () {
      expect(areNearMatches('Jon', 'John'), isTrue);
      expect(areNearMatches('John', 'Jon'), isTrue);
      expect(areNearMatches('Mom', 'Mum'), isTrue);
      expect(areNearMatches('Priya', 'Pirya'), isTrue);
      expect(areNearMatches('Sam', 'Sa'), isTrue);
      expect(areNearMatches('Sam', 'Sal'), isTrue);
    });

    test('not the same name, nor far apart ones', () {
      expect(areNearMatches('Sam', 'sam'), isFalse);
      expect(areNearMatches('', 'Sam'), isFalse);
      expect(areNearMatches('Sam', ''), isFalse);
      expect(areNearMatches('Sam', 'Samuel'), isFalse);
      expect(areNearMatches('Sam', 'Max'), isFalse);
      expect(areNearMatches('Sam', 'Mars'), isFalse);
      expect(areNearMatches('Abcd', 'Badc'), isFalse);
      expect(areNearMatches('Abc', 'Acd'), isFalse);
      expect(areNearMatches('Abcd', 'Axcy'), isFalse);
      expect(areNearMatches('Sam Lee', 'Sam Ray'), isFalse);
    });
  });

  test('PeopleFailure has one kind', () {
    expect(const PeopleFailure.storage(), isA<PeopleStorageFailure>());
  });
}
