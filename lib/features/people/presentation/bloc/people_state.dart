part of 'people_bloc.dart';

/// A name typed on quotes that is not saved as a person, and how many lines
/// it said.
typedef UnsavedName = ({PersonName name, int lines});

/// Every state of the people screens.
@freezed
sealed class PeopleState with _$PeopleState {
  /// Loading.
  const factory loading() = PeopleLoading;

  /// The saved [people], by name, and the [quotes] their counts and the
  /// unsaved names come from. [problem] is set when the last change could
  /// not be saved; what is stored still shows.
  const factory ready({
    required IList<Person> people,
    required IList<Quote> quotes,
    @Default(None()) Option<PeopleFailure> problem,
  }) = PeopleReady;

  /// Loading failed; dispatch [PeopleEvent.started] to retry.
  const factory error(PeopleFailure failure) = PeopleError;
}

/// What the people screens show, worked out from a [PeopleReady].
extension PeopleReadyView on PeopleReady {
  /// The saved people, to look names up.
  PeopleDirectory get directory => PeopleDirectory(people);

  /// The person with [id], if saved.
  Option<Person> personWithId(UniqueId id) =>
      Option.fromNullable(people.where((p) => p.id == id).firstOrNull);

  /// The quotes [person] said a line of, newest first.
  List<Quote> quotesOf(Person person) => [
    for (final quote in quotes)
      if (quote.turns.items.any(
        (turn) => switch (turn.speaker) {
          Some(:final value) => person.isCalled(value.value),
          None() => false,
        },
      ))
        quote,
  ];

  /// Names on quotes that are nobody saved, most lines first, each once.
  List<UnsavedName> get unsavedNames {
    final lines = <SearchText, UnsavedName>{};
    final people = directory;
    for (final quote in quotes) {
      for (final turn in quote.turns.items) {
        if (turn.speaker case Some(:final value)
            when people.personCalled(value.value).isNone()) {
          final key = SearchText.of(value.value);
          final seen = Option.fromNullable(lines[key]);
          lines[key] = (
            name: seen.match(() => value, (s) => s.name),
            lines: seen.match(() => 0, (s) => s.lines) + 1,
          );
        }
      }
    }
    return lines.values.toList()..sort((a, b) => b.lines - a.lines);
  }

  /// Other saved people who may be [person] under another spelling, to
  /// offer first when merging.
  List<Person> nearMatchesOf(Person person) => [
    for (final other in people)
      if (other.id != person.id &&
          other.names.any(
            (a) => person.names.any((b) => areNearMatches(a.value, b.value)),
          ))
        other,
  ];
}
