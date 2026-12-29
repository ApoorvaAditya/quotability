import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/design_system/adaptive_buttons.dart';
import 'package:quotability/design_system/app_icon.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/domain/entities/turn.dart';
import 'package:quotability/features/quotes/presentation/widgets/attribution.dart';
import 'package:quotability/features/quotes/presentation/widgets/quote_text.dart';
import 'package:quotability/features/quotes/presentation/widgets/redacted_text.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/theme/theme_context.dart';

/// One saved quote in the list: a dot in the colour of who said it first,
/// each line set by its verb, and when and where it was said.
///
/// A private quote shows as bars until it is shown (for now with a tap; it
/// will ask for Face ID once that is built).
class QuoteRow extends HookWidget {
  /// Creates the row.
  const new({
    required this.quote,
    required this.onFavoriteToggled,
    required this.onDeletePressed,
    super.key,
  });

  /// The quote shown.
  final Quote quote;

  /// Marks it as a favourite, or no longer.
  final VoidCallback onFavoriteToggled;

  /// Asks to delete it.
  final VoidCallback onDeletePressed;

  /// The size lines are set at in the list.
  static const double lineSize = 22;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    final revealed = useState(false);
    final hidden = quote.isPrivate && !revealed.value;
    final firstSpeaker = quote.turns.first.speaker;
    final dotColor = hueOf(firstSpeaker)
        .match(() => context.colorScheme.onSurface, (hue) => hue.color);
    final details = [
      l10n.quoteSaidOn(quote.saidOn.local),
      if (quote.place case Some(:final value)) value.value,
      if (quote.situation case Some(:final value)) value.value,
    ];
    return Padding(
      padding: EdgeInsets.symmetric(vertical: spacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.only(
              top: spacing.sm,
              end: spacing.md,
            ),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
              child: SizedBox.square(dimension: spacing.sm + spacing.xs),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (hidden)
                  _Hidden(quote: quote, onShow: () => revealed.value = true)
                else
                  for (final turn in quote.turns.items) _Line(turn: turn),
                SizedBox(height: spacing.xs),
                Text(
                  l10n.quoteDetails(details.join(l10n.quoteDetailsSeparator)),
                  style: context.textTheme.labelMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Column(
            children: [
              AdaptiveIconButton(
                icon: quote.isFavorite
                    ? AppIcons.favorite
                    : AppIcons.notFavorite,
                label: quote.isFavorite
                    ? l10n.quoteUnfavoriteButton
                    : l10n.quoteFavoriteButton,
                emphasis: ButtonEmphasis.subtle,
                onPressed: onFavoriteToggled,
              ),
              AdaptiveIconButton(
                icon: AppIcons.delete,
                label: l10n.quoteDeleteButton,
                emphasis: ButtonEmphasis.subtle,
                onPressed: onDeletePressed,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const new({required this.turn});

  final Turn turn;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final verbStyle = VerbStyle.of(turn.verb);
    final attribution = attributionOf(turn, l10n);
    final hue = hueOf(turn.speaker);
    return Padding(
      padding: EdgeInsets.only(bottom: context.spacing.xs),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          QuoteText(
            l10n.quoteWords(turn.words.value),
            verbStyle: verbStyle,
            style: quoteTextStyle(
              size: QuoteRow.lineSize,
              color: context.colorScheme.onSurface,
              verbStyle: verbStyle,
            ),
          ),
          if (attribution case Some(:final value))
            Text(
              value,
              style: context.textTheme.labelLarge?.copyWith(
                // The speaker's colour marks the name; the text stays ink so
                // it reads on any ground.
                decoration: hue.isSome() ? TextDecoration.underline : null,
                decorationColor: hue.match(() => null, (hue) => hue.color),
                decorationThickness: 3,
              ),
            ),
        ],
      ),
    );
  }
}

class _Hidden extends StatelessWidget {
  const new({required this.quote, required this.onShow});

  final Quote quote;
  final VoidCallback onShow;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final speaker = quote.turns.first.speaker;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RedactedText(
          text: quote.turns.items.map((turn) => turn.words.value).join('\n'),
          style: quoteTextStyle(
            size: QuoteRow.lineSize,
            color: context.colorScheme.onSurface,
          ),
          semanticLabel: l10n.quotePrivateLabel,
        ),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: context.spacing.sm,
          children: [
            Text(switch (speaker) {
              Some(:final value) => l10n.quotePrivateBy(value.value),
              None() => l10n.quotePrivateLabel,
            }, style: context.textTheme.labelLarge),
            AdaptiveButton(
              label: l10n.quoteShowPrivateButton,
              emphasis: ButtonEmphasis.subtle,
              onPressed: onShow,
            ),
          ],
        ),
      ],
    );
  }
}
