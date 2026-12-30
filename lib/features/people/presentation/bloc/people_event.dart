part of 'people_bloc.dart';

/// Inputs to [PeopleBloc].
@freezed
sealed class PeopleEvent with _$PeopleEvent {
  /// Load, or reload after an error.
  const factory started() = PeopleStarted;

  /// Save [name], typed on quotes, as a person.
  const factory nameSaved(PersonName name) = PeopleNameSaved;

  /// Call [person] [name] from now on.
  const factory renamed(Person person, PersonName name) = PeopleRenamed;

  /// Give [person] [color].
  const factory recoloured(Person person, PersonColor color) = PeopleRecoloured;

  /// [remove] is the same person as [keep]: fold them into [keep].
  const factory merged({required Person keep, required Person remove}) =
      PeopleMerged;

  /// Delete [person] (the screen has already asked).
  const factory deleted(Person person) = PeopleDeleted;
}
