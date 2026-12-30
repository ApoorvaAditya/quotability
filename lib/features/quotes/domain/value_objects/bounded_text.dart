import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';

/// The rule shared by the feature's text values: [input] trimmed, not empty
/// and at most [maxLength] characters long.
///
/// Returns the trimmed text, which the value objects wrap.
Either<ValueFailure<String>, String> boundedText(
  String input, {
  required int maxLength,
}) {
  final trimmed = input.trim();
  if (trimmed.isEmpty) {
    return left(ValueFailure.invalidFormat(failedValue: input));
  }
  if (trimmed.length > maxLength) {
    return left(
      ValueFailure.aboveMaximum(failedValue: input, max: '$maxLength'),
    );
  }
  return right(trimmed);
}

/// A part that may be left out: `Some(None())` when [raw] is `None`,
/// `Some(Some(value))` when [create] accepts it, and `None` when it is there
/// but not valid.
Option<Option<T>> optionalPart<T>(
  Option<String> raw,
  Either<ValueFailure<String>, T> Function(String) create,
) => switch (raw) {
  None() => const Some(None()),
  Some(value: final text) => create(text).toOption().map(Some.new),
};
