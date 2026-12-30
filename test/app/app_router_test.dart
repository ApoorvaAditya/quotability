import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quotability/app/app_router.dart';
import 'package:quotability/app/not_found_page.dart';
import 'package:quotability/di/injection.dart';
import 'package:quotability/features/deck/presentation/bloc/deck_bloc.dart';
import 'package:quotability/features/deck/presentation/pages/deck_view.dart';
import 'package:quotability/features/deck/presentation/routes/deck_route.dart';
import 'package:quotability/features/offline_data/presentation/bloc/offline_data_bloc.dart';
import 'package:quotability/features/quotes/presentation/bloc/add_quote_bloc.dart';
import 'package:quotability/features/quotes/presentation/bloc/quotes_bloc.dart';
import 'package:quotability/features/quotes/presentation/pages/add_quote_view.dart';
import 'package:quotability/features/quotes/presentation/pages/quotes_view.dart';
import 'package:quotability/features/quotes/presentation/routes/quotes_route.dart';
import 'package:quotability/features/settings/domain/entities/app_settings.dart';
import 'package:quotability/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:quotability/features/settings/presentation/pages/settings_page.dart';
import 'package:quotability/infrastructure/session/no_session_status.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/theme/app_theme.dart';

class _MockDeckBloc extends MockBloc<DeckEvent, DeckState> implements DeckBloc;

class _MockQuotesBloc extends MockBloc<QuotesEvent, QuotesState>
    implements QuotesBloc;

class _MockAddQuoteBloc extends MockBloc<AddQuoteEvent, AddQuoteState>
    implements AddQuoteBloc;

class _MockOfflineBloc extends MockBloc<OfflineDataEvent, OfflineDataState>
    implements OfflineDataBloc;

class _MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc;

void main() {
  late _MockSettingsBloc settingsBloc;

  setUp(() {
    settingsBloc = _MockSettingsBloc();
    when(() => settingsBloc.state)
        .thenReturn(const SettingsState.ready(AppSettings.defaults));
    final bloc = _MockQuotesBloc();
    when(() => bloc.state).thenReturn(const QuotesState.loading());
    final deck = _MockDeckBloc();
    when(() => deck.state).thenReturn(const DeckState.loading());
    getIt
      ..registerFactory<DeckBloc>(() => deck)
      ..registerFactory<QuotesBloc>(() => bloc)
      ..registerFactory<OfflineDataBloc>(() {
        final offline = _MockOfflineBloc();
        when(() => offline.state).thenReturn(const OfflineDataState.idle());
        return offline;
      });
  });

  tearDown(getIt.reset);

  Future<void> pumpRouter(WidgetTester tester, {String? initialLocation}) {
    final router = createAppRouter(
      session: const NoSessionStatus(),
      policy: AuthRoutePolicy.open,
      initialLocation: initialLocation,
    );
    addTearDown(router.dispose);
    return tester.pumpWidget(
      // The real app provides SettingsBloc above MaterialApp.
      BlocProvider<SettingsBloc>.value(
        value: settingsBloc,
        child: MaterialApp.router(
          theme: AppTheme.light(),
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      ),
    );
  }

  test('the deck is the root, with the list and capture beside it', () {
    expect(const DeckRoute().location, '/');
    expect(const QuotesRoute().location, '/quotes');
    expect(const AddQuoteRoute().location, '/new');
    expect(const QuoteRoute(id: 'abc').location, '/quote/abc');
    expect(const EditQuoteRoute(id: 'abc').location, '/edit/abc');
  });

  testWidgets('starts on the deck', (tester) async {
    await pumpRouter(tester);
    expect(find.byType(DeckView), findsOneWidget);
  });

  testWidgets('/quotes opens the list', (tester) async {
    await pumpRouter(tester, initialLocation: '/quotes');
    expect(find.byType(QuotesView), findsOneWidget);
  });

  testWidgets('unknown locations show NotFoundPage and can go home', (
    tester,
  ) async {
    await pumpRouter(tester, initialLocation: '/does-not-exist');
    expect(find.byType(NotFoundPage), findsOneWidget);

    await tester.tap(find.text('Go to home'));
    // Not pumpAndSettle: the loading spinner animates forever.
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(DeckView), findsOneWidget);
  });

  testWidgets('/new opens quick capture', (tester) async {
    final addBloc = _MockAddQuoteBloc();
    when(() => addBloc.state).thenReturn(const AddQuoteState());
    getIt
      ..registerFactory<AddQuoteBloc>(() => addBloc)
      ..registerSingleton<Clock>(FakeClock(DateTime(2026, 12, 29)));

    await pumpRouter(tester, initialLocation: '/new');
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(AddQuoteView), findsOneWidget);
  });

  testWidgets('the settings button opens SettingsPage', (tester) async {
    await pumpRouter(tester);
    await tester.tap(find.byTooltip('Open settings'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(SettingsPage), findsOneWidget);
  });

  group('auth gate', () {
    final policy = AuthRoutePolicy.gated(
      signInLocation: '/settings',
      homeLocation: '/',
    ).getOrElse(() => fail('valid policy'));

    testWidgets('a signed-out user is sent to the sign-in location', (
      tester,
    ) async {
      when(() => settingsBloc.state)
          .thenReturn(const SettingsState.ready(AppSettings.defaults));
      final router = createAppRouter(
        session: const NoSessionStatus(),
        policy: policy,
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        BlocProvider<SettingsBloc>.value(
          value: settingsBloc,
          child: MaterialApp.router(
            theme: AppTheme.light(),
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            routerConfig: router,
          ),
        ),
      );
      await tester.pump();
      expect(find.byType(QuotesView), findsNothing);
      expect(find.byType(SettingsPage), findsOneWidget);
    });
  });
}
