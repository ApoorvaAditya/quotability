import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quotability/features/quotes/domain/value_objects/bounded_text.dart';

part 'speech_verb.freezed.dart';

/// How the words were said, when it was not a plain "said": "shouted",
/// "whispered", "asked". A turn without one reads as "said" in the app's
/// language.
///
/// Always valid: trimmed, 1 to [maxLength] characters. `copyWith` is
/// disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class SpeechVerb with _$SpeechVerb {
  const new _();

  const factory _internal(String value) = _SpeechVerb;

  /// Longest allowed text.
  static const int maxLength = 40;

  /// Trims and validates [input].
  static Either<ValueFailure<String>, SpeechVerb> create(String input) =>
      boundedText(input, maxLength: maxLength).map(SpeechVerb._internal);
}
