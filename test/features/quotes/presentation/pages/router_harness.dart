import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/theme/app_theme.dart';

/// Pumps [home] at `/`, [newScreen] (or a stand-in) at `/new` and a
/// stand-ins at `/quote/:id`, `/quotes`, `/people`, `/people/:id` and `/settings`, so typed navigation can be followed and popped.
Future<GoRouter> pumpWithRouter(
  WidgetTester tester,
  Widget home, {
  Widget? newScreen,
  String initialLocation = '/',
  ThemeData? theme,
}) async {
  final router = GoRouter(
    initialLocation: initialLocation,
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => home,
        routes: [
          GoRoute(
            path: 'new',
            builder: (_, _) => newScreen ?? const Scaffold(key: Key('new')),
          ),
        ],
      ),
      GoRoute(
        path: '/quote/:id',
        builder: (_, state) =>
            Scaffold(key: Key('quote ${state.pathParameters['id']}')),
      ),
      GoRoute(
        path: '/quotes',
        builder: (_, _) => const Scaffold(key: Key('quotes')),
      ),
      GoRoute(
        path: '/people',
        builder: (_, _) => const Scaffold(key: Key('people')),
        routes: [
          GoRoute(
            path: ':id',
            builder: (_, state) =>
                Scaffold(key: Key('person ${state.pathParameters['id']}')),
          ),
        ],
      ),
      GoRoute(
        path: '/settings',
        builder: (_, _) => const Scaffold(key: Key('settings')),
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
  return router;
}
