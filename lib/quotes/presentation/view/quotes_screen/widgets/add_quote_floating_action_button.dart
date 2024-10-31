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
        (bloc) => switch (bloc.state) {
          QuotesStateAddQuoteInProgress() => 0.0,
          _ => 1.0,
        },
      ),
      duration: AppDurations.animationDuration,
      child: FloatingActionButton(
        onPressed: () {
          final quotesBloc = context.read<QuotesBloc>();
          switch (quotesBloc.state) {
            case QuotesStateInitial():
              quotesBloc.add(const QuotesEvent.addQuoteClicked());
            default:
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
