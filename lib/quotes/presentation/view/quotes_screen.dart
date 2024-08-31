import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotability/quotes/presentation/presentation.dart';

class QuotesScreen extends StatelessWidget {
  const QuotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => QuotesBloc(),
      child: const QuotesView(),
    );
  }
}

class QuotesView extends StatelessWidget {
  const QuotesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quotability'),
      ),
      body: const Center(child: QuotesText()),
      floatingActionButton: const AddQuoteFloatingActionButton(),
    );
  }
}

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

class QuotesText extends StatelessWidget {
  const QuotesText({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final text = context.select<QuotesBloc, String>(
      (bloc) => bloc.state.map(
        initial: (_) => 'Initial',
        addingQuote: (_) => 'Adding Quote',
      ),
    );
    return Text(text, style: theme.textTheme.displayLarge);
  }
}
