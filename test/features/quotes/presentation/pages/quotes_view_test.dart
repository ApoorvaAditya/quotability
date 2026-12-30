import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';
import 'package:quotability/features/quotes/presentation/bloc/quotes_bloc.dart';
import 'package:quotability/features/quotes/presentation/pages/quotes_view.dart';
import 'package:quotability/features/quotes/presentation/widgets/quote_row.dart';
import 'package:quotability/theme/app_theme.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/pump_router.dart';

class _MockBloc extends MockBloc<QuotesEvent, QuotesState>
    implements QuotesBloc;

void main() {
  late _MockBloc bloc;
  late GoRouter router;
  final one = quoteOf(1, turns: [turnOf('Hello there', speaker: 'Ben')]);
  final two = quoteOf(2, turns: [turnOf('Something else')]);
  QuotesState loaded({String query = '', Option<QuotesFailure>? problem}) =>
      QuotesState.loaded(
        quotes: NonEmptyList.of(one, [two]),
        query: SearchText.of(query),
        problem: problem ?? const None(),
      );

  setUp(() => bloc = _MockBloc());

  Future<void> pump(
    WidgetTester tester,
    QuotesState state, {
    Stream<QuotesState>? states,
    ThemeData? theme,
  }) async {
    whenListen(
      bloc,
      states ?? const Stream<QuotesState>.empty(),
      initialState: state,
    );
    router = await pumpWithRouter(
      tester,
      BlocProvider<QuotesBloc>.value(value: bloc, child: const QuotesView()),
      theme: theme,
    );
  }

  testWidgets('shows a spinner while loading', (tester) async {
    await pump(tester, const QuotesState.loading());
    expect(find.bySemanticsLabel('Loading'), findsOneWidget);
  });

  testWidgets('invites a first quote when nothing is saved', (tester) async {
    await pump(tester, const QuotesState.empty());
    expect(find.textContaining('Nothing saved yet'), findsOneWidget);
  });

  testWidgets('lists the quotes that match the search', (tester) async {
    await pump(tester, loaded(query: 'hello'));
    expect(find.byType(QuoteRow), findsOneWidget);
    expect(find.text('“Hello there”'), findsOneWidget);
  });

  testWidgets('says when nothing matches', (tester) async {
    await pump(tester, loaded(query: 'zzz'));
    expect(find.text('No quotes match your search.'), findsOneWidget);
  });

  testWidgets('typing searches', (tester) async {
    await pump(tester, loaded());
    await tester.enterText(find.byType(TextField), 'ben');
    verify(() => bloc.add(const QuotesEvent.searchChanged('ben'))).called(1);
  });

  testWidgets('the star toggles a favourite', (tester) async {
    await pump(tester, loaded());
    await tester.tap(find.byTooltip('Add to favorites').first);
    verify(() => bloc.add(QuotesEvent.favoriteToggled(one))).called(1);
  });

  testWidgets('deleting asks first, and keeps the quote on Keep it', (
    tester,
  ) async {
    await pump(tester, loaded());
    await tester.tap(find.byTooltip('Delete quote').first);
    await tester.pumpAndSettle();
    expect(find.text('Delete this quote?'), findsOneWidget);
    await tester.tap(find.text('Keep it'));
    await tester.pumpAndSettle();
    verifyNever(() => bloc.add(QuotesEvent.deleted(one)));

    await tester.tap(find.byTooltip('Delete quote').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    verify(() => bloc.add(QuotesEvent.deleted(one))).called(1);
  });

  testWidgets('a failed change is reported once', (tester) async {
    await pump(
      tester,
      loaded(),
      states: Stream.value(
        loaded(problem: const Some(QuotesFailure.storage())),
      ),
    );
    await tester.pump();
    expect(find.byType(SnackBar), findsOneWidget);
  });

  testWidgets('an error offers to try again', (tester) async {
    await pump(tester, const QuotesState.error(QuotesFailure.storage()));
    await tester.tap(find.text('Try again'));
    verify(() => bloc.add(const QuotesEvent.started())).called(1);
  });

  testWidgets('the add button opens capture, and reloads after it', (
    tester,
  ) async {
    await pump(tester, const QuotesState.empty());
    await tester.tap(find.text('Add quote'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('new')), findsOneWidget);
    verifyNever(() => bloc.add(const QuotesEvent.started()));

    router.pop();
    await tester.pumpAndSettle();
    verify(() => bloc.add(const QuotesEvent.started())).called(1);
  });

  testWidgets('the people button opens people, then reloads', (tester) async {
    await pump(tester, const QuotesState.empty());
    await tester.tap(find.byTooltip('People'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('people')), findsOneWidget);
    router.pop();
    await tester.pumpAndSettle();
    verify(() => bloc.add(const QuotesEvent.started())).called(1);
  });

  testWidgets("a saved person's name opens their page", (tester) async {
    final ben = personOf(1, 'Ben');
    await pump(
      tester,
      QuotesState.loaded(
        quotes: NonEmptyList.of(one),
        query: SearchText.of(''),
        people: PeopleDirectory.of([ben]),
      ),
    );
    await tester.tap(find.text('Ben said'));
    await tester.pumpAndSettle();
    expect(find.byKey(Key('person ${ben.id.value}')), findsOneWidget);
  });

  testWidgets('a quote opens on its own page, then the list reloads', (
    tester,
  ) async {
    await pump(tester, loaded());
    await tester.tap(find.text('“Hello there”'));
    await tester.pumpAndSettle();
    expect(find.byKey(Key('quote ${one.id.value}')), findsOneWidget);
    router.pop();
    await tester.pumpAndSettle();
    verify(() => bloc.add(const QuotesEvent.started())).called(1);
  });

  testWidgets('the settings button opens settings', (tester) async {
    await pump(tester, const QuotesState.empty());
    await tester.tap(find.byTooltip('Open settings'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('settings')), findsOneWidget);
  });

  for (final (name, theme) in [
    ('light', AppTheme.light()),
    ('dark', AppTheme.dark()),
  ]) {
    testWidgets('meets accessibility guidelines ($name)', (tester) async {
      final semantics = tester.ensureSemantics();
      await pump(tester, loaded(), theme: theme);
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
    });
  }
}
