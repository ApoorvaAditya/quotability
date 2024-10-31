import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotability/common/common.dart';
import 'package:quotability/quotes/domain/domain.dart';
import 'package:quotability/quotes/presentation/view/quotes_screen/widgets/quote_card/quote_card.dart';
import 'package:quotability/quotes/quotes.dart';

class QuotesList extends StatelessWidget {
  const QuotesList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocSelector<QuotesBloc, QuotesState, List<Quote>>(
      selector: (state) {
        return state.quotes;
      },
      builder: (context, quotes) {
        return ListView.separated(
          itemBuilder: (context, i) => QuoteCard(
            quote: quotes[i],
          ),
          itemCount: quotes.length,
          separatorBuilder: (context, i) => const SizedBox(
            height: AppSizes.size8,
          ),
          shrinkWrap: true,
        );
      },
    );
  }
}
