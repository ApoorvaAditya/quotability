import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/features/deck/presentation/widgets/deck_card.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/people/domain/entities/person.dart';
import 'package:quotability/features/people/domain/value_objects/person_color.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/theme/app_tokens.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/pump_app.dart';

void main() {
  final today = dayOf('2026-12-30');
  final sam = personOf(1, 'Sam', color: PersonColor.lime);

  Future<List<Person>> pump(
    WidgetTester tester,
    Quote quote, {
    PeopleDirectory people = PeopleDirectory.empty,
    bool canOpen = true,
  }) async {
    final opened = <Person>[];
    await tester.pumpApp(
      Scaffold(
        body: SizedBox(
          height: 500,
          child: DeckCard(
            quote: quote,
            people: people,
            today: today,
            onSpeakerPressed: canOpen ? opened.add : null,
          ),
        ),
      ),
    );
    return opened;
  }

  Color ground(WidgetTester tester) =>
      tester
          .widget<Material>(
            find
                .descendant(
                  of: find.byType(DeckCard),
                  matching: find.byType(Material),
                )
                .first,
          )
          .color ??
      fail('no colour');

  testWidgets('a saved speaker colours the card and opens their page', (
    tester,
  ) async {
    final opened = await pump(
      tester,
      quoteOf(1, turns: [turnOf('Hi', speaker: 'Sam')]),
      people: PeopleDirectory.of([sam]),
    );
    expect(ground(tester), PersonHue.lime.color);
    await tester.tap(find.text('Sam said'));
    expect(opened, [sam]);
  });

  testWidgets('without a way to open them, the name is only text', (
    tester,
  ) async {
    await pump(
      tester,
      quoteOf(1, turns: [turnOf('Hi', speaker: 'Sam')]),
      people: PeopleDirectory.of([sam]),
      canOpen: false,
    );
    expect(find.byType(InkWell), findsNothing);
  });

  testWidgets('someone not saved gets the plain card and no link', (
    tester,
  ) async {
    await pump(tester, quoteOf(1, turns: [turnOf('Hi', speaker: 'Dad')]));
    expect(
      ground(tester),
      tester
          .element(find.byType(DeckCard))
          .let((c) => Theme.of(c).colorScheme.surfaceContainerHighest),
    );
    expect(find.text('Dad said'), findsOneWidget);
    expect(find.byType(InkWell), findsNothing);
  });

  testWidgets('every line, when and where, and how long ago', (tester) async {
    await pump(
      tester,
      quoteOf(
        1,
        saidOn: '2024-12-30',
        place: 'Zion',
        situation: 'On the trail',
        turns: [
          turnOf('Who ate it', speaker: 'Mom', verb: 'yelled'),
          turnOf('Not me'),
        ],
      ),
    );
    expect(find.text('2 years ago today'), findsOneWidget);
    expect(find.text('“WHO ATE IT”'), findsOneWidget);
    expect(find.text('Mom yelled'), findsOneWidget);
    expect(find.text('“Not me”'), findsOneWidget);
    expect(find.text('Dec 30, 2024 · Zion · On the trail'), findsOneWidget);
  });

  testWidgets('a favourite shows its star', (tester) async {
    await pump(tester, quoteOf(1, isFavorite: true));
    expect(find.bySemanticsLabel('Remove from favorites'), findsOneWidget);
    expect(find.text('1 year ago today'), findsNothing);
  });

  testWidgets('any other quote keeps the space, with no star', (tester) async {
    await pump(tester, quoteOf(2));
    expect(find.bySemanticsLabel('Remove from favorites'), findsNothing);
    final opacity = tester.widget<Opacity>(
      find.ancestor(of: find.byType(Icon), matching: find.byType(Opacity)),
    );
    expect(opacity.opacity, 0);
  });

  testWidgets('a very long quote shrinks to fit the card', (tester) async {
    await pump(tester, quoteOf(1, turns: [turnOf('word ' * 400)]));
    expect(tester.takeException(), isNull);
  });
}

extension<T> on T {
  R let<R>(R Function(T) f) => f(this);
}
