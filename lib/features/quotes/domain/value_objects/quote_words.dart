import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quotability/features/quotes/domain/value_objects/bounded_text.dart';

part 'quote_words.freezed.dart';

/// The words someone said: the one thing every quote needs.
///
/// Always valid: trimmed, 1 to [maxLength] characters. `copyWith` is
/// disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class QuoteWords with _$QuoteWords {
  const new _();

  const factory _internal(String value) = _QuoteWords;

  /// Longest allowed text.
  static const int maxLength = 5000;

  /// Trims and validates [input].
  static Either<ValueFailure<String>, QuoteWords> create(String input) =>
      boundedText(input, maxLength: maxLength).map(QuoteWords._internal);
}
