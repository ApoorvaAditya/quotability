import 'dart:math' as math;

import 'package:app_core/app_core.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/design_system/adaptive_buttons.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/people/domain/entities/person.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/domain/entities/turn.dart';
import 'package:quotability/features/quotes/presentation/widgets/attribution.dart';
import 'package:quotability/features/quotes/presentation/widgets/quote_text.dart';
import 'package:quotability/features/quotes/presentation/widgets/redacted_text.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/theme/app_tokens.dart';
import 'package:quotability/theme/theme_context.dart';

/// One quote in full, read like a script: when, the date and where on top,
/// then each line under who said it, the speakers taking turns sides, and
/// its tags.
///
/// A private quote shows as bars until it is shown (for now with a tap; it
/// will ask for Face ID once that is built).
class QuoteScript extends HookWidget {
  /// Creates the script.
  const new({
    required this.quote,
    this.people = PeopleDirectory.empty,
    this.onSpeakerPressed,
    super.key,
  });

  /// The quote shown.
  final Quote quote;

  /// The saved people, for the colours of who said what.
  final PeopleDirectory people;

  /// Opens the saved person who said a line, when the name is tapped.
  final ValueChanged<Person>? onSpeakerPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    final revealed = useState(false);
    final hidden = quote.isPrivate && !revealed.value;
    final heading = [
      if (quote.situation case Some(:final value)) value.value,
      l10n.quoteSaidOn(quote.saidOn.local),
      if (quote.place case Some(:final value)) value.value,
    ];
    final sides = _sidesOf(quote.turns.items);
    final single = quote.turns.length == 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.quoteDetails(heading.join(l10n.quoteDetailsSeparator)),
          style: context.textTheme.labelMedium?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
        SizedBox(height: spacing.md),
        if (hidden)
          _Hidden(quote: quote, onShow: () => revealed.value = true)
        else ...[
          for (final (index, turn) in quote.turns.items.indexed)
            _Line(
              turn: turn,
              people: people,
              endSide: sides[index],
              size: single
                  ? context.quoteTokens.textFor(turn.words.value.length)
                  : math.min(
                      context.quoteTokens.textFor(turn.words.value.length),
                      // A back-and-forth is set no larger than this.
                      context.quoteTokens.textLarge,
                    ),
              onSpeakerPressed: onSpeakerPressed,
            ),
          if (quote.tags.isNotEmpty)
            Wrap(
              spacing: spacing.sm,
              runSpacing: spacing.xs,
              children: [
                for (final tag in quote.tags)
                  Chip(label: Text(l10n.quoteTag(tag.value))),
              ],
            ),
        ],
      ],
    );
  }

  /// For each line, whether it sits on the end side: the first speaker on
  /// the start side, the next on the end, and so on, each speaker keeping
  /// their side. A line with nobody named stays with the line before it.
  static List<bool> _sidesOf(Iterable<Turn> turns) {
    final order = <SearchText>[];
    final sides = <bool>[];
    for (final turn in turns) {
      switch (turn.speaker) {
        case Some(:final value):
          final key = SearchText.of(value.value);
          if (!order.contains(key)) order.add(key);
          sides.add(order.indexOf(key).isOdd);
        case None():
          sides.add(sides.lastOrNull ?? false);
      }
    }
    return sides;
  }
}

class _Line extends StatelessWidget {
  const new({
    required this.turn,
    required this.people,
    required this.endSide,
    required this.size,
    required this.onSpeakerPressed,
  });

  final Turn turn;
  final PeopleDirectory people;
  final bool endSide;
  final double size;
  final ValueChanged<Person>? onSpeakerPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final verbStyle = VerbStyle.of(turn.verb);
    final align = endSide ? TextAlign.end : TextAlign.start;
    final person = turn.speaker.flatMap((n) => people.personCalled(n.value));
    final hue = hueOf(turn.speaker, people);
    return Padding(
      padding: EdgeInsets.only(bottom: context.spacing.md),
      child: Column(
        crossAxisAlignment: endSide
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          if (attributionOf(turn, l10n) case Some(:final value))
            _Speaker(
              text: value,
              hue: hue,
              onPressed: switch ((person, onSpeakerPressed)) {
                (Some(value: final person), final ValueChanged<Person> open) =>
                  () => open(person),
                _ => null,
              },
            ),
          QuoteText(
            l10n.quoteWords(turn.words.value),
            verbStyle: verbStyle,
            textAlign: align,
            style: quoteTextStyle(
              tokens: context.quoteTokens,
              size: size,
              color: context.colorScheme.onSurface,
              verbStyle: verbStyle,
            ),
          ),
        ],
      ),
    );
  }
}

/// Who said a line. A saved person's name is underlined in their colour (the
/// text stays ink so it reads on any ground) and opens their page.
class _Speaker extends StatelessWidget {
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
          child: Align(widthFactor: 1, child: label),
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
            size: context.quoteTokens.textMedium,
            color: context.colorScheme.onSurface,
          ),
          semanticLabel: l10n.quotePrivateLabel,
        ),
        SizedBox(height: context.spacing.sm),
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
