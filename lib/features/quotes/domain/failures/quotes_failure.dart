import 'package:freezed_annotation/freezed_annotation.dart';

part 'quotes_failure.freezed.dart';

/// Every way a quotes operation can fail.
@freezed
sealed class QuotesFailure with _$QuotesFailure {
  /// Local storage could not be read or written.
  const factory storage() = QuotesStorageFailure;
}
