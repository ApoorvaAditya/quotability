import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/features/quotes/presentation/pages/add_quote_page.dart';
import 'package:quotability/features/quotes/presentation/pages/quotes_page.dart';

part 'quotes_route.g.dart';

/// The home screen: every saved quote. Register `$quotesRoute` in
/// `app/app_router.dart`.
@TypedGoRoute<QuotesRoute>(
  path: '/',
  routes: [TypedGoRoute<AddQuoteRoute>(path: 'new')],
)
class QuotesRoute extends GoRouteData with $QuotesRoute {
  /// Creates the route.
  const new();

  @override
  Widget build(BuildContext context, GoRouterState state) => const QuotesPage();
}

/// Quick capture of a new quote, above the list (`/new`, so a shortcut can
/// open it directly later).
class AddQuoteRoute extends GoRouteData with $AddQuoteRoute {
  /// Creates the route.
  const new();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      const MaterialPage(fullscreenDialog: true, child: AddQuotePage());
}
