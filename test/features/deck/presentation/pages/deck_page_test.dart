import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quotability/di/injection.dart';
import 'package:quotability/features/deck/domain/failures/deck_failure.dart';
import 'package:quotability/features/deck/presentation/bloc/deck_bloc.dart';
import 'package:quotability/features/deck/presentation/l10n/deck_messages.dart';
import 'package:quotability/features/deck/presentation/pages/deck_view.dart';
import 'package:quotability/features/deck/presentation/routes/deck_route.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/theme/app_theme.dart';

class _MockBloc extends MockBloc<DeckEvent, DeckState> implements DeckBloc;

void main() {
  late _MockBloc bloc;

  setUp(() {
    bloc = _MockBloc();
    when(() => bloc.state).thenReturn(const DeckState.loading());
    getIt.registerFactory<DeckBloc>(() => bloc);
  });

  tearDown(getIt.reset);

  testWidgets('/ deals the deck', (tester) async {
    final router = GoRouter(
      initialLocation: const DeckRoute().location,
      routes: [$deckRoute],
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
    expect(find.byType(DeckView), findsOneWidget);
    verify(() => bloc.add(const DeckEvent.started())).called(1);
  });

  test('the failure has a message', () async {
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    expect(
      const DeckFailure.storage().message(l10n),
      "Couldn't reach your quotes. Please try again.",
    );
  });
}
