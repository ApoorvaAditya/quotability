import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/features/quotes/presentation/pages/add_quote_page.dart';
import 'package:quotability/features/quotes/presentation/pages/edit_quote_page.dart';
import 'package:quotability/features/quotes/presentation/pages/quote_page.dart';
import 'package:quotability/features/quotes/presentation/pages/quotes_page.dart';

part 'quotes_route.g.dart';

/// Every saved quote, with search; opened from the deck's search field.
/// Register `$quotesRoute`, `$addQuoteRoute`, `$quoteRoute` and
/// `$editQuoteRoute` in `app/app_router.dart`.
@TypedGoRoute<QuotesRoute>(path: '/quotes')
class QuotesRoute extends GoRouteData with $QuotesRoute {
  /// Creates the route.
  const new();

  @override
  Widget build(BuildContext context, GoRouterState state) => const QuotesPage();
}

/// Quick capture of a new quote, over whatever is open (`/new`, so a
/// shortcut can open it directly later).
@TypedGoRoute<AddQuoteRoute>(path: '/new')
class AddQuoteRoute extends GoRouteData with $AddQuoteRoute {
  /// Creates the route.
  const new();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      const MaterialPage(fullscreenDialog: true, child: AddQuotePage());
}

/// One quote on its own page, opened from the deck, the list or a person's
/// page (`/quote/<id>`, so a notification can open it directly later).
@TypedGoRoute<QuoteRoute>(path: '/quote/:id')
class QuoteRoute extends GoRouteData with $QuoteRoute {
  /// Creates the route to the quote with [id].
  const new({required this.id});

  /// The quote's id, as it is in the address. Checked by the page.
  final String id;

  @override
  Widget build(BuildContext context, GoRouterState state) => QuotePage(id: id);
}

/// A saved quote in the capture form, to change it (`/edit/<id>`).
@TypedGoRoute<EditQuoteRoute>(path: '/edit/:id')
class EditQuoteRoute extends GoRouteData with $EditQuoteRoute {
  /// Creates the route to edit the quote with [id].
  const new({required this.id});

  /// The quote's id, as it is in the address. Checked by the page.
  final String id;

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      MaterialPage(fullscreenDialog: true, child: EditQuotePage(id: id));
}
