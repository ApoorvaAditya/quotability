import 'package:app_core/app_core.dart';
import 'package:app_responsive/app_responsive.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' show None, Option, Some;
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/design_system/adaptive_buttons.dart';
import 'package:quotability/design_system/adaptive_confirmation.dart';
import 'package:quotability/design_system/app_icon.dart';
import 'package:quotability/features/people/domain/entities/person.dart';
import 'package:quotability/features/people/domain/value_objects/person_color.dart';
import 'package:quotability/features/people/presentation/bloc/people_bloc.dart';
import 'package:quotability/features/people/presentation/l10n/people_messages.dart';
import 'package:quotability/features/people/presentation/widgets/people_shared.dart';
import 'package:quotability/features/people/presentation/widgets/person_hue.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/domain/value_objects/person_name.dart';
import 'package:quotability/features/quotes/presentation/routes/quotes_route.dart';
import 'package:quotability/features/quotes/presentation/widgets/quote_row.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/theme/app_tokens.dart';
import 'package:quotability/theme/theme_context.dart';

/// One saved person's page, filled with their colour: their name, what they
/// said, and renaming, recolouring, merging and deleting. Expects a
/// [PeopleBloc] above it.
class PersonView extends StatelessWidget {
  /// Creates the view of the person with [id]; `None` (an address that is
  /// not an id) shows that nobody is there.
  const new({required this.id, super.key});

  /// Whose page this is.
  final Option<UniqueId> id;

  @override
  Widget build(BuildContext context) => BlocBuilder<PeopleBloc, PeopleState>(
    builder: (context, state) {
      final person = switch ((state, id)) {
        (final PeopleReady ready, Some(:final value)) => ready.personWithId(
          value,
        ),
        _ => const None(),
      };
      return switch ((state, person)) {
        (final PeopleReady ready, Some(:final value)) => _Page(
          person: value,
          state: ready,
        ),
        (PeopleReady(), None()) => Scaffold(
          appBar: AppBar(),
          body: Center(
            child: Padding(
              padding: EdgeInsets.all(context.spacing.lg),
              child: Text(context.l10n.personGone, textAlign: TextAlign.center),
            ),
          ),
        ),
        _ => Scaffold(
          appBar: AppBar(),
          body: PeopleStateBuilder(ready: (_, _) => const SizedBox.shrink()),
        ),
      };
    },
  );
}

class _Page extends StatelessWidget {
  const new({required this.person, required this.state});

