import 'package:injectable/injectable.dart';
import 'package:quotability/quotes/application/quotes_service/i_quotes_service.dart';
import 'package:quotability/quotes/domain/models/quote.dart';

@Singleton(as: IQuotesService)
class QuotesService implements IQuotesService {
  final List<Quote> _quotes = [];

  @override
  void addQuote(Quote quote) {
    _quotes.add(quote);
  }
}
