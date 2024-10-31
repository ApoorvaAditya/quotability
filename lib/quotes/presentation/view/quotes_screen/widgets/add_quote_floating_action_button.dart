import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotability/common/constants/app_durations.dart';
import 'package:quotability/quotes/presentation/presentation.dart';

class AddQuoteFloatingActionButton extends StatelessWidget {
  const AddQuoteFloatingActionButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: context.select<QuotesBloc, double>(
        (bloc) => bloc.state.maybeWhen(
          addQuoteInProgress: (_, __) => 0.0,
          orElse: () => 1.0,
        ),
      ),
      duration: AppDurations.animationDuration,
      child: FloatingActionButton(
        onPressed: () {
          final quotesBloc = context.read<QuotesBloc>();
          quotesBloc.state.maybeMap(
            initial: (_) {
              quotesBloc.add(const QuotesEvent.addQuoteClicked());
            },
            orElse: () {},
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
