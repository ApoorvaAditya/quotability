import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
          addingQuote: () => 0.0,
          orElse: () => 1.0,
        ),
      ),
      duration: const Duration(milliseconds: 200),
      child: FloatingActionButton(
        onPressed: () {
          context.read<QuotesBloc>().add(const QuotesEvent.addQuoteClicked());
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
