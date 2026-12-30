import 'dart:io';

import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' show Some;
import 'package:material_ui/material_ui.dart';
import 'package:quotability/app/not_found_page.dart';
import 'package:quotability/features/deck/domain/failures/deck_failure.dart';
import 'package:quotability/features/deck/presentation/bloc/deck_bloc.dart';
import 'package:quotability/features/deck/presentation/pages/deck_view.dart';
import 'package:quotability/features/offline_data/presentation/bloc/offline_data_bloc.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/people/presentation/bloc/people_bloc.dart';
import 'package:quotability/features/people/presentation/pages/people_view.dart';
import 'package:quotability/features/people/presentation/pages/person_view.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';
import 'package:quotability/features/quotes/presentation/bloc/add_quote_bloc.dart';
import 'package:quotability/features/quotes/presentation/bloc/quote_page_bloc.dart';
import 'package:quotability/features/quotes/presentation/bloc/quotes_bloc.dart';
import 'package:quotability/features/quotes/presentation/pages/add_quote_view.dart';
import 'package:quotability/features/quotes/presentation/pages/quote_page_view.dart';
import 'package:quotability/features/quotes/presentation/pages/quotes_view.dart';
import 'package:quotability/features/settings/domain/entities/app_settings.dart';
import 'package:quotability/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:quotability/features/settings/presentation/pages/settings_page.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/theme/app_theme.dart';

// The generator lives in tool/, outside this package's lib.
import '../../tool/pseudo_localizations.dart';
import '../helpers/fixtures.dart';
import '../helpers/pseudo.dart';

class _MockDeckBloc extends MockBloc<DeckEvent, DeckState> implements DeckBloc;

class _MockQuotePageBloc extends MockBloc<QuotePageEvent, QuotePageState>
    implements QuotePageBloc;

class _MockPeopleBloc extends MockBloc<PeopleEvent, PeopleState>
    implements PeopleBloc;

class _MockQuotesBloc extends MockBloc<QuotesEvent, QuotesState>
    implements QuotesBloc;

class _MockAddQuoteBloc extends MockBloc<AddQuoteEvent, AddQuoteState>
    implements AddQuoteBloc;

class _MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc;

class _MockOfflineBloc extends MockBloc<OfflineDataEvent, OfflineDataState>
    implements OfflineDataBloc;

String _squash(String source) => source.replaceAll(RegExp(r'\s+'), '');

/// Pumps [screen] at phone size, with pseudo-localized strings, [scale] times
/// the text size and the given [direction].
Future<void> _pump(
  WidgetTester tester,
  Widget screen, {
  double scale = 1,
  TextDirection direction = TextDirection.ltr,
}) async {
  tester.view
    ..devicePixelRatio = 3
    ..physicalSize = const Size(390 * 3, 720 * 3);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light(),
      locale: const Locale('en'),
      localizationsDelegates: pseudoLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(scale)),
        child: Directionality(textDirection: direction, child: child!),
      ),
      home: screen,
    ),
  );
  await tester.pump();
}

/// Every text on screen that is not pseudo-localized, except texts written in
/// their own language on purpose (language names carry a `locale`).
List<String> _unlocalized(WidgetTester tester) => [
  for (final text in tester.widgetList<Text>(find.byType(Text)))
    if (text.locale == null && !isPseudoLocalized(text.data ?? ''))
      text.data ?? '',
];

