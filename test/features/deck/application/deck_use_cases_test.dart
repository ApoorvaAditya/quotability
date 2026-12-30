import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quotability/features/deck/application/get_deck.dart';
import 'package:quotability/features/deck/application/mark_quote_seen.dart';
import 'package:quotability/features/deck/domain/failures/deck_failure.dart';
import 'package:quotability/features/deck/domain/repositories/i_deck_history_repository.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';
import 'package:quotability/features/quotes/domain/repositories/i_quotes_repository.dart';

import '../../../helpers/fixtures.dart';

class _MockQuotes extends Mock implements IQuotesRepository;

class _MockHistory extends Mock implements IDeckHistoryRepository;

void main() {
  late _MockQuotes quotes;
  late _MockHistory history;
  final clock = FakeClock(DateTime.utc(2026, 12, 30, 12));

  setUpAll(() {
    registerFallbackValue(idOf(0));
    registerFallbackValue(DateTime.utc(2000));
  });

  setUp(() {
    quotes = _MockQuotes();
    history = _MockHistory();
  });

  GetDeck getDeck() =>
      GetDeck(quotes, history, clock, FixedRandomSource(const [0.99]));

  group('GetDeck', () {
    final favorite = quoteOf(1, isFavorite: true);
    final plain = quoteOf(2);
    final hidden = quoteOf(3, isPrivate: true);

    test('deals in order, and counts every quote', () async {
      when(quotes.getQuotes)
          .thenAnswer((_) async => right([plain, favorite, hidden]));
      when(history.getLastSeen).thenAnswer((_) async => right(const {}));
      final deal = (await getDeck()(const NoParams()))
          .getOrElse((f) => fail('$f'));
      expect(deal.cards, [favorite, plain]);
      expect(deal.saved, 3);
      expect(deal.today, dayOf('2026-12-30'));
    });

    test('uses when quotes were last seen', () async {
      when(quotes.getQuotes).thenAnswer((_) async => right([plain, favorite]));
      when(history.getLastSeen)
          .thenAnswer((_) async => right({idOf(1): clock.now()}));
      final deal = (await getDeck()(const NoParams()))
          .getOrElse((f) => fail('$f'));
      expect(deal.cards, [plain, favorite]);
    });

    test('still deals without the history', () async {
      when(quotes.getQuotes).thenAnswer((_) async => right([plain]));
      when(history.getLastSeen)
          .thenAnswer((_) async => left(const DeckFailure.storage()));
      final deal = (await getDeck()(const NoParams()))
          .getOrElse((f) => fail('$f'));
      expect(deal.cards, [plain]);
    });

    test('fails when the quotes cannot be read', () async {
      when(quotes.getQuotes)
          .thenAnswer((_) async => left(const QuotesFailure.storage()));
      expect(
        (await getDeck()(const NoParams())).getLeft(),
        const Some(DeckFailure.storage()),
      );
    });
  });

  test('MarkQuoteSeen records now', () async {
    when(() => history.markSeen(any(), any()))
        .thenAnswer((_) async => right(unit));
    expect(
      await MarkQuoteSeen(history, clock)(idOf(1)),
      right<DeckFailure, Unit>(unit),
    );
    verify(() => history.markSeen(idOf(1), clock.now())).called(1);
  });
}
