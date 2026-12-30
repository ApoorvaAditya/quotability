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

/// Names offered or shown together.
extension DistinctPersonNames on Iterable<PersonName> {
  /// Each name once, in order. Names that differ only in case, accents or
  /// spacing count as the same name (see [SearchText]).
  List<PersonName> distinct() {
    final seen = <SearchText>{};
    return [
      for (final name in this)
        if (seen.add(SearchText.of(name.value))) name,
    ];
  }
}
