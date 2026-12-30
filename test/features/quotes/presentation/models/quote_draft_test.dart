import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:quotability/features/quotes/application/add_quote.dart';
import 'package:quotability/features/quotes/presentation/models/quote_draft.dart';

import '../../../../helpers/fixtures.dart';

void main() {
  final day = dayOf('2026-12-29');

  test('starts with one empty line, and nothing to save', () {
    final draft = QuoteDraft(saidOn: day);
    expect(draft.turns, [const TurnDraft(key: 0)]);
    expect(draft.newQuote, const None());
    expect(draft.hasText, isFalse);
    expect(draft.canRemoveTurn, isFalse);
  });

  test('a line needs words; empty parts are left out', () {
    expect(const TurnDraft(key: 0, speaker: 'Sam').turn, const None());
    expect(
      const TurnDraft(key: 0, words: ' Hi ', speaker: ' ').turn,
      Some(turnOf('Hi')),
    );
    expect(
      const TurnDraft(
        key: 0,
        words: 'Hi',
        speaker: 'Sam',
        verb: 'yelled',
        saidTo: 'Kim',
      ).turn,
      Some(turnOf('Hi', speaker: 'Sam', verb: 'yelled', saidTo: 'Kim')),
    );
  });

  test('text that is too long makes the line invalid', () {
    expect(TurnDraft(key: 0, words: 'Hi', verb: 'x' * 1000).turn, const None());
  });

  test('builds the quote to save from every line and detail', () {
    final draft = QuoteDraft(
      saidOn: day,
      turns: const [
        TurnDraft(key: 0, words: 'Hello', speaker: 'Sam'),
        TurnDraft(key: 1, words: 'Hi'),
      ],
      place: 'Chicago',
      situation: 'At lunch',
      isPrivate: true,
    );
    expect(
      draft.newQuote,
      Some(
        NewQuote(
          turns: NonEmptyList.of(turnOf('Hello', speaker: 'Sam'), [
            turnOf('Hi'),
          ]),
          saidOn: day,
          place: Some(placeOf('Chicago')),
          situation: Some(situationOf('At lunch')),
          isPrivate: true,
        ),
      ),
    );
    expect(draft.hasText, isTrue);
  });

  test('any invalid line or detail means nothing to save', () {
    final good = QuoteDraft(
      saidOn: day,
      turns: const [TurnDraft(key: 0, words: 'Hello')],
    );
    expect(good.newQuote.isSome(), isTrue);
    expect(good.withNewTurn().newQuote, const None(), reason: 'empty line');
    expect(good.copyWith(place: 'x' * 1000).newQuote, const None());
    expect(good.copyWith(situation: 'x' * 1000).newQuote, const None());
  });

  test('lines can be added, changed and removed, but never the last', () {
    final draft = QuoteDraft(saidOn: day).withNewTurn().withNewTurn();
    expect(draft.turns.map((t) => t.key), [0, 1, 2]);
    expect(draft.canRemoveTurn, isTrue);

    final changed = draft.updateTurn(1, (t) => t.copyWith(words: 'Reply'));
    expect(changed.turns[1].words, 'Reply');
    expect(changed.turns[0].words, '');

    final removed = changed.withoutTurn(0).withoutTurn(2);
    expect(removed.turns, [const TurnDraft(key: 1, words: 'Reply')]);
    expect(removed.withoutTurn(1), removed);
    expect(removed.withNewTurn().turns.last.key, 2);
  });

  test('anything typed counts as text', () {
    final draft = QuoteDraft(saidOn: day);
    expect(draft.copyWith(place: 'x').hasText, isTrue);
    expect(draft.copyWith(situation: 'x').hasText, isTrue);
    expect(
      draft.updateTurn(0, (t) => t.copyWith(saidTo: 'Kim')).hasText,
      isTrue,
    );
    expect(draft.copyWith(place: '  ').hasText, isFalse);
  });
}
