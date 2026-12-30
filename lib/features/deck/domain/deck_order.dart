import 'package:app_core/app_core.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';

/// How long a favourite counts as seen: after this it comes back early.
const Duration favoriteRest = Duration(days: 7);

/// The order the deck deals [quotes] in, so what opens the app is something
/// forgotten: first what was said on this day in past years (the most recent
/// year first), then favourites not shown for [favoriteRest] (the longest
/// unseen first), then everything else shuffled by [random].
///
/// Private quotes are left out: they stay behind their bars until they can be
/// unlocked.
List<Quote> orderDeck({
  required List<Quote> quotes,
  required CalendarDate today,
  required DateTime now,
  required Map<UniqueId, DateTime> lastSeen,
  required RandomSource random,
}) {
  final visible = [
    for (final quote in quotes)
      if (!quote.isPrivate) quote,
  ];
  final onThisDay = [
    for (final quote in visible)
      if (yearsAgoToday(quote, today) > 0) quote,
  ]..sort((a, b) => b.saidOn.compareTo(a.saidOn));
  final rested = now.subtract(favoriteRest);
  DateTime? seen(Quote quote) => lastSeen[quote.id];
  final favorites =
      [
        for (final quote in visible)
          if (quote.isFavorite &&
              !onThisDay.contains(quote) &&
              !(seen(quote)?.isAfter(rested) ?? false))
            quote,
      ]..sort(
        (a, b) => switch ((seen(a), seen(b))) {
          (null, null) => 0,
          (null, _) => -1,
          (_, null) => 1,
          (final DateTime x, final DateTime y) => x.compareTo(y),
        },
      );
  final rest = [
    for (final quote in visible)
      if (!onThisDay.contains(quote) && !favorites.contains(quote)) quote,
  ];
  // Fisher-Yates, from the back.
  for (var i = rest.length - 1; i > 0; i--) {
    final j = random.nextInt(i + 1);
    final swap = rest[i];
    rest[i] = rest[j];
    rest[j] = swap;
  }
  return [...onThisDay, ...favorites, ...rest];
}

/// How many years ago today [quote] was said: 0 unless it was said on this
/// month and day in an earlier year.
int yearsAgoToday(Quote quote, CalendarDate today) {
  final said = quote.saidOn.utcMidnight;
  final now = today.utcMidnight;
  return said.month == now.month && said.day == now.day && said.year < now.year
      ? now.year - said.year
      : 0;
}
