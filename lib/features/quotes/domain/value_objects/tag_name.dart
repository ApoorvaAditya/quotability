import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quotability/features/quotes/domain/value_objects/bounded_text.dart';

part 'tag_name.freezed.dart';

/// A tag on a quote ("family", "work trip"), shown with a `#` in front.
///
/// Always valid: trimmed, without the `#` someone may type, 1 to
/// [maxLength] characters. Two tags are the same when they differ only in
/// case or accents ([isSameAs]). `copyWith` is disabled: it would let callers
/// skip validation.
@Freezed(copyWith: false)
abstract class TagName with _$TagName {
  const new _();

  const factory _internal(String value) = _TagName;

  /// Longest allowed text.
  static const int maxLength = 40;

  /// Trims [input], drops any leading `#`, and validates it.
  static Either<ValueFailure<String>, TagName> create(String input) =>
      boundedText(
        input.trim().replaceFirst(RegExp('^#+'), ''),
        maxLength: maxLength,
      ).map(TagName._internal);

  /// Whether [other] is this tag, case and accents aside.
  bool isSameAs(TagName other) =>
      SearchText.of(value) == SearchText.of(other.value);
}