  final Person person;
  final PeopleReady state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    final hue = person.color.hue;
    final quotes = state.quotesOf(person);
    final onHue = hue.onColor;
    return Theme(
      // Text and icons on the person's colour use the colour that reads on it.
      data: context.theme.copyWith(
        appBarTheme: context.theme.appBarTheme.copyWith(
          backgroundColor: hue.color,
          surfaceTintColor: hue.color,
          foregroundColor: onHue,
          iconTheme: IconThemeData(color: onHue),
          actionsIconTheme: IconThemeData(color: onHue),
        ),
      ),
      child: Scaffold(
        backgroundColor: hue.color,
        appBar: AppBar(
          actions: [
            AdaptiveIconButton(
              icon: AppIcons.edit,
              label: l10n.personRenameButton,
              emphasis: ButtonEmphasis.subtle,
              onPressed: () => _rename(context),
            ),
            AdaptiveIconButton(
              icon: AppIcons.palette,
              label: l10n.personColorButton,
              emphasis: ButtonEmphasis.subtle,
              onPressed: () => _recolour(context),
            ),
            AdaptiveIconButton(
              icon: AppIcons.merge,
              label: l10n.personMergeButton,
              emphasis: ButtonEmphasis.subtle,
              onPressed: state.people.length > 1 ? () => _merge(context) : null,
            ),
            AdaptiveIconButton(
              icon: AppIcons.delete,
              label: l10n.personDeleteButton,
              emphasis: ButtonEmphasis.subtle,
              onPressed: () => _delete(context),
            ),
          ],
        ),
        body: SafeArea(
          child: ConstrainedContent(
            child: ListView(
              padding: EdgeInsets.all(spacing.md),
              children: [
                Semantics(
                  header: true,
                  // A long name shrinks to fit on one line.
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      l10n.personName(person.name.value),
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: AppFonts.quote,
                        fontSize: context.quoteTokens.personName,
                        height: context.quoteTokens.lineHeight,
                        color: onHue,
                      ),
                    ),
                  ),
                ),
                Text(
                  l10n.personLineCount(quotes.length),
                  style: context.textTheme.bodyMedium?.copyWith(color: onHue),
                ),
                if (person.aliases.isNotEmpty)
                  Text(
                    l10n.personAlsoCalled(
                      person.aliases.map((a) => a.value).join(', '),
                    ),
                    style: context.textTheme.bodyMedium?.copyWith(color: onHue),
                  ),
                SizedBox(height: spacing.md),
                if (quotes.isNotEmpty)
                  Material(
                    color: context.colorScheme.surface,
                    borderRadius: BorderRadius.circular(
                      context.quoteTokens.cardRadius,
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: spacing.md),
                      child: Column(
                        children: [
                          for (final quote in quotes)
                            QuoteRow(
                              key: ValueKey(quote.id),
                              quote: quote,
                              people: state.directory,
                              onPressed: () => _openQuote(context, quote),
                            ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openQuote(BuildContext context, Quote quote) async {
    final bloc = context.read<PeopleBloc>();
    await QuoteRoute(id: quote.id.value).push<void>(context);
    bloc.add(const PeopleEvent.started());
  }

  Future<void> _rename(BuildContext context) async {
    final bloc = context.read<PeopleBloc>();
    final name = await showDialog<PersonName>(
      context: context,
      builder: (_) => _RenameDialog(initial: person.name.value),
    );
    if (name != null) bloc.add(PeopleEvent.renamed(person, name));
  }

  Future<void> _recolour(BuildContext context) async {
    final bloc = context.read<PeopleBloc>();
    final color = await showDialog<PersonColor>(
      context: context,
      builder: (_) => _ColorDialog(selected: person.color),
    );
    if (color != null) bloc.add(PeopleEvent.recoloured(person, color));
  }

  Future<void> _merge(BuildContext context) async {
    final l10n = context.l10n;
    final bloc = context.read<PeopleBloc>();
    final near = state.nearMatchesOf(person);
    final others = [
      ...near,
      for (final other in state.people)
        if (other.id != person.id && !near.contains(other)) other,
    ];
    final duplicate = await showDialog<Person>(
      context: context,
      builder: (_) => _MergeDialog(people: others, nearMatches: near.length),
    );
    if (duplicate == null || !context.mounted) return;
    final confirmed = await confirmDestructiveAction(
      context,
      title: l10n.personMergeTitle(duplicate.name.value, person.name.value),
      message: l10n.personMergeMessage(person.name.value),
      confirmLabel: l10n.personMergeConfirm,
      cancelLabel: l10n.personCancel,
    );
    if (confirmed) {
      bloc.add(PeopleEvent.merged(keep: person, remove: duplicate));
    }
  }

  Future<void> _delete(BuildContext context) async {
    final l10n = context.l10n;
    final bloc = context.read<PeopleBloc>();
    final router = GoRouter.of(context);
    final confirmed = await confirmDestructiveAction(
      context,
      title: l10n.personDeleteTitle(person.name.value),
      message: l10n.personDeleteMessage,
      confirmLabel: l10n.personDeleteConfirm,
      cancelLabel: l10n.personCancel,
    );
    if (confirmed) {
      bloc.add(PeopleEvent.deleted(person));
      router.pop();
    }
  }
}

/// Asks for a new name; gives it back only when it is valid.
class _RenameDialog extends HookWidget {
  const new({required this.initial});

  final String initial;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final controller = useTextEditingController(text: initial);
    final name = useState(PersonName.create(initial).toOption());
    void save() =>
        name.value.match(() {}, (value) => Navigator.pop(context, value));
    return AlertDialog(
      title: Text(l10n.personRenameTitle),
      content: TextField(
        controller: controller,
        autofocus: true,
        maxLength: PersonName.maxLength,
        textCapitalization: TextCapitalization.words,
        decoration: InputDecoration(
          labelText: l10n.personNameLabel,
          counterText: '',
        ),
        onChanged: (text) => name.value = PersonName.create(text).toOption(),
        onSubmitted: (_) => save(),
      ),
      actions: [
        AdaptiveButton(
          label: l10n.personCancel,
          emphasis: ButtonEmphasis.subtle,
          onPressed: () => Navigator.pop(context),
        ),
        AdaptiveButton(
          label: l10n.personSaveButton,
          onPressed: name.value.isSome() ? save : null,
        ),
      ],
    );
  }
}

/// The ten colours to pick from.
class _ColorDialog extends StatelessWidget {
  const new({required this.selected});

  final PersonColor selected;

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(context.l10n.personColorTitle),
    content: Wrap(
      spacing: context.spacing.sm,
      runSpacing: context.spacing.sm,
      children: [
        for (final color in PersonColor.values)
          Semantics(
            button: true,
            selected: color == selected,
            label: color.label(context.l10n),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () => Navigator.pop(context, color),
              child: Container(
                width: kMinInteractiveDimension,
                height: kMinInteractiveDimension,
                decoration: BoxDecoration(
                  color: color.hue.color,
                  shape: BoxShape.circle,
                  border: color == selected
                      ? Border.all(
                          color: context.colorScheme.onSurface,
                          width: context.quoteTokens.selectionRing,
                        )
                      : null,
                ),
              ),
            ),
          ),
      ],
    ),
  );
}

/// Who to merge in: the likely duplicates first.
class _MergeDialog extends StatelessWidget {
  const new({required this.people, required this.nearMatches});

  final List<Person> people;

  /// How many of [people], from the start, look like the same person.
  final int nearMatches;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.personMergePickTitle),
      contentPadding: EdgeInsets.symmetric(vertical: context.spacing.md),
      content: SizedBox(
        width: double.maxFinite,
        child: ListView(
          shrinkWrap: true,
          children: [
            for (final (index, person) in people.indexed)
              ListTile(
                leading: CircleAvatar(
                  radius: context.quoteTokens.personDotRadius,
                  backgroundColor: person.color.hue.color,
                ),
                title: Text(l10n.personName(person.name.value)),
                subtitle: index < nearMatches
                    ? Text(l10n.personMaybeSame)
                    : null,
                onTap: () => Navigator.pop(context, person),
              ),
          ],
        ),
      ),
      actions: [
        AdaptiveButton(
          label: l10n.personCancel,
          emphasis: ButtonEmphasis.subtle,
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }
}
