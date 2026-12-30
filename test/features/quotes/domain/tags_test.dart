import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:quotability/features/quotes/application/add_quote.dart';
import 'package:quotability/features/quotes/domain/value_objects/tag_name.dart';

import '../../../helpers/fixtures.dart';

void main() {
  group('TagName', () {
    test('trims and drops the # someone typed', () {
      expect(
        TagName.create('  #family ').map((t) => t.value),
        right<ValueFailure<String>, String>('family'),
      );
      expect(
        TagName.create('##work trip').map((t) => t.value),
        right<ValueFailure<String>, String>('work trip'),
      );
    });

    test('needs something besides #, up to the limit', () {
      for (final input in ['', ' ', '#', '##', 'x' * (TagName.maxLength + 1)]) {
        expect(TagName.create(input).isLeft(), isTrue, reason: input);
      }
      expect(TagName.create('x' * TagName.maxLength).isRight(), isTrue);
    });

    test('is the same tag whatever the case or accents', () {
      expect(tagOf('Café').isSameAs(tagOf('cafe')), isTrue);
      expect(tagOf('cafe').isSameAs(tagOf('work')), isFalse);
    });
  });

  test('a quote is found by its tags', () {
    final quote = quoteOf(1, turns: [turnOf('Hi')], tags: ['road trip']);
    expect(quote.matches(SearchText.of('road')), isTrue);
    expect(quote.matches(SearchText.of('trip')), isTrue);
    expect(quote.matches(SearchText.of('rip')), isFalse);
  });

  test('an edit keeps the id, when it was saved and the favourite', () {
    final original = quoteOf(1, isFavorite: true, tags: ['old']);
    final edit = NewQuote(
      turns: NonEmptyList.of(turnOf('New words', speaker: 'Sam')),
      saidOn: dayOf('2025-05-05'),
      situation: Some(situationOf('Lunch')),
      place: Some(placeOf('Park')),
      isPrivate: true,
      tags: [tagOf('new')].lock,
    );
    final edited = edit.applyTo(original);
    expect(edited.id, original.id);
    expect(edited.createdAt, original.createdAt);
    expect(edited.isFavorite, isTrue);
    expect(edited.turns, edit.turns);
    expect(edited.saidOn, edit.saidOn);
    expect(edited.situation, edit.situation);
    expect(edited.place, edit.place);
    expect(edited.isPrivate, isTrue);
    expect(edited.tags, [tagOf('new')]);
  });
}
