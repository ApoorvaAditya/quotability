import 'package:injectable/injectable.dart';
import 'package:quotability/quotes/application/quotes_service/i_quotes_service.dart';
import 'package:quotability/quotes/domain/models/quote.dart';

@Singleton(as: IQuotesService)
class QuotesService implements IQuotesService {
  List<Quote> _quotes = [];

  @override
  void addQuote(Quote quote) {
    _quotes = [quote, ..._quotes];
  }

  @override
  List<Quote> get quotes => _quotes;
}
