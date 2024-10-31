import 'package:quotability/quotes/domain/domain.dart';

abstract interface class IQuotesService {
  List<Quote> get quotes;
  void addQuote(Quote quote);
}
