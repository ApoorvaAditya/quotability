import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quotability/features/quotes/domain/value_objects/bounded_text.dart';

part 'quote_situation.freezed.dart';

/// Free text on when or why it was said ("when the oven caught fire").
///
/// Always valid: trimmed, 1 to [maxLength] characters. `copyWith` is
/// disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class QuoteSituation with _$QuoteSituation {
  const new _();

  const factory _internal(String value) = _QuoteSituation;

  /// Longest allowed text.
  static const int maxLength = 500;

  /// Trims and validates [input].
  static Either<ValueFailure<String>, QuoteSituation> create(String input) =>
      boundedText(input, maxLength: maxLength).map(QuoteSituation._internal);
}
