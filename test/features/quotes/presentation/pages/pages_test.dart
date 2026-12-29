import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quotability/di/injection.dart';
import 'package:quotability/features/quotes/presentation/bloc/add_quote_bloc.dart';
import 'package:quotability/features/quotes/presentation/bloc/quotes_bloc.dart';
import 'package:quotability/features/quotes/presentation/pages/add_quote_page.dart';
import 'package:quotability/features/quotes/presentation/pages/add_quote_view.dart';
import 'package:quotability/features/quotes/presentation/pages/quotes_page.dart';
import 'package:quotability/features/quotes/presentation/pages/quotes_view.dart';

import '../../../../helpers/fixtures.dart';
import 'router_harness.dart';

class _MockQuotes extends MockBloc<QuotesEvent, QuotesState>
    implements QuotesBloc;

class _MockAdd extends MockBloc<AddQuoteEvent, AddQuoteState>
    implements AddQuoteBloc;

void main() {
  late _MockQuotes quotes;
  late _MockAdd add;

  setUp(() {
    quotes = _MockQuotes();
    add = _MockAdd();
    when(() => quotes.state).thenReturn(const QuotesState.loading());
    when(() => add.state).thenReturn(const AddQuoteState());
    getIt
      ..registerFactory<QuotesBloc>(() => quotes)
      ..registerFactory<AddQuoteBloc>(() => add)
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
}
