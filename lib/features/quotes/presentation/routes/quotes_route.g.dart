// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quotes_route.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$quotesRoute];

RouteBase get $quotesRoute => GoRouteData.$route(
  path: '/',
  hasOverriddenOnExit: false,
  factory: $QuotesRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: 'new',
      hasOverriddenOnExit: false,
      factory: $AddQuoteRoute._fromState,
    ),
  ],
);

mixin $QuotesRoute on GoRouteData {
  static QuotesRoute _fromState(GoRouterState state) => const QuotesRoute();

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

mixin $AddQuoteRoute on GoRouteData {
  static AddQuoteRoute _fromState(GoRouterState state) => const AddQuoteRoute();

  @override
  String get location => GoRouteData.$location('/new');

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
