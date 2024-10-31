import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/quotes/presentation/presentation.dart';
import 'package:quotability/quotes/presentation/view/quotes_screen/widgets/app_bar/app_bar_button.dart';

class ConfirmAddingQuoteButton extends StatelessWidget {
  const ConfirmAddingQuoteButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocSelector<QuotesBloc, QuotesState, bool>(
      selector: (state) => state.maybeWhen(
        addQuoteInProgress: (_, quote) {
          if (quote.turns.isEmpty) {
            return false;
          }
          final turn = quote.turns.first;
          return turn.utterance.isNotEmpty ||
              turn.sayer.name.isNotEmpty ||
              turn.verb.isNotEmpty ||
              turn.saidTo.name.isNotEmpty ||
              turn.context.isNotEmpty;
        },
        orElse: () => false,
      ),
      builder: (context, enableConfirmButton) {
        return AppBarButton(
          text: l10n.confirmButtonText,
          onPressed: enableConfirmButton
              ? () {
                  final quotesBloc = context.read<QuotesBloc>();
                  quotesBloc.state.maybeWhen(
                    addQuoteInProgress: (_, quote) {
                      quotesBloc.add(
                        QuotesEvent.addQuoteConfirmClicked(
                          quote: quote,
                        ),
                      );
                    },
                    orElse: () {},
                  );
                }
              : null,
        );
      },
    );
  }
}
