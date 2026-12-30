import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/design_system/adaptive_buttons.dart';
import 'package:quotability/design_system/app_icon.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/people/domain/entities/person.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/domain/entities/turn.dart';
import 'package:quotability/features/quotes/presentation/widgets/attribution.dart';
import 'package:quotability/features/quotes/presentation/widgets/favorite_stamp.dart';
import 'package:quotability/features/quotes/presentation/widgets/quote_text.dart';
import 'package:quotability/features/quotes/presentation/widgets/redacted_text.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/theme/app_tokens.dart';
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
    this.people = PeopleDirectory.empty,
    this.onFavoriteToggled,
    this.onDeletePressed,
    this.onSpeakerPressed,
    this.onPressed,
    super.key,
  });

  /// The quote shown.
  final Quote quote;

  /// The saved people, for the colours of who said what.
  final PeopleDirectory people;

  /// Marks it as a favourite, or no longer. Without it there is no star.
  final VoidCallback? onFavoriteToggled;

  /// Asks to delete it. Without it there is no delete button.
  final VoidCallback? onDeletePressed;

  /// Opens the saved person who said a line, when the name is tapped.
  final ValueChanged<Person>? onSpeakerPressed;

  /// Opens the quote on its own page, when the words are tapped.
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    final revealed = useState(false);
    final hidden = quote.isPrivate && !revealed.value;
    final firstSpeaker = quote.turns.first.speaker;
    final dotColor = hueOf(
      firstSpeaker,
      people,
    ).match(() => context.colorScheme.outlineVariant, (hue) => hue.color);
    final details = [
      l10n.quoteSaidOn(quote.saidOn.local),
      if (quote.place case Some(:final value)) value.value,
      if (quote.situation case Some(:final value)) value.value,
      // Tags only once shown: they can say what a private quote is about.
      if (!hidden)
        for (final tag in quote.tags) l10n.quoteTag(tag.value),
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
            child: _Tappable(
              onPressed: onPressed,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (hidden)
                    _Hidden(quote: quote, onShow: () => revealed.value = true)
                  else
                    for (final turn in quote.turns.items)
                      _Line(
                        turn: turn,
                        people: people,
                        onSpeakerPressed: onSpeakerPressed,
                      ),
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
          ),
          Column(
            children: [
              if (onFavoriteToggled case final VoidCallback onFavorite)
                FavoriteStamp(
                  isFavorite: quote.isFavorite,
                  child: AdaptiveIconButton(
                    icon: quote.isFavorite
                        ? AppIcons.favorite
                        : AppIcons.notFavorite,
                    label: quote.isFavorite
                        ? l10n.quoteUnfavoriteButton
                        : l10n.quoteFavoriteButton,
                    emphasis: ButtonEmphasis.subtle,
                    onPressed: onFavorite,
                  ),
                ),
              if (onDeletePressed case final VoidCallback onDelete)
                AdaptiveIconButton(
                  icon: AppIcons.delete,
                  label: l10n.quoteDeleteButton,
                  emphasis: ButtonEmphasis.subtle,
                  onPressed: onDelete,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// [child], opening the quote when tapped if [onPressed] is given.
class _Tappable extends StatelessWidget {
  const new({required this.onPressed, required this.child});

  final VoidCallback? onPressed;
  final Widget child;

  @override
  Widget build(BuildContext context) => switch (onPressed) {
    final VoidCallback open => InkWell(
      onTap: open,
      borderRadius: BorderRadius.circular(context.quoteTokens.inputRadius),
      child: child,
    ),
    null => child,
  };
}

class _Line extends StatelessWidget {
  const new({
    required this.turn,
    required this.people,
    required this.onSpeakerPressed,
  });

  final Turn turn;
  final PeopleDirectory people;
  final ValueChanged<Person>? onSpeakerPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final verbStyle = VerbStyle.of(turn.verb);
    final attribution = attributionOf(turn, l10n);
    final person = turn.speaker.flatMap((n) => people.personCalled(n.value));
    final hue = hueOf(turn.speaker, people);
    return Padding(
      padding: EdgeInsets.only(bottom: context.spacing.xs),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          QuoteText(
            l10n.quoteWords(turn.words.value),
            verbStyle: verbStyle,
            style: quoteTextStyle(
              tokens: context.quoteTokens,
              size: context.quoteTokens.rowText,
              color: context.colorScheme.onSurface,
              verbStyle: verbStyle,
            ),
          ),
          if (attribution case Some(:final value))
            _Attribution(
              text: value,
              hue: hue,
              onPressed: switch ((person, onSpeakerPressed)) {
                (Some(value: final person), final ValueChanged<Person> open) =>
                  () => open(person),
                _ => null,
              },
            ),
        ],
      ),
    );
  }
}

/// Who said a line. A saved person's name is underlined in their colour (the
/// text stays ink so it reads on any ground) and opens their page.
class _Attribution extends StatelessWidget {
  const new({required this.text, required this.hue, required this.onPressed});

  final String text;
  final Option<PersonHue> hue;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final label = Text(
      text,
      style: context.textTheme.labelLarge?.copyWith(
        decoration: hue.isSome() ? TextDecoration.underline : null,
        decorationColor: hue.match(() => null, (hue) => hue.color),
        decorationThickness: 3,
      ),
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
            tokens: context.quoteTokens,
            size: context.quoteTokens.rowText,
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
