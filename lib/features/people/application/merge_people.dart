import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:quotability/features/people/domain/entities/person.dart';
import 'package:quotability/features/people/domain/failures/people_failure.dart';
import 'package:quotability/features/people/domain/repositories/i_people_repository.dart';

part 'merge_people.freezed.dart';

/// Which person to keep, and which to fold into it.
@freezed
abstract class MergePeopleParams with _$MergePeopleParams {
  /// Keeps [keep], with [remove]'s names, and deletes [remove].
  const factory({required Person keep, required Person remove}) =
      _MergePeopleParams;
}

/// Merges two people who are the same: the kept one takes the other's names
/// (so every quote of either is theirs) and the other is deleted.
@injectable
class MergePeople implements UseCase<PeopleFailure, Person, MergePeopleParams> {
  /// Creates the use case.
  const new(this._repository, this._clock);

  final IPeopleRepository _repository;
  final Clock _clock;

  @override
  Future<Either<PeopleFailure, Person>> call(MergePeopleParams params) async {
    final merged = params.keep
        .mergedWith(params.remove)
        .copyWith(updatedAt: _clock.now());
    // Save first: if deleting then fails, nobody is lost, only listed twice.
    final saved = await _repository.savePerson(merged);
    if (saved case Left(:final value)) return left(value);
    return (await _repository.deletePerson(params.remove.id))
        .map((_) => merged);
  }
}
