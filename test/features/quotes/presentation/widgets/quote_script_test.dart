import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/people/domain/entities/person.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/presentation/widgets/quote_script.dart';
import 'package:quotability/features/quotes/presentation/widgets/redacted_text.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/pump_app.dart';

void main() {
  final mom = personOf(1, 'Mom');

  Future<List<Person>> pump(
    WidgetTester tester,
    Quote quote, {
    bool canOpen = true,
  }) async {
    final opened = <Person>[];
    await tester.pumpApp(
      Scaffold(
        body: SingleChildScrollView(
          child: QuoteScript(
            quote: quote,
            people: PeopleDirectory.of([mom]),
            onSpeakerPressed: canOpen ? opened.add : null,
          ),
        ),
      ),
    );
    return opened;
  }

  TextAlign? alignOf(WidgetTester tester, String text) =>
      tester.widget<Text>(find.text(text)).textAlign;

  testWidgets('says when, the date and where on top', (tester) async {
    await pump(
      tester,
      quoteOf(1, place: 'Kitchen', situation: 'Thanksgiving dinner'),
    );
    expect(
      find.text('Thanksgiving dinner · Dec 1, 2026 · Kitchen'),
      findsOneWidget,
    );
  });

  testWidgets('speakers take turns sides, and keep theirs', (tester) async {
    await pump(
      tester,
      quoteOf(
        1,
        turns: [
          turnOf('One', speaker: 'Mom'),
          turnOf('Two', speaker: 'Dad', verb: 'whispered'),
          turnOf('Three'),
          turnOf('Four', speaker: 'mom', verb: 'yelled'),
        ],
      ),
    );
    expect(alignOf(tester, '“One”'), TextAlign.start);
    expect(alignOf(tester, '“Two”'), TextAlign.end);
    expect(alignOf(tester, '“Three”'), TextAlign.end);
    expect(alignOf(tester, '“FOUR”'), TextAlign.start);
    expect(find.text('Dad whispered'), findsOneWidget);
  });

  testWidgets('a line with nobody named starts on the first side', (
    tester,
  ) async {
    await pump(tester, quoteOf(1, turns: [turnOf('Alone')]));
    expect(alignOf(tester, '“Alone”'), TextAlign.start);
  });

  testWidgets("a saved speaker's name opens their page", (tester) async {
    final opened = await pump(
      tester,
      quoteOf(1, turns: [turnOf('Hi', speaker: 'Mom')]),
    );
    final name = tester.widget<Text>(find.text('Mom said'));
    expect(name.style?.decoration, TextDecoration.underline);
    await tester.tap(find.text('Mom said'));
    expect(opened, [mom]);
  });

  testWidgets('without a way to open them, names are text', (tester) async {
    await pump(
      tester,
      quoteOf(1, turns: [turnOf('Hi', speaker: 'Mom')]),
      canOpen: false,
    );
    expect(find.byType(InkWell), findsNothing);
  });

  testWidgets('shows its tags', (tester) async {
    await pump(tester, quoteOf(1, tags: ['family', 'trips']));
    expect(find.widgetWithText(Chip, '#family'), findsOneWidget);
    expect(find.widgetWithText(Chip, '#trips'), findsOneWidget);
  });

  testWidgets('a private quote keeps its tags hidden too', (tester) async {
    await pump(tester, quoteOf(1, isPrivate: true, tags: ['secret']));
    expect(find.text('#secret'), findsNothing);
  });

  testWidgets('a private quote is bars until shown', (tester) async {
    await pump(
      tester,
      quoteOf(1, isPrivate: true, turns: [turnOf('Secret', speaker: 'Mom')]),
    );
    expect(find.byType(RedactedText), findsOneWidget);
    expect(find.text('“Secret”'), findsNothing);
    expect(find.text('Private · Mom'), findsOneWidget);
    await tester.tap(find.text('Show'));
    await tester.pump();
    expect(find.text('“Secret”'), findsOneWidget);
  });

  testWidgets('a private quote with nobody named says only private', (
    tester,
  ) async {
    await pump(tester, quoteOf(1, isPrivate: true, turns: [turnOf('S')]));
    expect(find.text('Private'), findsOneWidget);
  });
}
