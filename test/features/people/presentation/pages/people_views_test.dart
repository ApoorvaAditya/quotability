import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quotability/features/people/domain/failures/people_failure.dart';
import 'package:quotability/features/people/domain/value_objects/person_color.dart';
import 'package:quotability/features/people/presentation/bloc/people_bloc.dart';
import 'package:quotability/features/people/presentation/pages/people_view.dart';
import 'package:quotability/features/people/presentation/pages/person_view.dart';
import 'package:quotability/features/quotes/presentation/widgets/quote_row.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/pump_router.dart';

class _MockBloc extends MockBloc<PeopleEvent, PeopleState>
    implements PeopleBloc;

void main() {
  late _MockBloc bloc;
  const failure = PeopleFailure.storage();
  final priya = personOf(1, 'Priya', aliases: ['Pri']);
  final pirya = personOf(2, 'Pirya', color: PersonColor.lime);
  final mom = personOf(3, 'Mom', color: PersonColor.pink);
  final quotes = [
    quoteOf(1, turns: [turnOf('The dog is the reason', speaker: 'Priya')]),
    quoteOf(2, turns: [turnOf('Who did this?', speaker: 'Dad')]),
  ];
  PeopleState ready({Option<PeopleFailure> problem = const None()}) =>
      PeopleState.ready(
        people: [mom, pirya, priya].lock,
        quotes: quotes.lock,
        problem: problem,
      );

  setUpAll(() => registerFallbackValue(const PeopleEvent.started()));

  setUp(() => bloc = _MockBloc());

  void stateIs(PeopleState state, {Stream<PeopleState>? states}) => whenListen(
    bloc,
    states ?? const Stream<PeopleState>.empty(),
    initialState: state,
  );

  Widget provided(Widget child) =>
      BlocProvider<PeopleBloc>.value(value: bloc, child: child);

  group('PeopleView', () {
    Future<void> pump(
      WidgetTester tester,
      PeopleState state, {
      Stream<PeopleState>? states,
    }) async {
      stateIs(state, states: states);
      await pumpPeopleRouter(tester, people: provided(const PeopleView()));
    }

    testWidgets('shows a spinner while loading', (tester) async {
      await pump(tester, const PeopleState.loading());
      expect(find.bySemanticsLabel('Loading'), findsOneWidget);
    });

    testWidgets('an error offers to try again', (tester) async {
      await pump(tester, const PeopleState.error(failure));
      expect(
        find.text("Couldn't reach your saved people. Please try again."),
        findsOneWidget,
      );
      await tester.tap(find.text('Try again'));
      verify(() => bloc.add(const PeopleEvent.started())).called(1);
    });

    testWidgets('says who shows up here when there is nobody', (tester) async {
      await pump(
        tester,
        const PeopleState.ready(people: IListConst([]), quotes: IListConst([])),
      );
      expect(find.textContaining('Nobody yet'), findsOneWidget);
    });

    testWidgets('lists the saved people with their lines, and the names not '
        'saved yet', (tester) async {
      await pump(tester, ready());
      expect(find.text('Saved'), findsOneWidget);
      expect(find.text('Priya'), findsOneWidget);
      expect(find.text('1 line'), findsNWidgets(2));
      expect(find.text('No lines yet'), findsNWidgets(2));
      expect(find.text('Not saved yet'), findsOneWidget);
      expect(find.text('Dad'), findsOneWidget);
    });

    testWidgets('only the unsaved names when nobody is saved', (tester) async {
      await pump(
        tester,
        PeopleState.ready(people: const IListConst([]), quotes: quotes.lock),
      );
      expect(find.text('Saved'), findsNothing);
      expect(find.text('Dad'), findsOneWidget);
    });

    testWidgets('only the saved people when every name is saved', (
      tester,
    ) async {
      await pump(
        tester,
        PeopleState.ready(people: [priya].lock, quotes: const IListConst([])),
      );
      expect(find.text('Not saved yet'), findsNothing);
      expect(find.text('Priya'), findsOneWidget);
    });

    testWidgets('Save turns a name into a person', (tester) async {
      await pump(tester, ready());
      await tester.tap(find.text('Save'));
      verify(() => bloc.add(PeopleEvent.nameSaved(nameOf('Dad')))).called(1);
    });

    testWidgets('a person opens their page, and the list reloads after', (
      tester,
    ) async {
      await pump(tester, ready());
      await tester.tap(find.text('Priya'));
      await tester.pumpAndSettle();
      expect(find.byKey(Key('person ${priya.id.value}')), findsOneWidget);
      tester.state<NavigatorState>(find.byType(Navigator).last).pop();
      await tester.pumpAndSettle();
      verify(() => bloc.add(const PeopleEvent.started())).called(1);
    });

    testWidgets('reloading shows the spinner, with nothing reported', (
      tester,
    ) async {
      await pump(
        tester,
        ready(),
        states: Stream.value(const PeopleState.loading()),
      );
      await tester.pump();
      expect(find.byType(SnackBar), findsNothing);
      expect(find.bySemanticsLabel('Loading'), findsOneWidget);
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
  });

  group('PersonView', () {
    Future<void> pump(
      WidgetTester tester,
      PeopleState state, {
      Option<UniqueId>? id,
    }) async {
      stateIs(state);
      await pumpPeopleRouter(
        tester,
        people: const Scaffold(key: Key('people')),
        person: provided(PersonView(id: id ?? Some(priya.id))),
        initialLocation: '/people/${priya.id.value}',
      );
    }

    testWidgets('shows their name, other names, and what they said', (
      tester,
    ) async {
      await pump(tester, ready());
      expect(find.text('Priya'), findsWidgets);
      expect(find.text('Also called Pri'), findsOneWidget);
      expect(find.text('1 line'), findsOneWidget);
      expect(find.byType(QuoteRow), findsOneWidget);
    });

    testWidgets('a quote opens on its own page, then the page reloads', (
      tester,
    ) async {
      await pump(tester, ready());
      await tester.tap(find.text('“The dog is the reason”'));
      await tester.pumpAndSettle();
      expect(find.byKey(Key('quote ${quotes.first.id.value}')), findsOneWidget);
      tester.state<NavigatorState>(find.byType(Navigator).last).pop();
      await tester.pumpAndSettle();
      verify(() => bloc.add(const PeopleEvent.started())).called(1);
    });

    testWidgets('someone who said nothing yet has no list', (tester) async {
      await pump(tester, ready(), id: Some(pirya.id));
      expect(find.text('No lines yet'), findsOneWidget);
      expect(find.text('Also called Pri'), findsNothing);
      expect(find.byType(QuoteRow), findsNothing);
    });

    testWidgets('says when nobody has that id', (tester) async {
      await pump(tester, ready(), id: Some(idOf(9)));
      expect(find.text("This person isn't saved any more."), findsOneWidget);
      await pump(tester, ready(), id: const None());
      expect(find.text("This person isn't saved any more."), findsOneWidget);
    });

    testWidgets('loading and errors look like the list', (tester) async {
      await pump(tester, const PeopleState.loading());
      expect(find.bySemanticsLabel('Loading'), findsOneWidget);
      await pump(tester, const PeopleState.error(failure));
      expect(find.text('Try again'), findsOneWidget);
    });

    testWidgets('renames, only to a valid name', (tester) async {
      await pump(tester, ready());
      await tester.tap(find.byTooltip('Rename'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      verifyNever(() => bloc.add(any(that: isA<PeopleRenamed>())));

      await tester.tap(find.byTooltip('Rename'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), '   ');
      await tester.pump();
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();
      verifyNever(() => bloc.add(any(that: isA<PeopleRenamed>())));

      await tester.enterText(find.byType(TextField), 'Priya Shah');
      await tester.pump();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      verify(() => bloc.add(PeopleEvent.renamed(priya, nameOf('Priya Shah'))))
          .called(1);
    });

    testWidgets('renames on the keyboard too', (tester) async {
      await pump(tester, ready());
      await tester.tap(find.byTooltip('Rename'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'P');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      verify(() => bloc.add(PeopleEvent.renamed(priya, nameOf('P')))).called(1);
    });

    testWidgets('picks a new colour, or keeps it', (tester) async {
      await pump(tester, ready());
      await tester.tap(find.byTooltip('Change colour'));
      await tester.pumpAndSettle();
      expect(find.text('Colour'), findsOneWidget);
      await tester.tapAt(const Offset(4, 4));
      await tester.pumpAndSettle();
      verifyNever(() => bloc.add(any(that: isA<PeopleRecoloured>())));

      await tester.tap(find.byTooltip('Change colour'));
      await tester.pumpAndSettle();
      await tester.tap(find.bySemanticsLabel('Sun'));
      await tester.pumpAndSettle();
      verify(() => bloc.add(PeopleEvent.recoloured(priya, PersonColor.sun)))
          .called(1);
    });

    testWidgets('merges a likely duplicate, after asking', (tester) async {
      await pump(tester, ready());
      await tester.tap(find.byTooltip('Merge with someone'));
      await tester.pumpAndSettle();
      expect(find.text('Who is the same person?'), findsOneWidget);
      expect(find.text('Might be the same'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Merge with someone'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Pirya'));
      await tester.pumpAndSettle();
      expect(find.text('Merge Pirya into Priya?'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      verifyNever(() => bloc.add(any(that: isA<PeopleMerged>())));

      await tester.tap(find.byTooltip('Merge with someone'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Mom'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Merge'));
      await tester.pumpAndSettle();
      verify(() => bloc.add(PeopleEvent.merged(keep: priya, remove: mom)))
          .called(1);
    });

    testWidgets('cannot merge when nobody else is saved', (tester) async {
      await pump(
        tester,
        PeopleState.ready(people: [priya].lock, quotes: quotes.lock),
      );
      await tester.tap(find.byTooltip('Merge with someone'));
      await tester.pumpAndSettle();
      expect(find.text('Who is the same person?'), findsNothing);
    });

    testWidgets('deletes after asking, and goes back', (tester) async {
      await pump(tester, ready());
      await tester.tap(find.byTooltip('Delete person'));
      await tester.pumpAndSettle();
      expect(find.text('Delete Priya?'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      verifyNever(() => bloc.add(any(that: isA<PeopleDeleted>())));

      await tester.tap(find.byTooltip('Delete person'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();
      verify(() => bloc.add(PeopleEvent.deleted(priya))).called(1);
      expect(find.byKey(const Key('people')), findsOneWidget);
    });
  });
}
