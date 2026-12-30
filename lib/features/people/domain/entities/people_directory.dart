import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quotability/features/people/domain/entities/person.dart';

part 'people_directory.freezed.dart';

/// Every saved person, to look up who a typed name belongs to.
@freezed
abstract class PeopleDirectory with _$PeopleDirectory {
  /// Wraps [people].
  const factory(IList<Person> people) = _PeopleDirectory;

  /// Wraps a copy of [people].
  factory of(Iterable<Person> people) => PeopleDirectory(IList(people));

  const new _();

  /// Nobody saved yet.
  static const PeopleDirectory empty = PeopleDirectory(IListConst([]));

  /// The person called [name], if one is saved.
  Option<Person> personCalled(String name) =>
      Option.fromNullable(people.where((p) => p.isCalled(name)).firstOrNull);

  /// People with a name that starts with [query], at the start of a word.
  List<Person> search(String query) {
    final key = SearchText.of(query);
    return [
      for (final person in people)
        if (person.names.any((n) => key.finds(SearchText.of(n.value)))) person,
    ];
  }
}
