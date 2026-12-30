import 'package:app_responsive/app_responsive.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/design_system/adaptive_buttons.dart';
import 'package:quotability/features/people/domain/entities/person.dart';
import 'package:quotability/features/people/presentation/bloc/people_bloc.dart';
import 'package:quotability/features/people/presentation/routes/people_route.dart';
import 'package:quotability/features/people/presentation/widgets/people_shared.dart';
import 'package:quotability/features/people/presentation/widgets/person_hue.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/theme/theme_context.dart';

/// Everyone saved, each in their colour with how many lines they said, and
/// the names on quotes that are not saved yet, each one tap from being a
/// person. Expects a [PeopleBloc] above it.
class PeopleView extends StatelessWidget {
  /// Creates the view.
  const new({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.peopleTitle)),
    body: SafeArea(
      child: ConstrainedContent(
        child: PeopleStateBuilder(
          ready: (context, state) => _List(state: state),
        ),
      ),
    ),
  );
}

class _List extends StatelessWidget {
  const new({required this.state});

  final PeopleReady state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final unsaved = state.unsavedNames;
    if (state.people.isEmpty && unsaved.isEmpty) {
      return Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(context.spacing.lg),
          child: Text(
            l10n.peopleEmpty,
            textAlign: TextAlign.center,
            style: context.textTheme.bodyLarge,
          ),
        ),
      );
    }
    return ListView(
      padding: EdgeInsets.symmetric(vertical: context.spacing.sm),
      children: [
        if (state.people.isNotEmpty) ...[
          _Header(l10n.peopleSavedSection),
          for (final person in state.people)
            ListTile(
              leading: _Dot(person: person),
              title: Text(l10n.personName(person.name.value)),
              subtitle: Text(
                l10n.personLineCount(state.quotesOf(person).length),
              ),
              onTap: () => _open(context, person),
            ),
        ],
        if (unsaved.isNotEmpty) ...[
          _Header(l10n.peopleUnsavedSection),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
            child: Text(
              l10n.peopleUnsavedHint,
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          for (final entry in unsaved)
            ListTile(
              title: Text(l10n.personName(entry.name.value)),
              subtitle: Text(l10n.personLineCount(entry.lines)),
              trailing: AdaptiveButton(
                label: l10n.peopleSaveAsPersonButton,
                onPressed: () => context.read<PeopleBloc>().add(
                  PeopleEvent.nameSaved(entry.name),
                ),
              ),
            ),
        ],
      ],
    );
  }

  static Future<void> _open(BuildContext context, Person person) async {
    final bloc = context.read<PeopleBloc>();
    await PersonRoute(id: person.id.value).push<void>(context);
    bloc.add(const PeopleEvent.started());
  }
}

class _Header extends StatelessWidget {
  const new(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsetsDirectional.fromSTEB(
      context.spacing.md,
      context.spacing.md,
      context.spacing.md,
      context.spacing.xs,
    ),
    child: Semantics(
      header: true,
      child: Text(text, style: context.textTheme.titleSmall),
    ),
  );
}

class _Dot extends StatelessWidget {
  const new({required this.person});

  final Person person;

  @override
  Widget build(BuildContext context) => CircleAvatar(
    radius: context.quoteTokens.personDotRadius,
    backgroundColor: person.color.hue.color,
  );
}
