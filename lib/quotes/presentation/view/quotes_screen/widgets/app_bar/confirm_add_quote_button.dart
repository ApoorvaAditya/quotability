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
      selector: (state) => switch (state) {
        QuotesStateAddQuoteInProgress(:final quote) => quote.turns.isNotEmpty,
        _ => false,
      },
      builder: (context, enableConfirmButton) {
        return AppBarButton(
          text: l10n.confirmButtonText,
          onPressed: enableConfirmButton
              ? () {
                  final quotesBloc = context.read<QuotesBloc>();
                  switch (quotesBloc.state) {
                    case QuotesStateAddQuoteInProgress(:final quote):
                      quotesBloc.add(
                        QuotesEvent.addQuoteConfirmClicked(
                          quote: quote,
                        ),
                      );
                    default:
                  }
                }
              : null,
        );
      },
    );
  }
}
