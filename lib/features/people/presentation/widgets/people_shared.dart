import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart' show Some;
import 'package:material_ui/material_ui.dart';
import 'package:quotability/design_system/adaptive_buttons.dart';
import 'package:quotability/features/people/presentation/bloc/people_bloc.dart';
import 'package:quotability/features/people/presentation/l10n/people_messages.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/theme/theme_context.dart';

/// Builds the people screens from a [PeopleBloc]: a spinner, an error with a
/// way out, or [ready]. A change that fails is reported once.
class PeopleStateBuilder extends StatelessWidget {
  /// Creates the builder.
  const new({required this.ready, super.key});

  /// What to show once the people are loaded.
  final Widget Function(BuildContext context, PeopleReady state) ready;

  @override
  Widget build(BuildContext context) => BlocConsumer<PeopleBloc, PeopleState>(
    listenWhen: (previous, current) => switch (current) {
      PeopleReady(:final problem) => problem.isSome() && previous != current,
      PeopleLoading() || PeopleError() => false,
    },
    listener: (context, state) {
      if (state case PeopleReady(problem: Some(value: final failure))) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(content: Text(failure.message(context.l10n))),
          );
      }
    },
    builder: (context, state) => switch (state) {
      PeopleLoading() => Center(
        child: CircularProgressIndicator.adaptive(
          semanticsLabel: context.l10n.loadingSemanticLabel,
        ),
      ),
      PeopleError(:final failure) => Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(context.spacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Semantics(
                liveRegion: true,
                child: Text(
                  failure.message(context.l10n),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: context.spacing.sm),
              AdaptiveButton(
                label: context.l10n.retryButtonLabel,
                onPressed: () =>
                    context.read<PeopleBloc>().add(const PeopleEvent.started()),
              ),
            ],
          ),
        ),
      ),
      final PeopleReady ready => this.ready(context, ready),
    },
  );
}
