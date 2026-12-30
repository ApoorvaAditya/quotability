import 'package:bloc_test/bloc_test.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/quotes/application/add_quote.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';
import 'package:quotability/features/quotes/presentation/bloc/add_quote_bloc.dart';
import 'package:quotability/features/quotes/presentation/pages/add_quote_view.dart';
import 'package:quotability/theme/app_theme.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/pump_router.dart';

class _MockBloc extends MockBloc<AddQuoteEvent, AddQuoteState>
    implements AddQuoteBloc;

void main() {
  late _MockBloc bloc;
  final today = dayOf('2026-12-29');
  const home = Key('home');

  setUpAll(() => registerFallbackValue(const AddQuoteEvent.started()));

  setUp(() => bloc = _MockBloc());

  Future<void> pump(
    WidgetTester tester, {
    AddQuoteState state = const AddQuoteState(),
    Stream<AddQuoteState>? states,
    ThemeData? theme,
  }) async {
    whenListen(
      bloc,
      states ?? const Stream<AddQuoteState>.empty(),
      initialState: state,
    );
    await pumpWithRouter(
      tester,
      const Scaffold(key: home),
      newScreen: BlocProvider<AddQuoteBloc>.value(
        value: bloc,
        child: AddQuoteView(today: today),
      ),
      initialLocation: '/new',
      theme: theme,
    );
    await tester.pumpAndSettle();
  }

  Finder words([int index = 0]) => find.byType(TextField).at(index);

  /// Scrolls [finder] into view, then taps it.
  Future<void> tap(WidgetTester tester, Finder finder) async {
    // Typing scrolls the caret into view with an animation: let it finish.
    await tester.pumpAndSettle();
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
  }

  /// Scrolls the form until [finder] is built and on screen.
  Future<void> reveal(WidgetTester tester, Finder finder) async {
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      finder,
      200,
      scrollable: find.byType(Scrollable).first,
    );
  }

  ButtonStyleButton saveButton(WidgetTester tester) =>
      tester.widget<ButtonStyleButton>(
        find.ancestor(
          of: find.text('Save'),
          matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
        ),
      );

  NewQuote savedQuote() {
    final event = verify(() => bloc.add(captureAny())).captured.last;
    return switch (event) {
      AddQuoteSaved(:final quote) => quote,
      _ => fail('expected a save, got $event'),
    };
  }

  testWidgets('saving needs words, and saves just the words', (tester) async {
    await pump(tester);
    expect(saveButton(tester).onPressed, isNull);

    await tester.enterTextVisible(words(), '  Not today  ');
    await tester.pump();
    await tap(tester, find.text('Save'));
    final quote = savedQuote();
    expect(quote.turns.items, [turnOf('Not today')]);
    expect(quote.saidOn, today);
    expect(quote.place, const None());
    expect(quote.isPrivate, isFalse);
  });

  testWidgets('who, how, to whom, where, when and private all go in', (
    tester,
  ) async {
    await pump(
      tester,
      state: AddQuoteState(recentSpeakers: [nameOf('Sam'), nameOf('Mom')].lock),
    );
    await tester.enterTextVisible(words(), 'Who ate my leftovers?');
    await tap(tester, find.widgetWithText(ChoiceChip, 'Mom'));
    await tap(tester, find.widgetWithText(ChoiceChip, 'yelled'));
    await tester.pump();
    await tap(tester, find.text('To whom'));
    await tester.pump();
    await tester.enterTextVisible(
      find.widgetWithText(TextField, 'Said to'),
      'Dad',
    );
    await tap(tester, find.text('Where'));
    await tester.pump();
    await tester.enterTextVisible(
      find.widgetWithText(TextField, 'Where'),
      'Kitchen',
    );
    await tap(tester, find.text('When'));
    await tester.pump();
    await tester.enterTextVisible(
      find.widgetWithText(TextField, 'When'),
      'Sunday',
    );
    await tap(tester, find.text('Private'));
    await tester.pump();
    await tap(tester, find.text('Save'));

    final quote = savedQuote();
    expect(quote.turns.items, [
      turnOf(
        'Who ate my leftovers?',
        speaker: 'Mom',
        verb: 'yelled',
        saidTo: 'Dad',
      ),
    ]);
    expect(quote.place, Some(placeOf('Kitchen')));
    expect(quote.situation, Some(situationOf('Sunday')));
    expect(quote.isPrivate, isTrue);
  });

  testWidgets('a chosen speaker and verb can be taken back', (tester) async {
    await pump(
      tester,
      state: AddQuoteState(recentSpeakers: [nameOf('Sam')].lock),
    );
    await tester.enterTextVisible(words(), 'Hi');
    await tap(tester, find.widgetWithText(ChoiceChip, 'Sam'));
    await tap(tester, find.widgetWithText(ChoiceChip, 'whispered'));
    await tester.pump();
    await tap(tester, find.widgetWithText(ChoiceChip, 'Sam'));
    await tap(tester, find.widgetWithText(ChoiceChip, 'said'));
    await tester.pump();
    await tap(tester, find.text('Save'));
    expect(savedQuote().turns.items, [turnOf('Hi')]);
  });

  testWidgets('a new name is typed, then shown as a chosen chip', (
    tester,
  ) async {
    await pump(tester);
    await tester.enterTextVisible(words(), 'Hi');
    await tap(tester, find.text('Name'));
    await tester.pump();
    await tester.enterTextVisible(
      find.widgetWithText(TextField, 'Who said it'),
      'Priya',
    );
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(find.widgetWithText(ChoiceChip, 'Priya'), findsOneWidget);
    await tap(tester, find.text('Save'));
    expect(savedQuote().turns.items, [turnOf('Hi', speaker: 'Priya')]);

    await tap(tester, find.widgetWithText(ChoiceChip, 'Priya'));
    await tester.pump();
    expect(find.widgetWithText(ChoiceChip, 'Priya'), findsNothing);
  });

  testWidgets('typing a name suggests saved people, then recent names', (
    tester,
  ) async {
    await pump(
      tester,
      state: AddQuoteState(
        recentSpeakers: [nameOf('Priya'), nameOf('Pat'), nameOf('Sam')].lock,
        people: PeopleDirectory.of([
          personOf(1, 'Pirya', aliases: ['Priya']),
        ]),
      ),
    );
    await tester.enterTextVisible(words(), 'Hi');
    await tap(tester, find.text('Name'));
    await tester.pump();
    final field = find.widgetWithText(TextField, 'Who said it');
    await tester.enterTextVisible(field, 'p');
    await tester.pump();
    expect(find.widgetWithText(ActionChip, 'Pirya'), findsOneWidget);
    expect(find.widgetWithText(ActionChip, 'Pat'), findsOneWidget);
    expect(find.widgetWithText(ActionChip, 'Priya'), findsNothing);
    expect(find.widgetWithText(ActionChip, 'Sam'), findsNothing);

    await tap(tester, find.widgetWithText(ActionChip, 'Pat'));
    await tester.pump();
    expect(find.widgetWithText(ChoiceChip, 'Pat'), findsOneWidget);
    await tap(tester, find.text('Save'));
    expect(savedQuote().turns.items, [turnOf('Hi', speaker: 'Pat')]);
  });

  group('tags', () {
    testWidgets('typed tags are added once, and can be removed', (
      tester,
    ) async {
      await pump(tester);
      await tester.enterTextVisible(words(), 'Hi');
      await reveal(tester, find.text('Tag'));
      await tap(tester, find.text('Tag'));
      await tester.pump();
      final field = find.widgetWithText(TextField, 'Add a tag');
      await tester.enterTextVisible(field, '#family');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();
      await tester.enterTextVisible(field, 'Family');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();
      expect(find.widgetWithText(InputChip, '#family'), findsOneWidget);
      await tap(tester, find.text('Save'));
      expect(savedQuote().tags, [tagOf('family')]);

      await tap(tester, find.byTooltip('Remove #family'));
      await tester.pump();
      expect(find.widgetWithText(InputChip, '#family'), findsNothing);
    });

    testWidgets('tags in use are offered, and Return on nothing closes', (
      tester,
    ) async {
      await pump(
        tester,
        state: AddQuoteState(knownTags: [tagOf('family'), tagOf('work')].lock),
      );
      await tester.enterTextVisible(words(), 'Hi');
      await reveal(tester, find.text('Tag'));
      await tap(tester, find.text('Tag'));
      await tester.pump();
      expect(find.widgetWithText(ActionChip, '#family'), findsOneWidget);
      expect(find.widgetWithText(ActionChip, '#work'), findsOneWidget);
      final field = find.widgetWithText(TextField, 'Add a tag');
      await tester.enterTextVisible(field, 'wo');
      await tester.pump();
      expect(find.widgetWithText(ActionChip, '#family'), findsNothing);
      await tap(tester, find.widgetWithText(ActionChip, '#work'));
      await tester.pump();
      expect(find.widgetWithText(InputChip, '#work'), findsOneWidget);
      // Once added, it is no longer offered.
      expect(find.widgetWithText(ActionChip, '#work'), findsNothing);

      await tester.enterTextVisible(field, ' ');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();
      expect(find.widgetWithText(TextField, 'Add a tag'), findsNothing);
      expect(find.text('Tag'), findsOneWidget);
    });
  });

  group('editing a saved quote', () {
    final original = quoteOf(
      5,
      place: 'Park',
      situation: 'Lunch',
      tags: ['family'],
      turns: [turnOf('Old words', speaker: 'Sam')],
    );
    final editing = AddQuoteState(target: AddQuoteTarget.editing(original));

    testWidgets('opens filled in, under its own title', (tester) async {
      await pump(tester, state: editing);
      expect(find.text('Edit quote'), findsOneWidget);
      expect(find.widgetWithText(TextField, 'Old words'), findsOneWidget);
      expect(find.widgetWithText(ChoiceChip, 'Sam'), findsOneWidget);
      await reveal(tester, find.widgetWithText(InputChip, '#family'));
      expect(find.widgetWithText(TextField, 'Park'), findsOneWidget);
      expect(find.widgetWithText(TextField, 'Lunch'), findsOneWidget);
    });

    testWidgets('saves the change', (tester) async {
      await pump(tester, state: editing);
      await tester.enterTextVisible(words(), 'New words');
      await tap(tester, find.text('Save'));
      final quote = savedQuote();
      expect(quote.turns.items, [turnOf('New words', speaker: 'Sam')]);
      expect(quote.tags, [tagOf('family')]);
    });

    testWidgets('closes at once when nothing changed', (tester) async {
      await pump(tester, state: editing);
      await tester.tap(find.byTooltip('Cancel'));
      await tester.pumpAndSettle();
      expect(find.byKey(home), findsOneWidget);
    });

    testWidgets('asks before throwing away a change', (tester) async {
      await pump(tester, state: editing);
      await tester.enterTextVisible(words(), 'Changed');
      await tester.tap(find.byTooltip('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('Discard'), findsOneWidget);
    });

    for (final (name, target, text) in [
      ('loading', const AddQuoteTarget.loading(), null),
      (
        'missing',
        const AddQuoteTarget.missing(),
        "This quote isn't saved any more.",
      ),
      (
        'unreadable',
        const AddQuoteTarget.unavailable(QuotesFailure.storage()),
        "Couldn't reach your saved quotes. Please try again.",
      ),
    ]) {
      testWidgets('while $name, there is a way out', (tester) async {
        whenListen(
          bloc,
          const Stream<AddQuoteState>.empty(),
          initialState: AddQuoteState(target: target),
        );
        await pumpWithRouter(
          tester,
          const Scaffold(key: home),
          newScreen: BlocProvider<AddQuoteBloc>.value(
            value: bloc,
            child: AddQuoteView(today: today),
          ),
          initialLocation: '/new',
        );
        await tester.pump();
        switch (text) {
          case final String message:
            expect(find.text(message), findsOneWidget);
          case null:
            expect(find.bySemanticsLabel('Loading'), findsOneWidget);
        }
        await tester.tap(find.byTooltip('Cancel'));
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
        expect(find.byKey(home), findsOneWidget);
      });
    }
  });

  testWidgets('Return adds a reply line, which can be removed', (tester) async {
    await pump(tester);
    await tester.enterTextVisible(words(), 'Hello');
    await tester.testTextInput.receiveAction(TextInputAction.next);
    await tester.pump();
    expect(find.text('Their reply'), findsOneWidget);
    expect(saveButton(tester).onPressed, isNull, reason: 'reply is empty');

    await tester.enterTextVisible(
      find.widgetWithText(TextField, 'Their reply'),
      'Hi',
    );
    await tester.pump();
    await tap(tester, find.text('Save'));
    expect(savedQuote().turns.items, [turnOf('Hello'), turnOf('Hi')]);

    await tester.tap(find.byTooltip('Remove this line').last);
    await tester.pump();
    expect(find.byTooltip('Remove this line'), findsNothing);
  });

  testWidgets('the day can be changed', (tester) async {
    await pump(tester);
    expect(find.text('Today'), findsOneWidget);
    await tap(tester, find.text('Today'));
    await tester.pumpAndSettle();
    await tap(tester, find.text('15'));
    await tap(tester, find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('Dec 15, 2026'), findsOneWidget);

    await tester.enterTextVisible(words(), 'Hi');
    await tester.pump();
    await tap(tester, find.text('Save'));
    expect(savedQuote().saidOn, dayOf('2026-12-15'));
  });

  testWidgets('swiping up saves', (tester) async {
    await pump(tester);
    await tester.enterTextVisible(words(), 'Hi');
    await tester.pump();
    await tester.fling(
      find.text('Swipe up to save · Return for a reply'),
      const Offset(0, -300),
      1500,
    );
    await tester.pump();
    expect(savedQuote().turns.items, [turnOf('Hi')]);
  });

  testWidgets('Cancel closes at once when nothing is typed', (tester) async {
    await pump(tester);
    await tester.tap(find.byTooltip('Cancel'));
    await tester.pumpAndSettle();
    expect(find.byKey(home), findsOneWidget);
  });

  testWidgets('Cancel asks before throwing away what was typed', (
    tester,
  ) async {
    await pump(tester);
    await tester.enterTextVisible(words(), 'Hi');
    await tester.tap(find.byTooltip('Cancel'));
    await tester.pumpAndSettle();
    await tap(tester, find.text('Keep editing'));
    await tester.pumpAndSettle();
    expect(find.byKey(home), findsNothing);

    await tester.tap(find.byTooltip('Cancel'));
    await tester.pumpAndSettle();
    await tap(tester, find.text('Discard'));
    await tester.pumpAndSettle();
    expect(find.byKey(home), findsOneWidget);
  });

  testWidgets('closes once saved', (tester) async {
    await pump(
      tester,
      states: Stream.value(
        AddQuoteState(status: AddQuoteStatus.saved(quoteOf(1))),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(home), findsOneWidget);
  });

  testWidgets('reports a failed save and keeps what was typed', (tester) async {
    await pump(
      tester,
      states: Stream.value(
        const AddQuoteState(
          status: AddQuoteStatus.failed(QuotesFailure.storage()),
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(SnackBar), findsOneWidget);
  });

  testWidgets('nothing happens on screen while saving starts', (tester) async {
    await pump(
      tester,
      states: Stream.value(
        const AddQuoteState(status: AddQuoteStatus.saving()),
      ),
    );
    await tester.pump();
    expect(find.byType(SnackBar), findsNothing);
    expect(find.byKey(home), findsNothing);
  });

  testWidgets('cannot save twice while saving', (tester) async {
    await pump(
      tester,
      state: const AddQuoteState(status: AddQuoteStatus.saving()),
    );
    await tester.enterTextVisible(words(), 'Hi');
    await tester.pump();
    expect(saveButton(tester).onPressed, isNull);
  });

  for (final (name, theme) in [
    ('light', AppTheme.light()),
    ('dark', AppTheme.dark()),
  ]) {
    testWidgets('meets accessibility guidelines ($name)', (tester) async {
      final semantics = tester.ensureSemantics();
      await pump(
        tester,
        state: AddQuoteState(recentSpeakers: [nameOf('Sam')].lock),
        theme: theme,
      );
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
    });
  }
}

extension on WidgetTester {
  /// Scrolls [finder] into view, then types [text] into it.
  Future<void> enterTextVisible(Finder finder, String text) async {
    await pumpAndSettle();
    await ensureVisible(finder);
    await pumpAndSettle();
    await enterText(finder, text);
  }
}
