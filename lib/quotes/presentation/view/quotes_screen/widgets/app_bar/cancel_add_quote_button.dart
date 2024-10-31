import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotability/common/common.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/quotes/presentation/presentation.dart';
import 'package:quotability/quotes/presentation/view/quotes_screen/widgets/app_bar/app_bar_button.dart';

class CancelAddingQuoteButton extends StatelessWidget {
  const CancelAddingQuoteButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppSizes.size8,
      ),
      child: BlocSelector<QuotesBloc, QuotesState, bool>(
        selector: (state) {
          return state.maybeWhen(
            addQuoteInProgress: (_, __) {
              return true;
            },
            orElse: () => false,
          );
        },
        builder: (context, enableCancelButton) {
          return AppBarButton(
            text: l10n.cancelButtonText,
            onPressed: enableCancelButton
                ? () {
                    context
                        .read<QuotesBloc>()
                        .add(const QuotesEvent.addQuoteCancelClicked());
                  }
                : null,
          );
        },
      ),
    );
  }
}
