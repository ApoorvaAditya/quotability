import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotability/quotes/presentation/presentation.dart';
import 'package:quotability/quotes/presentation/view/quotes_screen/widgets/app_bar_button.dart';

class CancelAddingQuoteButton extends StatelessWidget {
  const CancelAddingQuoteButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBarButton(
      text: 'Cancel',
      onPressed: () {
        final quotesBloc = context.read<QuotesBloc>();
        quotesBloc.state.maybeWhen(
          addQuoteInProgress: () {
            quotesBloc.add(const QuotesEvent.addQuoteCancelClicked());
          },
          orElse: () {},
        );
      },
    );
  }
}
