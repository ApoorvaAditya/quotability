import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/theme/app_theme.dart';

/// Pumps [people] at `/people` and [person] (or a stand-in) at
/// `/people/:id` and a stand-in at `/quote/:id`, starting at
/// [initialLocation], so typed navigation can be
/// followed and popped.
Future<GoRouter> pumpPeopleRouter(
  WidgetTester tester, {
  required Widget people,
  Widget? person,
  String initialLocation = '/people',
}) async {
  final router = GoRouter(
    initialLocation: initialLocation,
    routes: [
      GoRoute(
        path: '/people',
        builder: (_, _) => people,
        routes: [
          GoRoute(
            path: ':id',
            builder: (_, state) =>
                person ??
                Scaffold(key: Key('person ${state.pathParameters['id']}')),
          ),
        ],
      ),
      GoRoute(
        path: '/quote/:id',
        builder: (_, state) =>
            Scaffold(key: Key('quote ${state.pathParameters['id']}')),
      ),
    ],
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
  return router;
}
