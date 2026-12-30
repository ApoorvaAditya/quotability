import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/design_system/app_icon.dart';
import 'package:quotability/features/deck/domain/deck_order.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/people/domain/entities/person.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/presentation/widgets/attribution.dart';
import 'package:quotability/features/quotes/presentation/widgets/favorite_stamp.dart';
import 'package:quotability/features/quotes/presentation/widgets/quote_text.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/theme/app_tokens.dart';
import 'package:quotability/theme/theme_context.dart';

/// One card of the deck: the quote in the colour of who said it first, set
/// by length and verb, shrunk to fit the card, with when and where under it.
/// A card said on this day in an earlier year says how long ago.
class DeckCard extends StatelessWidget {
  /// Creates the card.
  const new({
    required this.quote,
    required this.people,
    required this.today,
    this.onSpeakerPressed,
    super.key,
  });

  /// What is on the card.
  final Quote quote;

  /// Saved people, for colours and names that open a page.
  final PeopleDirectory people;

  /// The day the deck was dealt.
  final CalendarDate today;

  /// Opens the saved person who said a line, when the name is tapped.
  final ValueChanged<Person>? onSpeakerPressed;

  /// The ground of a card whose first speaker is nobody saved.
  static Color plainGround(BuildContext context) =>
      context.colorScheme.surfaceContainerHighest;

  /// The colour of [quote]'s card: its first speaker's, if saved.
  static Option<PersonHue> hueOfCard(Quote quote, PeopleDirectory people) =>
      hueOf(quote.turns.first.speaker, people);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    final hue = hueOfCard(quote, people);
    final ground = hue.match(() => plainGround(context), (h) => h.color);
    final ink = hue.match(
      () => context.colorScheme.onSurface,
      (h) => h.onColor,
    );
    final years = yearsAgoToday(quote, today);
    final length = quote.turns.items.fold(
      0,
      (sum, turn) => sum + turn.words.value.length,
    );
    final size = context.quoteTokens.textFor(length);
    final meta = context.textTheme.labelMedium?.copyWith(color: ink);
    final details = [
      l10n.quoteSaidOn(quote.saidOn.local),
      if (quote.place case Some(:final value)) value.value,
      if (quote.situation case Some(:final value)) value.value,
    ];
    return Material(
      color: ground,
      borderRadius: BorderRadius.circular(context.quoteTokens.cardRadius),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: EdgeInsets.all(spacing.lg),
        // Everything shrinks to fit the card rather than scroll, since the
        // card itself is dragged. When it fits, when and where sit at the
        // bottom.
        child: LayoutBuilder(
          builder: (context, constraints) => FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.topStart,
            child: SizedBox(
              width: constraints.maxWidth,
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: years > 0
                                    ? Text(
                                        l10n.deckYearsAgo(years),
                                        style: meta,
                                      )
                                    : const SizedBox.shrink(),
                              ),
                              FavoriteStamp(
                                isFavorite: quote.isFavorite,
                                child: Opacity(
                                  opacity: quote.isFavorite ? 1 : 0,
                                  child: Icon(
                                    AppIcons.favorite.of(context),
                                    color: ink,
                                    semanticLabel: quote.isFavorite
                                        ? l10n.quoteUnfavoriteButton
                                        : null,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: spacing.sm),
                          for (final turn in quote.turns.items) ...[
                            QuoteText(
                              l10n.quoteWords(turn.words.value),
                              verbStyle: VerbStyle.of(turn.verb),
                              style: quoteTextStyle(
                                tokens: context.quoteTokens,
                                size: size,
                                color: ink,
                                verbStyle: VerbStyle.of(turn.verb),
                              ),
                            ),
                            if (attributionOf(turn, l10n) case Some(
                              :final value,
                            ))
                              _Speaker(
                                text: value,
                                color: ink,
                                onPressed: switch ((
                                  turn.speaker.flatMap(
                                    (n) => people.personCalled(n.value),
                                  ),
                                  onSpeakerPressed,
                                )) {
                                  (
                                    Some(value: final person),
                                    final ValueChanged<Person> open,
                                  ) =>
                                    () => open(person),
                                  _ => null,
                                },
                              ),
                            SizedBox(height: spacing.sm),
                          ],
                        ],
                      ),
                      Text(
                        l10n.quoteDetails(
                          details.join(l10n.quoteDetailsSeparator),
                        ),
                        style: meta,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Who said a line, on the card's colour; opens a saved person's page.
class _Speaker extends StatelessWidget {
  const new({required this.text, required this.color, required this.onPressed});

  final String text;
  final Color color;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final label = Text(
      text,
      style: context.textTheme.labelLarge?.copyWith(color: color),
    );
    return switch (onPressed) {
      final VoidCallback open => InkWell(
        onTap: open,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: kMinInteractiveDimension,
          ),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            widthFactor: 1,
            child: label,
          ),
        ),
      ),
      null => label,
    };
  }
}
