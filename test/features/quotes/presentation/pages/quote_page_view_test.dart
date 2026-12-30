import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';
import 'package:quotability/features/quotes/presentation/bloc/quote_page_bloc.dart';
import 'package:quotability/features/quotes/presentation/pages/quote_page_view.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/theme/app_theme.dart';

import '../../../../helpers/fixtures.dart';

class _MockBloc extends MockBloc<QuotePageEvent, QuotePageState>
    implements QuotePageBloc;

void main() {
  late _MockBloc bloc;
  const failure = QuotesFailure.storage();
  final sam = personOf(1, 'Sam');
  final one = quoteOf(1, turns: [turnOf('First words', speaker: 'Sam')]);
  final two = quoteOf(2, turns: [turnOf('Second words')], isFavorite: true);

  QuotePageState ready({Option<QuotesFailure> problem = const None()}) =>
      QuotePageState.ready(
        quotes: [one, two].lock,
        people: PeopleDirectory.of([sam]),
        problem: problem,
      );

  setUpAll(() => registerFallbackValue(const QuotePageEvent.started()));

  setUp(() => bloc = _MockBloc());

  Future<void> pump(
    WidgetTester tester,
    QuotePageState state, {
    Option<UniqueId>? id,
    Stream<QuotePageState>? states,
    bool alone = false,
    ThemeData? theme,
  }) async {
    whenListen(
      bloc,
      states ?? const Stream<QuotePageState>.empty(),
      initialState: state,
    );
    Widget view(BuildContext _, GoRouterState _) =>
        BlocProvider<QuotePageBloc>.value(
          value: bloc,
          child: QuotePageView(id: id ?? Some(one.id)),
        );
    final router = GoRouter(
      initialLocation: alone ? '/alone' : '/quote',
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => const Scaffold(key: Key('home')),
          routes: [GoRoute(path: 'quote', builder: view)],
        ),
        GoRoute(path: '/alone', builder: view),
        GoRoute(
          path: '/edit/:id',
          builder: (_, state) =>
              Scaffold(key: Key('edit ${state.pathParameters['id']}')),
        ),
        GoRoute(
          path: '/people/:id',
          builder: (_, state) =>
              Scaffold(key: Key('person ${state.pathParameters['id']}')),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        theme: theme ?? AppTheme.light(),
        locale: const Locale('en'),
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    );
    await tester.pump();
  }

  testWidgets('shows a spinner while loading', (tester) async {
    await pump(tester, const QuotePageState.loading());
    expect(find.bySemanticsLabel('Loading'), findsOneWidget);
  });

  testWidgets('shows the quote once loaded, with nothing reported', (
    tester,
  ) async {
    await pump(
      tester,
      const QuotePageState.loading(),
      states: Stream.value(ready()),
    );
    await tester.pump();
    expect(find.text('“First words”'), findsOneWidget);
    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('an error offers to try again', (tester) async {
    await pump(tester, const QuotePageState.error(failure));
    await tester.tap(find.text('Try again'));
    verify(() => bloc.add(const QuotePageEvent.started())).called(1);
  });

  testWidgets('says when the quote is not there', (tester) async {
    await pump(tester, ready(), id: Some(idOf(9)));
    expect(find.text("This quote isn't saved any more."), findsOneWidget);
  });

  testWidgets('an address that is no quote is not there either', (
    tester,
  ) async {
    await pump(tester, ready(), id: const None());
    expect(find.text("This quote isn't saved any more."), findsOneWidget);
  });

  testWidgets('opens on the quote, and swipes to the next one', (tester) async {
    await pump(tester, ready());
    expect(find.text('“First words”'), findsOneWidget);
    expect(find.byTooltip('Add to favorites'), findsOneWidget);
    await tester.fling(find.byType(PageView), const Offset(-300, 0), 1000);
    await tester.pumpAndSettle();
    expect(find.text('“Second words”'), findsOneWidget);
    // The buttons now act on the quote shown.
    await tester.tap(find.byTooltip('Remove from favorites'));
    verify(() => bloc.add(QuotePageEvent.favoriteToggled(two))).called(1);
  });

  testWidgets('deleting asks first, and keeps it on Keep it', (tester) async {
    await pump(tester, ready());
    await tester.tap(find.byTooltip('Delete quote'));
    await tester.pumpAndSettle();
    expect(find.text('Delete this quote?'), findsOneWidget);
    await tester.tap(find.text('Keep it'));
    await tester.pumpAndSettle();
    verifyNever(() => bloc.add(any(that: isA<QuotePageDeleted>())));

    await tester.tap(find.byTooltip('Delete quote'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    verify(() => bloc.add(QuotePageEvent.deleted(one))).called(1);
  });

  testWidgets('once deleted, the page closes', (tester) async {
    await pump(
      tester,
      ready(),
      states: Stream.value(const QuotePageState.deleted()),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('home')), findsOneWidget);
  });

  testWidgets('once deleted with nothing under it, it goes home', (
    tester,
  ) async {
    await pump(
      tester,
      ready(),
      alone: true,
      states: Stream.value(const QuotePageState.deleted()),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('home')), findsOneWidget);
  });

  testWidgets("a saved speaker's name opens their page, then reloads", (
    tester,
  ) async {
    await pump(tester, ready());
    await tester.tap(find.text('Sam said'));
    await tester.pumpAndSettle();
    expect(find.byKey(Key('person ${sam.id.value}')), findsOneWidget);
    tester.state<NavigatorState>(find.byType(Navigator).last).pop();
    await tester.pumpAndSettle();
    verify(() => bloc.add(const QuotePageEvent.started())).called(1);
  });

  testWidgets('edit opens the quote in the form, then the page reloads', (
    tester,
  ) async {
    await pump(tester, ready());
    await tester.tap(find.byTooltip('Edit quote'));
    await tester.pumpAndSettle();
    expect(find.byKey(Key('edit ${one.id.value}')), findsOneWidget);
    tester.state<NavigatorState>(find.byType(Navigator).last).pop();
    await tester.pumpAndSettle();
    verify(() => bloc.add(const QuotePageEvent.started())).called(1);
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
