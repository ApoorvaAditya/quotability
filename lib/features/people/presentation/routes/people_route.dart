import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/features/people/presentation/pages/people_page.dart';
import 'package:quotability/features/people/presentation/pages/person_page.dart';

part 'people_route.g.dart';

/// Everyone saved, and the names not saved yet. Register `$peopleRoute` in
/// `app/app_router.dart`.
@TypedGoRoute<PeopleRoute>(
  path: '/people',
  routes: [TypedGoRoute<PersonRoute>(path: ':id')],
)
class PeopleRoute extends GoRouteData with $PeopleRoute {
  /// Creates the route.
  const new();

  @override
  Widget build(BuildContext context, GoRouterState state) => const PeoplePage();
}

/// One saved person's page.
class PersonRoute extends GoRouteData with $PersonRoute {
  /// Creates the route to the person with [id].
  const new({required this.id});

  /// The person's id, as it is in the address. Checked by the page.
  final String id;

  @override
  Widget build(BuildContext context, GoRouterState state) => PersonPage(id: id);
}
