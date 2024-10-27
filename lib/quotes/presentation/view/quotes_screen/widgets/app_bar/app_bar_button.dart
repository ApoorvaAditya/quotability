import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotability/common/common.dart';
import 'package:quotability/quotes/presentation/presentation.dart';

class AppBarButton extends StatelessWidget {
  const AppBarButton({
    required this.text,
    required this.onPressed,
    super.key,
  });

  final String text;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: AnimatedOpacity(
        duration: AppDurations.animationDuration,
        opacity: context.select<QuotesBloc, double>(
          (bloc) => bloc.state.maybeWhen(
            addQuoteInProgress: () => 1.0,
            orElse: () => 0.0,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.size4),
          child: Text(
            text,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
