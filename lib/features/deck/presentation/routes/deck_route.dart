import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/features/deck/presentation/pages/deck_page.dart';

part 'deck_route.g.dart';

/// The home screen: the deck. Register `$deckRoute` in `app/app_router.dart`.
@TypedGoRoute<DeckRoute>(path: '/')
class DeckRoute extends GoRouteData with $DeckRoute {
  /// Creates the route.
  const new();

  @override
  Widget build(BuildContext context, GoRouterState state) => const DeckPage();
}
