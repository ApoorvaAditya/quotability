import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quotability/features/quotes/domain/value_objects/bounded_text.dart';

part 'place_label.freezed.dart';

/// Where it was said, as a label ("Grandma's kitchen"), not a map point.
///
/// Always valid: trimmed, 1 to [maxLength] characters. `copyWith` is
/// disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class PlaceLabel with _$PlaceLabel {
  const new _();

  const factory _internal(String value) = _PlaceLabel;

  /// Longest allowed text.
  static const int maxLength = 200;

  /// Trims and validates [input].
  static Either<ValueFailure<String>, PlaceLabel> create(String input) =>
      boundedText(input, maxLength: maxLength).map(PlaceLabel._internal);
}
