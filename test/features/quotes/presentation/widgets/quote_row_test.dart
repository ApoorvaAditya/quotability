import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/presentation/widgets/quote_row.dart';
import 'package:quotability/features/quotes/presentation/widgets/redacted_text.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/pump_app.dart';

void main() {
  Future<(int, int)> pump(WidgetTester tester, Quote quote) async {
    var favorites = 0;
    var deletes = 0;
    await tester.pumpApp(
      Scaffold(
        body: QuoteRow(
          quote: quote,
          onFavoriteToggled: () => favorites++,
          onDeletePressed: () => deletes++,
        ),
      ),
    );
    await tester.tap(
      find.byTooltip(
        quote.isFavorite ? 'Remove from favorites' : 'Add to favorites',
      ),
    );
    await tester.tap(find.byTooltip('Delete quote'));
    return (favorites, deletes);
  }

  testWidgets('shows each line, who said it, and when and where', (
    tester,
  ) async {
    final counts = await pump(
      tester,
      quoteOf(
        1,
        turns: [
          turnOf('Who ate my leftovers', speaker: 'Mom', verb: 'yelled'),
          turnOf('Not me'),
        ],
        place: 'Kitchen',
        situation: 'Sunday',
      ),
    );
    expect(find.text('“WHO ATE MY LEFTOVERS”'), findsOneWidget);
    expect(find.text('Mom yelled'), findsOneWidget);
    expect(find.text('“Not me”'), findsOneWidget);
    expect(find.text('Dec 1, 2026 · Kitchen · Sunday'), findsOneWidget);
    expect(counts, (1, 1));
  });

  testWidgets('a favourite offers to be removed from favourites', (
    tester,
  ) async {
    expect(await pump(tester, quoteOf(1, isFavorite: true)), (1, 1));
  });

  testWidgets('a private quote is bars until shown', (tester) async {
    final quote = quoteOf(
      1,
      turns: [turnOf('A secret', speaker: 'Jordan')],
      isPrivate: true,
    );
    await pump(tester, quote);
    expect(find.byType(RedactedText), findsOneWidget);
    expect(find.text('“A secret”'), findsNothing);
    expect(find.text('Private · Jordan'), findsOneWidget);

    await tester.tap(find.text('Show'));
    await tester.pump();
    expect(find.byType(RedactedText), findsNothing);
    expect(find.text('“A secret”'), findsOneWidget);
  });

  testWidgets('a private quote with nobody named says only private', (
    tester,
  ) async {
    await pump(
      tester,
      quoteOf(1, turns: [turnOf('A secret')], isPrivate: true),
    );
    expect(find.text('Private'), findsOneWidget);
  });
}
