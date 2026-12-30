import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quotability/features/people/domain/value_objects/person_color.dart';
import 'package:quotability/features/quotes/domain/value_objects/person_name.dart';

part 'person.freezed.dart';

/// Someone saved as a person: a [name], the other names they go by
/// ([aliases]), and their [color].
///
/// Quotes keep the name as it was typed; a quote is this person's when its
/// speaker is called one of [names]. So saving a name as a person, renaming
/// or merging never rewrites a quote.
@freezed
abstract class Person with _$Person {
  /// Creates a person from already-validated parts.
  const factory({
    required UniqueId id,
    required PersonName name,
    required PersonColor color,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default(IListConst<PersonName>([])) IList<PersonName> aliases,
  }) = _Person;

  const new _();

  /// Every name this person goes by, the main one first.
  List<PersonName> get names => [name, ...aliases];

  /// Whether [text] is one of this person's names (case and accents aside).
  bool isCalled(String text) {
    final key = SearchText.of(text);
    return names.any((n) => SearchText.of(n.value) == key);
  }

  /// This person under [newName]; the old name stays as an alias, so their
  /// quotes stay theirs.
  Person renamedTo(PersonName newName) => isCalled(newName.value)
      ? copyWith(
          name: newName,
          aliases: _distinct([name, ...aliases], without: newName),
        )
      : copyWith(name: newName, aliases: _distinct([name, ...aliases]));

  /// This person with [other]'s names too: what is left after merging
  /// [other] into this one.
  Person mergedWith(Person other) =>
      copyWith(aliases: _distinct([...aliases, ...other.names], without: name));

  static IList<PersonName> _distinct(
    Iterable<PersonName> names, {
    PersonName? without,
  }) {
    final seen = <SearchText>{
      if (without != null) SearchText.of(without.value),
    };
    return [
      for (final n in names)
        if (seen.add(SearchText.of(n.value))) n,
    ].lock;
  }
}
