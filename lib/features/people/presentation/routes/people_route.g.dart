// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'people_route.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$peopleRoute];

RouteBase get $peopleRoute => GoRouteData.$route(
  path: '/people',
  hasOverriddenOnExit: false,
  factory: $PeopleRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: ':id',
      hasOverriddenOnExit: false,
      factory: $PersonRoute._fromState,
    ),
  ],
);

mixin $PeopleRoute on GoRouteData {
  static PeopleRoute _fromState(GoRouterState state) => const PeopleRoute();

  @override
  String get location => GoRouteData.$location('/people');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $PersonRoute on GoRouteData {
  static PersonRoute _fromState(GoRouterState state) =>
      PersonRoute(id: state.pathParameters['id']!);

  PersonRoute get _self => this as PersonRoute;

  @override
  String get location =>
      GoRouteData.$location('/people/${Uri.encodeComponent(_self.id)}');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