void main() {
  group('pseudoLocalize', () {
    test('accents, lengthens and brackets', () {
      expect(pseudoLocalize('Retry'), '[Ŕéţŕý ƒîļļ]');
      expect(pseudoLocalize('A b, 1!').startsWith('[À ƀ, 1!'), isTrue);
      expect(
        pseudoLocalize('Hello world').length,
        greaterThanOrEqualTo('Hello world'.length * 1.4),
      );
    });

    test('keeps the empty string empty, and knows what is localized', () {
      expect(pseudoLocalize(''), '');
      expect(isPseudoLocalized(pseudoLocalize('Hi')), isTrue);
      expect(isPseudoLocalized('42'), isTrue);
      expect(isPseudoLocalized('Hi'), isFalse);
    });
  });

  test('the committed pseudo localizations are up to date', () {
    final source = File('lib/l10n/gen/app_localizations.dart')
        .readAsStringSync();
    final committed = File('test/helpers/pseudo_localizations.dart')
        .readAsStringSync();
    expect(
      _squash(committed),
      _squash(generatePseudoLocalizations(source)),
      reason: 'Run: fvm dart run tool/pseudo_localizations.dart',
    );
  });

  group('screens at twice the text size, with longer strings', () {
    for (final direction in TextDirection.values) {
      group(direction.name, () {
        testWidgets('NotFoundPage', (tester) async {
          await _pump(
            tester,
            const NotFoundPage(),
            scale: 2,
            direction: direction,
          );
          expect(tester.takeException(), isNull, reason: 'no overflow');
          expect(_unlocalized(tester), isEmpty);
        });

        for (final entry in {
          'loaded': QuotesState.loaded(
            quotes: NonEmptyList.of(
              quoteOf(
                1,
                turns: [
                  turnOf(
                    'Words',
                    speaker: 'Sam',
                    verb: 'shouted',
                    saidTo: 'Kim',
                  ),
                  turnOf('Reply', speaker: 'Kim'),
                ],
                place: 'Kitchen',
                situation: 'At dinner',
                isFavorite: true,
                isPrivate: true,
              ),
            ),
            query: SearchText.of(''),
          ),
          'no matches': QuotesState.loaded(
            quotes: NonEmptyList.of(quoteOf(1)),
            query: SearchText.of('zzz'),
          ),
          'empty': const QuotesState.empty(),
          'error': const QuotesState.error(QuotesFailure.storage()),
        }.entries) {
          testWidgets('QuotesView (${entry.key})', (tester) async {
            final bloc = _MockQuotesBloc();
            whenListen(
              bloc,
              const Stream<QuotesState>.empty(),
              initialState: entry.value,
            );
            await _pump(
              tester,
              BlocProvider<QuotesBloc>.value(
                value: bloc,
                child: const QuotesView(),
              ),
              scale: 2,
              direction: direction,
            );
            expect(tester.takeException(), isNull, reason: 'no overflow');
            expect(_unlocalized(tester), isEmpty);
          });
        }

        for (final (name, state) in [
          ('new', const AddQuoteState()),
          (
            'editing',
            AddQuoteState(
              target: AddQuoteTarget.editing(
                quoteOf(
                  1,
                  place: 'Kitchen',
                  situation: 'At dinner',
                  tags: ['family', 'trips'],
                  turns: [turnOf('Words', speaker: 'Priya', saidTo: 'Kim')],
                ),
              ),
              knownTags: [tagOf('family'), tagOf('work')].lock,
            ),
          ),
        ]) {
          testWidgets('AddQuoteView ($name)', (tester) async {
            final bloc = _MockAddQuoteBloc();
            whenListen(
              bloc,
              const Stream<AddQuoteState>.empty(),
              initialState: state,
            );
            await _pump(
              tester,
              BlocProvider<AddQuoteBloc>.value(
                value: bloc,
                child: AddQuoteView(today: dayOf('2026-12-29')),
              ),
              scale: 2,
              direction: direction,
            );
            expect(tester.takeException(), isNull, reason: 'no overflow');
            expect(_unlocalized(tester), isEmpty);
          });
        }

        final priya = personOf(1, 'Priya', aliases: ['Pri']);
        final peopleState = PeopleState.ready(
          people: [priya, personOf(2, 'Pirya')].lock,
          quotes: [
            quoteOf(1, turns: [turnOf('Words', speaker: 'Priya')]),
            quoteOf(2, turns: [turnOf('More', speaker: 'Dad')]),
          ].lock,
        );

        for (final (name, view) in [
          ('PeopleView', const PeopleView()),
          ('PersonView', PersonView(id: Some(priya.id))),
        ]) {
          testWidgets(name, (tester) async {
            final bloc = _MockPeopleBloc();
            whenListen(
              bloc,
              const Stream<PeopleState>.empty(),
              initialState: peopleState,
            );
            await _pump(
              tester,
              BlocProvider<PeopleBloc>.value(value: bloc, child: view),
              scale: 2,
              direction: direction,
            );
            expect(tester.takeException(), isNull, reason: 'no overflow');
            expect(_unlocalized(tester), isEmpty);
          });
        }

        for (final (name, state) in [
          (
            'ready',
            DeckState.ready(
              cards: NonEmptyList.of(
                quoteOf(
                  1,
                  saidOn: '2025-12-29',
                  place: 'Kitchen',
                  situation: 'At dinner',
                  isFavorite: true,
                  turns: [
                    turnOf('Words', speaker: 'Priya', verb: 'yelled'),
                    turnOf('Reply', speaker: 'Kim', saidTo: 'Priya'),
                  ],
                ),
                [quoteOf(2), quoteOf(3)],
              ),
              position: 0,
              saved: 3,
              today: dayOf('2026-12-29'),
              people: PeopleDirectory.of([priya]),
            ),
          ),
          ('empty', const DeckState.empty(saved: 0)),
          ('error', const DeckState.error(DeckFailure.storage())),
        ]) {
          testWidgets('DeckView ($name)', (tester) async {
            final bloc = _MockDeckBloc();
            whenListen(
              bloc,
              const Stream<DeckState>.empty(),
              initialState: state,
            );
            await _pump(
              tester,
              BlocProvider<DeckBloc>.value(
                value: bloc,
                child: const DeckView(),
              ),
              scale: 2,
              direction: direction,
            );
            expect(tester.takeException(), isNull, reason: 'no overflow');
            expect(_unlocalized(tester), isEmpty);
          });
        }

        testWidgets('QuotePageView', (tester) async {
          final bloc = _MockQuotePageBloc();
          final quote = quoteOf(
            1,
            place: 'Kitchen',
            situation: 'At dinner',
            tags: ['family'],
            turns: [
              turnOf('Words', speaker: 'Priya', verb: 'yelled'),
              turnOf('Reply', speaker: 'Kim', saidTo: 'Priya'),
            ],
          );
          whenListen(
            bloc,
            const Stream<QuotePageState>.empty(),
            initialState: QuotePageState.ready(
              quotes: [quote].lock,
              people: PeopleDirectory.of([priya]),
            ),
          );
          await _pump(
            tester,
            BlocProvider<QuotePageBloc>.value(
              value: bloc,
              child: QuotePageView(id: Some(quote.id)),
            ),
            scale: 2,
            direction: direction,
          );
          expect(tester.takeException(), isNull, reason: 'no overflow');
          expect(_unlocalized(tester), isEmpty);
        });

        testWidgets('SettingsPage', (tester) async {
          final settings = _MockSettingsBloc();
          whenListen(
            settings,
            const Stream<SettingsState>.empty(),
            initialState: const SettingsState.ready(AppSettings.defaults),
          );
          final offline = _MockOfflineBloc();
          whenListen(
            offline,
            const Stream<OfflineDataState>.empty(),
            initialState: const OfflineDataState.idle(),
          );
          await _pump(
            tester,
            MultiBlocProvider(
              providers: [
                BlocProvider<SettingsBloc>.value(value: settings),
                BlocProvider<OfflineDataBloc>.value(value: offline),
              ],
              child: const SettingsPage(),
            ),
            scale: 2,
            direction: direction,
          );
          expect(tester.takeException(), isNull, reason: 'no overflow');
          expect(_unlocalized(tester), isEmpty);
        });
      });
    }
  });
}
