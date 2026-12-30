import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quotability/di/injection.dart';
import 'package:quotability/features/people/presentation/bloc/people_bloc.dart';
import 'package:quotability/features/people/presentation/pages/people_view.dart';
import 'package:quotability/features/people/presentation/pages/person_view.dart';
import 'package:quotability/features/people/presentation/routes/people_route.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/theme/app_theme.dart';

import '../../../../helpers/fixtures.dart';

class _MockBloc extends MockBloc<PeopleEvent, PeopleState>
    implements PeopleBloc;

void main() {
  late _MockBloc bloc;

  setUp(() {
    bloc = _MockBloc();
    when(() => bloc.state).thenReturn(const PeopleState.loading());
    getIt.registerFactory<PeopleBloc>(() => bloc);
  });

  tearDown(getIt.reset);

  Future<void> pumpAt(WidgetTester tester, String location) async {
    final router = GoRouter(initialLocation: location, routes: [$peopleRoute]);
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
  }

  testWidgets('/people loads everyone', (tester) async {
    await pumpAt(tester, const PeopleRoute().location);
    expect(find.byType(PeopleView), findsOneWidget);
    verify(() => bloc.add(const PeopleEvent.started())).called(1);
  });

  testWidgets('/people/:id loads that person', (tester) async {
    await pumpAt(tester, PersonRoute(id: idOf(1).value).location);
    final view = tester.widget<PersonView>(find.byType(PersonView));
    expect(view.id, Some(idOf(1)));
    // The list under it loads as well.
    verify(() => bloc.add(const PeopleEvent.started())).called(2);
  });

  testWidgets('an address that is not an id is nobody', (tester) async {
    await pumpAt(tester, const PersonRoute(id: 'nope').location);
    expect(tester.widget<PersonView>(find.byType(PersonView)).id, isA<None>());
  });
}
