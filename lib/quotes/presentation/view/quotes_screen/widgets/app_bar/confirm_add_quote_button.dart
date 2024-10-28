import 'dart:developer';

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
    return BlocBuilder<QuotesBloc, QuotesState>(
      builder: (context, state) {
        return AppBarButton(
          text: l10n.confirmButtonText,
          onPressed: state.maybeWhen(
            addQuoteInProgress: (isFormValid) {
              if (isFormValid) {
                return () {
                  context
                      .read<QuotesBloc>()
                      .add(const QuotesEvent.addQuoteConfirmCompleted());
                };
              }
              return null;
            },
            orElse: () => null,
          ),
        );
      },
    );
  }
}
