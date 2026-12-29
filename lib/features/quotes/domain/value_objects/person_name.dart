import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quotability/features/quotes/domain/value_objects/bounded_text.dart';

part 'person_name.freezed.dart';

/// Who said something, or who it was said to, as it was typed.
///
/// Always valid: trimmed, 1 to [maxLength] characters. `copyWith` is
/// disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class PersonName with _$PersonName {
  const new _();

  const factory _internal(String value) = _PersonName;

  /// Longest allowed text.
  static const int maxLength = 100;

  /// Trims and validates [input].
  static Either<ValueFailure<String>, PersonName> create(String input) =>
      boundedText(input, maxLength: maxLength).map(PersonName._internal);
}
