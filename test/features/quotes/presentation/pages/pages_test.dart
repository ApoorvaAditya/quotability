import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quotability/di/injection.dart';
import 'package:quotability/features/quotes/presentation/bloc/add_quote_bloc.dart';
import 'package:quotability/features/quotes/presentation/bloc/quote_page_bloc.dart';
import 'package:quotability/features/quotes/presentation/bloc/quotes_bloc.dart';
import 'package:quotability/features/quotes/presentation/pages/add_quote_page.dart';
import 'package:quotability/features/quotes/presentation/pages/add_quote_view.dart';
import 'package:quotability/features/quotes/presentation/pages/quote_page_view.dart';
import 'package:quotability/features/quotes/presentation/pages/quotes_page.dart';
import 'package:quotability/features/quotes/presentation/pages/quotes_view.dart';

import 'package:quotability/features/quotes/presentation/routes/quotes_route.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/theme/app_theme.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/pump_router.dart';

class _MockQuotes extends MockBloc<QuotesEvent, QuotesState>
    implements QuotesBloc;

class _MockPage extends MockBloc<QuotePageEvent, QuotePageState>
    implements QuotePageBloc;

class _MockAdd extends MockBloc<AddQuoteEvent, AddQuoteState>
    implements AddQuoteBloc;

void main() {
  late _MockQuotes quotes;
  late _MockAdd add;
  late _MockPage page;

  setUp(() {
    quotes = _MockQuotes();
    add = _MockAdd();
    page = _MockPage();
    when(() => page.state).thenReturn(const QuotePageState.loading());
    when(() => quotes.state).thenReturn(const QuotesState.loading());
    when(() => add.state).thenReturn(const AddQuoteState());
    getIt
      ..registerFactory<QuotesBloc>(() => quotes)
      ..registerFactory<AddQuoteBloc>(() => add)
      ..registerFactory<QuotePageBloc>(() => page)
      ..registerSingleton<Clock>(FakeClock(DateTime(2026, 12, 29, 20)));
  });

  tearDown(getIt.reset);

  testWidgets('QuotesPage starts loading the quotes', (tester) async {
    await pumpWithRouter(tester, const QuotesPage());
    expect(find.byType(QuotesView), findsOneWidget);
    verify(() => quotes.add(const QuotesEvent.started())).called(1);
  });

  testWidgets('AddQuotePage loads names and starts on today', (tester) async {
    await pumpWithRouter(tester, const AddQuotePage());
    final view = tester.widget<AddQuoteView>(find.byType(AddQuoteView));
    expect(view.today, dayOf('2026-12-29'));
    verify(() => add.add(const AddQuoteEvent.started())).called(1);
  });

  testWidgets('/quote/:id loads that quote', (tester) async {
    final router = GoRouter(
      initialLocation: QuoteRoute(id: idOf(1).value).location,
      routes: [$quoteRoute],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        theme: AppTheme.light(),
        locale: const Locale('en'),
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    );
    await tester.pump();
    expect(
      tester.widget<QuotePageView>(find.byType(QuotePageView)).id,
      Some(idOf(1)),
    );
    verify(() => page.add(const QuotePageEvent.started())).called(1);
  });

  testWidgets('/edit/:id loads that quote into the form', (tester) async {
    final router = GoRouter(
      initialLocation: EditQuoteRoute(id: idOf(1).value).location,
      routes: [$editQuoteRoute],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        theme: AppTheme.light(),
        locale: const Locale('en'),
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    );
    await tester.pump();
    expect(find.byType(AddQuoteView), findsOneWidget);
    verify(() => add.add(AddQuoteEvent.started(editing: Some(idOf(1).value))))
        .called(1);
  });
}
