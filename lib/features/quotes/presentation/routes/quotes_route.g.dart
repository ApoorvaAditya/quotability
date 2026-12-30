// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quotes_route.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $quotesRoute,
  $addQuoteRoute,
  $quoteRoute,
  $editQuoteRoute,
];

RouteBase get $quotesRoute => GoRouteData.$route(
  path: '/quotes',
  hasOverriddenOnExit: false,
  factory: $QuotesRoute._fromState,
);

mixin $QuotesRoute on GoRouteData {
  static QuotesRoute _fromState(GoRouterState state) => const QuotesRoute();

  @override
  String get location => GoRouteData.$location('/quotes');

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

RouteBase get $addQuoteRoute => GoRouteData.$route(
  path: '/new',
  hasOverriddenOnExit: false,
  factory: $AddQuoteRoute._fromState,
);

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

RouteBase get $quoteRoute => GoRouteData.$route(
  path: '/quote/:id',
  hasOverriddenOnExit: false,
  factory: $QuoteRoute._fromState,
);

mixin $QuoteRoute on GoRouteData {
  static QuoteRoute _fromState(GoRouterState state) =>
      QuoteRoute(id: state.pathParameters['id']!);

  QuoteRoute get _self => this as QuoteRoute;

  @override
  String get location =>
      GoRouteData.$location('/quote/${Uri.encodeComponent(_self.id)}');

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

RouteBase get $editQuoteRoute => GoRouteData.$route(
  path: '/edit/:id',
  hasOverriddenOnExit: false,
  factory: $EditQuoteRoute._fromState,
);

mixin $EditQuoteRoute on GoRouteData {
  static EditQuoteRoute _fromState(GoRouterState state) =>
      EditQuoteRoute(id: state.pathParameters['id']!);

  EditQuoteRoute get _self => this as EditQuoteRoute;

  @override
  String get location =>
      GoRouteData.$location('/edit/${Uri.encodeComponent(_self.id)}');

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
