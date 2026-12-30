import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quotability/features/people/domain/entities/person.dart';
import 'package:quotability/features/people/domain/value_objects/person_color.dart';
import 'package:quotability/features/quotes/domain/value_objects/person_name.dart';

part 'person_model.freezed.dart';
part 'person_model.g.dart';

/// Storage representation of a [Person]. Raw and unvalidated; the field
/// names are what is on disk, so change them only with a migration.
@freezed
abstract class PersonModel with _$PersonModel {
  /// Creates a model from raw fields.
  const factory({
    required String id,
    required String name,
    required String color,
    required String createdAt,
    required String updatedAt,
    @Default([]) List<String> aliases,
  }) = _PersonModel;

  const new _();

  /// Builds a model from a domain [person]. Cannot fail.
  factory fromDomain(Person person) => PersonModel(
    id: person.id.value,
    name: person.name.value,
    color: person.color.wireName,
    createdAt: person.createdAt.toUtc().toIso8601String(),
    updatedAt: person.updatedAt.toUtc().toIso8601String(),
    aliases: [for (final alias in person.aliases) alias.value],
  );

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$PersonModelFromJson(json);

  /// Validates the raw data. `None` when any part is invalid.
  Option<Person> toDomain() => UniqueId.create(id).toOption().flatMap(
    (id) => PersonName.create(name).toOption().flatMap(
      (name) => PersonColor.fromWire(color).flatMap(
        (color) => Option.fromNullable(DateTime.tryParse(createdAt)).flatMap(
          (createdAt) =>
              Option.fromNullable(DateTime.tryParse(updatedAt)).flatMap(
                (updatedAt) =>
                    Option.sequenceList([
                      for (final alias in aliases)
                        PersonName.create(alias).toOption(),
                    ]).map(
                      (aliases) => Person(
                        id: id,
                        name: name,
                        color: color,
                        createdAt: createdAt,
                        updatedAt: updatedAt,
                        aliases: aliases.lock,
                      ),
                    ),
              ),
        ),
      ),
    ),
  );
}
