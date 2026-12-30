import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:quotability/features/quotes/data/models/quote_model.dart';

import '../../../helpers/fixtures.dart';

void main() {
  final full = quoteOf(
    1,
    turns: [
      turnOf('Who put the turkey in the dishwasher?', speaker: 'Mom'),
      turnOf(
        'It said dishwasher safe.',
        speaker: 'Dad',
        verb: 'whispered',
        saidTo: 'Mom',
      ),
    ],
    place: "Mom's kitchen",
    situation: 'Thanksgiving dinner',
    isFavorite: true,
    isPrivate: true,
    tags: ['family', 'holidays'],
  );

  test('a quote survives the trip to JSON and back', () {
    final json = jsonDecode(jsonEncode(QuoteModel.fromDomain(full).toJson()));
    final decoded = QuoteModel.fromJson(Map<String, dynamic>.from(json as Map));
    expect(decoded.toDomain(), Some(full));
  });

  test('parts left out are stored as null, and read back as None', () {
    final plain = quoteOf(2, turns: [turnOf('Hi')]);
    final model = QuoteModel.fromDomain(plain);
    expect(model.turns.single.speaker, isNull);
    expect(model.turns.single.verb, isNull);
    expect(model.turns.single.saidTo, isNull);
    expect(model.place, isNull);
    expect(model.situation, isNull);
    expect(model.toDomain(), Some(plain));
  });

  test('the stored shape is pinned: it is what is on disk', () {
    final model = QuoteModel.fromDomain(full);
    expect(jsonDecode(jsonEncode(model.toJson())), {
      'id': full.id.value,
      'turns': [
        {
          'words': 'Who put the turkey in the dishwasher?',
          'speaker': 'Mom',
          'verb': null,
          'saidTo': null,
        },
        {
          'words': 'It said dishwasher safe.',
          'speaker': 'Dad',
          'verb': 'whispered',
          'saidTo': 'Mom',
        },
      ],
      'saidOn': '2026-12-01',
      'createdAt': '2026-12-01T12:00:00.000Z',
      'updatedAt': '2026-12-01T12:00:00.000Z',
      'situation': 'Thanksgiving dinner',
      'place': "Mom's kitchen",
      'isFavorite': true,
      'isPrivate': true,
      'tags': ['family', 'holidays'],
    });
  });

  test('favourite and private default to false, and tags to none, when '
      'missing (as in quotes saved before tags)', () {
    final model = QuoteModel.fromJson({
      'id': idOf(3).value,
      'turns': [
        {'words': 'Hi'},
      ],
      'saidOn': '2026-12-01',
      'createdAt': '2026-12-01T12:00:00.000Z',
      'updatedAt': '2026-12-01T12:00:00.000Z',
    });
    expect(model.isFavorite, isFalse);
    expect(model.isPrivate, isFalse);
    expect(model.tags, isEmpty);
    expect(model.toDomain().isSome(), isTrue);
  });

  group('anything invalid makes the whole quote invalid', () {
    final valid = QuoteModel.fromDomain(full);
    const blankTurn = TurnModel(words: ' ');
    final cases = <String, QuoteModel>{
      'id': valid.copyWith(id: 'not-a-uuid'),
      'no turns': valid.copyWith(turns: []),
      'blank words': valid.copyWith(turns: [blankTurn]),
      'blank speaker': valid.copyWith(
        turns: [const TurnModel(words: 'a', speaker: ' ')],
      ),
      'blank verb': valid.copyWith(
        turns: [const TurnModel(words: 'a', verb: '')],
      ),
      'blank said-to': valid.copyWith(
        turns: [const TurnModel(words: 'a', saidTo: '')],
      ),
      'day': valid.copyWith(saidOn: '2026-02-30'),
      'created': valid.copyWith(createdAt: 'yesterday'),
      'updated': valid.copyWith(updatedAt: ''),
      'situation': valid.copyWith(situation: ''),
      'place': valid.copyWith(place: '  '),
      'tag': valid.copyWith(tags: ['family', '#']),
    };
    for (final MapEntry(:key, :value) in cases.entries) {
      test(key, () => expect(value.toDomain(), const None()));
    }
  });
}
