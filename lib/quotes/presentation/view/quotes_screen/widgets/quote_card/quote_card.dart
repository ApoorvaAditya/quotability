import 'package:flutter/material.dart';
import 'package:quotability/common/common.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/quotes/domain/domain.dart';
import 'package:quotability/quotes/presentation/view/quotes_screen/widgets/quote_card/quote_card_text.dart';

class QuoteCard extends StatelessWidget {
  const QuoteCard({required this.quote, super.key});

  final Quote quote;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.size16,
          vertical: AppSizes.size16,
        ),
        child: Column(
          children: quote.turns
              .map(
                (turn) => Column(
                  children: [
                    QuoteCardText(
                      turn.utterance,
                      style: Theme.of(context).textTheme.headlineSmall,
                      textAlign: TextAlign.center,
                    ),
                    if (turn.sayer.name.isNotEmpty)
                      QuoteCardText(
                        turn.sayer.name,
                      ),
                    if (turn.verb.isNotEmpty || turn.saidTo.name.isNotEmpty)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          if (turn.verb.isNotEmpty) ...[
                            QuoteCardText(turn.verb),
                            Text(
                              l10n.verbSaidToConjunction,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ],
                          if (turn.saidTo.name.isNotEmpty)
                            QuoteCardText(turn.saidTo.name),
                        ],
                      ),
                    if (turn.context.isNotEmpty)
                      QuoteCardText(
                        turn.context,
                      ),
                  ],
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
