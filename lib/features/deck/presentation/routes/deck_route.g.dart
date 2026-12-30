// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deck_route.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$deckRoute];

RouteBase get $deckRoute => GoRouteData.$route(
  path: '/',
  hasOverriddenOnExit: false,
  factory: $DeckRoute._fromState,
);

mixin $DeckRoute on GoRouteData {
  static DeckRoute _fromState(GoRouterState state) => const DeckRoute();

  @override
  String get location => GoRouteData.$location('/');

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
