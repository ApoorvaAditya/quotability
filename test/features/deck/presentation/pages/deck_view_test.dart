import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/gestures.dart' show kDoubleTapTimeout;
import 'package:flutter/semantics.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quotability/features/deck/domain/failures/deck_failure.dart';
import 'package:quotability/features/deck/presentation/bloc/deck_bloc.dart';
import 'package:quotability/features/deck/presentation/pages/deck_view.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/theme/app_theme.dart';

import '../../../../helpers/fixtures.dart';
import '../../../quotes/presentation/pages/router_harness.dart';

class _MockBloc extends MockBloc<DeckEvent, DeckState> implements DeckBloc;

void main() {
  late _MockBloc bloc;
  late GoRouter router;
  const failure = DeckFailure.storage();
  final sam = personOf(1, 'Sam');
  final one = quoteOf(1, turns: [turnOf('First words', speaker: 'Sam')]);
  final two = quoteOf(2, turns: [turnOf('Second words', speaker: 'Sam')]);
  final three = quoteOf(3, turns: [turnOf('Third words')]);

  DeckState ready({Option<DeckFailure> problem = const None()}) =>
      DeckState.ready(
        cards: NonEmptyList.of(one, [two, three]),
        position: 0,
        saved: 5,
        today: dayOf('2026-12-30'),
        people: PeopleDirectory([sam]),
        problem: problem,
      );

  setUpAll(() => registerFallbackValue(const DeckEvent.started()));

  setUp(() => bloc = _MockBloc());

  Future<void> pump(
    WidgetTester tester,
    DeckState state, {
    Stream<DeckState>? states,
    ThemeData? theme,
    bool lessMotion = false,
  }) async {
    whenListen(
      bloc,
      states ?? const Stream<DeckState>.empty(),
      initialState: state,
    );
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(400, 800);
    addTearDown(tester.view.reset);
    router = await pumpWithRouter(
      tester,
      MediaQuery(
        data: MediaQueryData(
          size: const Size(400, 800),
          disableAnimations: lessMotion,
        ),
        child: BlocProvider<DeckBloc>.value(
          value: bloc,
          child: const DeckView(),
        ),
      ),
      theme: theme,
    );
    await tester.pump();
  }

  final card = find.byKey(const Key('deck-top-card'));

  testWidgets('shows a spinner while dealing', (tester) async {
    await pump(tester, const DeckState.loading());
    expect(find.bySemanticsLabel('Loading'), findsOneWidget);
    expect(find.text('Search your quotes'), findsOneWidget);
  });

  testWidgets('an error offers to try again', (tester) async {
    await pump(tester, const DeckState.error(failure));
    expect(
      find.text("Couldn't reach your quotes. Please try again."),
      findsOneWidget,
    );
    await tester.tap(find.text('Try again'));
    verify(() => bloc.add(const DeckEvent.started())).called(1);
  });

  testWidgets('nothing to deal shows the waiting card', (tester) async {
    await pump(tester, const DeckState.empty(saved: 1));
    expect(
      find.text("Somebody's going to say something good today."),
      findsOneWidget,
    );
    expect(find.text('Search 1 quote'), findsOneWidget);
  });

  testWidgets('shows the card in front, and how many quotes there are', (
    tester,
  ) async {
    await pump(tester, ready());
    expect(find.text('“First words”'), findsOneWidget);
    expect(find.text('“Second words”'), findsNothing);
    expect(find.text('Search 5 quotes'), findsOneWidget);
  });

  testWidgets('search opens the list, and the deck deals again after', (
    tester,
  ) async {
    await pump(tester, ready());
    await tester.tap(find.text('Search 5 quotes'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('quotes')), findsOneWidget);
    router.pop();
    await tester.pumpAndSettle();
    verify(() => bloc.add(const DeckEvent.started())).called(1);
  });

  testWidgets('the button opens capture, and the deck deals again after', (
    tester,
  ) async {
    await pump(tester, ready());
    await tester.tap(find.text('Add quote'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('new')), findsOneWidget);
    router.pop();
    await tester.pumpAndSettle();
    verify(() => bloc.add(const DeckEvent.started())).called(1);
  });

  testWidgets('the settings button opens settings', (tester) async {
    await pump(tester, ready());
    await tester.tap(find.byTooltip('Open settings'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('settings')), findsOneWidget);
  });

  testWidgets("a saved speaker's name opens their page", (tester) async {
    await pump(tester, ready());
    await tester.tap(find.text('Sam said'));
    // The card waits to see whether a second tap makes a double tap.
    await tester.pump(kDoubleTapTimeout * 2);
    await tester.pumpAndSettle();
    expect(find.byKey(Key('person ${sam.id.value}')), findsOneWidget);
  });

  testWidgets('the buttons shuffle and go to the next card', (tester) async {
    await pump(tester, ready());
    await tester.tap(find.byTooltip('Shuffle'));
    verify(() => bloc.add(const DeckEvent.shuffled())).called(1);
    await tester.tap(find.byTooltip('Next quote'));
    verify(() => bloc.add(const DeckEvent.next())).called(1);
  });

  testWidgets('a tap opens the quote, and the deck deals again after', (
    tester,
  ) async {
    await pump(tester, ready());
    await tester.tap(find.text('“First words”'));
    await tester.pump(kDoubleTapTimeout * 2);
    await tester.pumpAndSettle();
    expect(find.byKey(Key('quote ${one.id.value}')), findsOneWidget);
    router.pop();
    await tester.pumpAndSettle();
    verify(() => bloc.add(const DeckEvent.started())).called(1);
  });

  testWidgets('a double tap makes it a favourite', (tester) async {
    await pump(tester, ready());
    await tester.tap(card);
    await tester.pump(const Duration(milliseconds: 50));
    await tester.tap(card);
    await tester.pumpAndSettle();
    verify(() => bloc.add(DeckEvent.favoriteToggled(one))).called(1);
  });

  group('swiping', () {
    testWidgets('a long swipe sends the card away', (tester) async {
      await pump(tester, ready());
      await tester.drag(card, const Offset(-250, 0));
      await tester.pumpAndSettle();
      verify(() => bloc.add(const DeckEvent.next())).called(1);
    });

    testWidgets('a quick flick sends it away too', (tester) async {
      await pump(tester, ready());
      await tester.fling(card, const Offset(60, 0), 2000);
      await tester.pumpAndSettle();
      verify(() => bloc.add(const DeckEvent.next())).called(1);
    });

    testWidgets('a short drag springs back', (tester) async {
      await pump(tester, ready());
      await tester.timedDrag(
        card,
        const Offset(40, 0),
        const Duration(seconds: 1),
      );
      await tester.pumpAndSettle();
      verifyNever(() => bloc.add(const DeckEvent.next()));
      final moved = tester.getTopLeft(card);
      expect(moved.dx, closeTo(16, 1));
    });

    testWidgets('with less motion, a long swipe still moves on', (
      tester,
    ) async {
      await pump(tester, ready(), lessMotion: true);
      await tester.drag(card, const Offset(250, 0));
      await tester.pumpAndSettle(kDoubleTapTimeout);
      verify(() => bloc.add(const DeckEvent.next())).called(1);
    });

    testWidgets('with less motion, a short drag snaps back', (tester) async {
      await pump(tester, ready(), lessMotion: true);
      await tester.timedDrag(
        card,
        const Offset(-40, 0),
        const Duration(seconds: 1),
      );
      await tester.pump();
      verifyNever(() => bloc.add(const DeckEvent.next()));
      expect(tester.getTopLeft(card).dx, closeTo(16, 1));
    });
  });

  testWidgets('pulling down far enough shuffles', (tester) async {
    await pump(tester, ready());
    await tester.timedDrag(
      card,
      const Offset(0, 40),
      const Duration(seconds: 1),
    );
    await tester.pump();
    verifyNever(() => bloc.add(const DeckEvent.shuffled()));
    await tester.drag(card, const Offset(0, 200));
    await tester.pumpAndSettle(kDoubleTapTimeout);
    verify(() => bloc.add(const DeckEvent.shuffled())).called(1);
  });

  testWidgets('screen readers can move on, shuffle and favourite', (
    tester,
  ) async {
    await pump(tester, ready());
    final actions =
        tester
            .widget<Semantics>(
              find.ancestor(of: card, matching: find.byType(Semantics)).first,
            )
            .properties
            .customSemanticsActions ??
        const <CustomSemanticsAction, VoidCallback>{};
    expect(actions.keys.map((a) => a.label), [
      'Next quote',
      'Shuffle',
      'Add to favorites',
    ]);
    for (final action in actions.values) {
      action();
    }
    verify(() => bloc.add(const DeckEvent.next())).called(1);
    verify(() => bloc.add(const DeckEvent.shuffled())).called(1);
    verify(() => bloc.add(DeckEvent.favoriteToggled(one))).called(1);
  });

  testWidgets('on a favourite, the action takes it away', (tester) async {
    await pump(
      tester,
      DeckState.ready(
        cards: NonEmptyList.of(one.copyWith(isFavorite: true)),
        position: 0,
        saved: 1,
        today: dayOf('2026-12-30'),
      ),
    );
    final actions = tester
        .widget<Semantics>(
          find.ancestor(of: card, matching: find.byType(Semantics)).first,
        )
        .properties
        .customSemanticsActions;
    expect(
      actions?.keys.map((a) => a.label),
      contains('Remove from favorites'),
    );
  });

  testWidgets('a failed change is reported once', (tester) async {
    await pump(
      tester,
      ready(),
      states: Stream.value(ready(problem: const Some(failure))),
    );
    await tester.pump();
    expect(find.byType(SnackBar), findsOneWidget);
  });

  for (final (name, theme) in [
    ('light', AppTheme.light()),
    ('dark', AppTheme.dark()),
  ]) {
    testWidgets('meets accessibility guidelines ($name)', (tester) async {
      final semantics = tester.ensureSemantics();
      await pump(tester, ready(), theme: theme);
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
    });
  }
}
