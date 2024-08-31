import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quotability/quotes/domain/turn.dart';

part 'quote.freezed.dart';

@freezed
class Quote with _$Quote {
  factory Quote({
    required String id,
    required List<Turn> quote,
    required DateTime dateCreated,
  }) = _Quote;
}
