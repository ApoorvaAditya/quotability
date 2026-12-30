/// Every deck use case, each in its own file. Kept so imports written before
/// the split still compile; new code imports the use case's file.
library;

export 'package:quotability/features/deck/application/get_deck.dart';
export 'package:quotability/features/deck/application/mark_quote_seen.dart';
