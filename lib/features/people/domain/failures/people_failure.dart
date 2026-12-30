import 'package:freezed_annotation/freezed_annotation.dart';

part 'people_failure.freezed.dart';

/// Every way a people operation can fail.
@freezed
sealed class PeopleFailure with _$PeopleFailure {
  /// Local storage could not be read or written.
  const factory storage() = PeopleStorageFailure;
}
