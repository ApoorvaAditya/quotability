import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/design_system/adaptive_buttons.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/people/domain/entities/person.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/presentation/widgets/favorite_stamp.dart';
import 'package:quotability/features/quotes/presentation/widgets/quote_row.dart';
import 'package:quotability/features/quotes/presentation/widgets/redacted_text.dart';
import 'package:quotability/theme/theme_context.dart';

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

  testWidgets('tags go with when and where, once shown', (tester) async {
    await pump(tester, quoteOf(1, place: 'Kitchen', tags: ['family']));
    expect(find.text('Dec 1, 2026 · Kitchen · #family'), findsOneWidget);
    await pump(tester, quoteOf(2, isPrivate: true, tags: ['secret']));
    expect(find.text('Dec 1, 2026'), findsOneWidget);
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

  group('a saved person', () {
    final priya = personOf(1, 'Priya');
    final quote = quoteOf(1, turns: [turnOf('Hi', speaker: 'priya')]);

    testWidgets('opens their page from their name', (tester) async {
      final opened = <Person>[];
      await tester.pumpApp(
        Scaffold(
          body: QuoteRow(
            quote: quote,
            people: PeopleDirectory([priya]),
            onSpeakerPressed: opened.add,
          ),
        ),
      );
      await tester.tap(find.text('priya said'));
      expect(opened, [priya]);
    });

    testWidgets('is only underlined without a way to open them', (
      tester,
    ) async {
      await tester.pumpApp(
        Scaffold(
          body: QuoteRow(quote: quote, people: PeopleDirectory([priya])),
        ),
      );
      expect(find.byType(InkWell), findsNothing);
      final text = tester.widget<Text>(find.text('priya said'));
      expect(text.style?.decoration, TextDecoration.underline);
    });
  });

  group('the favourite star', () {
    Future<void> pumpStar(
      WidgetTester tester, {
      required bool favorite,
      bool lessMotion = false,
    }) => tester.pumpApp(
      MediaQuery(
        data: MediaQueryData(disableAnimations: lessMotion),
        child: Scaffold(
          body: QuoteRow(
            quote: quoteOf(1, isFavorite: favorite),
            onFavoriteToggled: () {},
          ),
        ),
      ),
    );

    double scale(WidgetTester tester) => tester
        .widget<Transform>(
          find
              .ancestor(
                of: find.byType(AdaptiveIconButton).first,
                matching: find.byType(Transform),
              )
              .first,
        )
        .transform
        .getMaxScaleOnAxis();

    testWidgets('stays still when first shown', (tester) async {
      await pumpStar(tester, favorite: true);
      await tester.pump(const Duration(milliseconds: 100));
      expect(scale(tester), 1);
    });

    testWidgets('swells once when it changes', (tester) async {
      await pumpStar(tester, favorite: false);
      await pumpStar(tester, favorite: true);
      await tester.pump(AppQuoteTokens.regular.stamp ~/ 2);
      expect(scale(tester), greaterThan(1.2));
      await tester.pumpAndSettle();
      expect(scale(tester), closeTo(1, 0.001));
    });

    testWidgets('stays still when the device asks for less motion', (
      tester,
    ) async {
      await pumpStar(tester, favorite: false, lessMotion: true);
      await pumpStar(tester, favorite: true, lessMotion: true);
      await tester.pump();
      expect(scale(tester), closeTo(1, 0.001));
    });
  });
}
