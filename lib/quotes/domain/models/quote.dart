import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quotability/quotes/domain/models/turn.dart';

part 'quote.freezed.dart';

@freezed
class Quote with _$Quote {
  const factory Quote({
    String? id,
    @Default([]) List<Turn> turns,
    DateTime? dateCreated,
  }) = _Quote;
}
