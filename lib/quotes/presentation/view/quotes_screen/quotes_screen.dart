import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotability/di/di.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/quotes/domain/domain.dart';
import 'package:quotability/quotes/presentation/presentation.dart';
import 'package:quotability/quotes/presentation/view/quotes_screen/widgets/quote_card/quote_card.dart';
import 'package:quotability/quotes/presentation/view/quotes_screen/widgets/widgets.dart';

class QuotesScreen extends StatelessWidget {
  const QuotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt.get<QuotesBloc>(),
      child: const QuotesView(),
    );
  }
}

class QuotesView extends StatelessWidget {
  const QuotesView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary.withAlpha(255),
      appBar: AppBar(
        leadingWidth: 80,
        leading: const CancelAddingQuoteButton(),
        title: Text(l10n.quotabilityAppBarTitle),
        actions: const [
          ConfirmAddingQuoteButton(),
        ],
      ),
      body: Column(
        children: [
          const AddQuoteCard(),
          BlocSelector<QuotesBloc, QuotesState, List<Quote>>(
            selector: (state) {
              return state.quotes;
            },
            builder: (context, quotes) {
              return ListView.builder(
                itemBuilder: (context, i) => QuoteCard(
                  quote: quotes[i],
                ),
                itemCount: quotes.length,
                shrinkWrap: true,
              );
            },
          ),
        ],
      ),
      floatingActionButton: const AddQuoteFloatingActionButton(),
    );
  }
}
