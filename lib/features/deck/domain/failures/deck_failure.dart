import 'package:freezed_annotation/freezed_annotation.dart';

part 'deck_failure.freezed.dart';

/// Every way the deck can fail.
@freezed
sealed class DeckFailure with _$DeckFailure {
  /// Local storage could not be read or written.
  const factory storage() = DeckStorageFailure;
}
