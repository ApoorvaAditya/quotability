import 'package:app_responsive/app_responsive.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' show Some;
import 'package:material_ui/material_ui.dart';
import 'package:quotability/design_system/adaptive_buttons.dart';
import 'package:quotability/design_system/adaptive_confirmation.dart';
import 'package:quotability/design_system/app_icon.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/people/presentation/routes/people_route.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/presentation/bloc/quotes_bloc.dart';
import 'package:quotability/features/quotes/presentation/l10n/quotes_failure_message.dart';
import 'package:quotability/features/quotes/presentation/routes/quotes_route.dart';
import 'package:quotability/features/quotes/presentation/widgets/quote_row.dart';
import 'package:quotability/features/settings/presentation/routes/settings_route.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/theme/app_tokens.dart';
import 'package:quotability/theme/theme_context.dart';

/// The list of saved quotes, with search. Expects a [QuotesBloc] above it.
class QuotesView extends StatelessWidget {
  /// Creates the view.
  const new({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(context.l10n.appTitle),
      actions: [
        AdaptiveIconButton(
          icon: AppIcons.people,
          label: context.l10n.peopleOpenTooltip,
          emphasis: ButtonEmphasis.subtle,
          onPressed: () => _reloadAfter(
            context,
            (context) => const PeopleRoute().push<void>(context),
          ),
        ),
        AdaptiveIconButton(
          icon: AppIcons.settings,
          label: context.l10n.settingsOpenTooltip,
          emphasis: ButtonEmphasis.subtle,
          onPressed: () => const SettingsRoute().push<void>(context),
        ),
      ],
    ),
    floatingActionButton: FloatingActionButton.extended(
      onPressed: () => _reloadAfter(
        context,
        (context) => const AddQuoteRoute().push<void>(context),
      ),
      icon: Icon(AppIcons.add.of(context)),
      label: Text(context.l10n.quotesAddButton),
    ),
    body: SafeArea(
      child: ConstrainedContent(
        child: BlocConsumer<QuotesBloc, QuotesState>(
          listenWhen: (previous, current) => switch (current) {
            QuotesLoaded(problem: Some()) => previous != current,
            _ => false,
          },
          listener: (context, state) {
            if (state case QuotesLoaded(problem: Some(:final value))) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(content: Text(value.message(context.l10n))),
                );
            }
          },
          builder: (context, state) => switch (state) {
            QuotesInitial() || QuotesLoading() => Center(
              child: CircularProgressIndicator.adaptive(
                semanticsLabel: context.l10n.loadingSemanticLabel,
              ),
            ),
            QuotesEmpty() => _Message(text: context.l10n.quotesEmpty),
            final QuotesLoaded loaded => _List(
              quotes: loaded.visibleQuotes,
              people: loaded.people,
            ),
            QuotesError(:final failure) => _Error(
              message: failure.message(context.l10n),
            ),
          },
        ),
      ),
    ),
  );

  /// Opens another screen with [open], then reloads: it may have added a
  /// quote or changed who the people are.
  static Future<void> _reloadAfter(
    BuildContext context,
    Future<void> Function(BuildContext context) open,
  ) async {
    final bloc = context.read<QuotesBloc>();
    await open(context);
    bloc.add(const QuotesEvent.started());
  }
}

class _List extends StatelessWidget {
  const new({required this.quotes, required this.people});

  final List<Quote> quotes;
  final PeopleDirectory people;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(spacing.md, spacing.sm, spacing.md, 0),
          sliver: const SliverToBoxAdapter(child: _SearchField()),
        ),
        if (quotes.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: _Message(text: context.l10n.quotesNoMatches),
          )
        else
          SliverPadding(
            // Room for the add button below the last card.
            padding: EdgeInsets.fromLTRB(
              spacing.md,
              spacing.sm,
              spacing.md,
              spacing.xl * 3,
            ),
            sliver: SliverList.separated(
              itemCount: quotes.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final quote = quotes[index];
                final bloc = context.read<QuotesBloc>();
                return QuoteRow(
                  key: ValueKey(quote.id),
                  quote: quote,
                  people: people,
                  onSpeakerPressed: (person) => QuotesView._reloadAfter(
                    context,
                    (context) =>
                        PersonRoute(id: person.id.value).push<void>(context),
                  ),
                  onFavoriteToggled: () =>
                      bloc.add(QuotesEvent.favoriteToggled(quote)),
                  onDeletePressed: () => _confirmDelete(context, quote),
                  onPressed: () => QuotesView._reloadAfter(
                    context,
                    (context) =>
                        QuoteRoute(id: quote.id.value).push<void>(context),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }

  static Future<void> _confirmDelete(BuildContext context, Quote quote) async {
    final l10n = context.l10n;
    final bloc = context.read<QuotesBloc>();
    final confirmed = await confirmDestructiveAction(
      context,
      title: l10n.quoteDeleteTitle,
      message: l10n.quoteDeleteMessage,
      confirmLabel: l10n.quoteDeleteConfirm,
      cancelLabel: l10n.quoteDeleteCancel,
    );
    if (confirmed) bloc.add(QuotesEvent.deleted(quote));
  }
}

class _SearchField extends HookWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final controller = useTextEditingController();
    return TextField(
      controller: controller,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        prefixIcon: Icon(AppIcons.search.of(context)),
        hintText: context.l10n.quotesSearchLabel,
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadii.pill)),
          borderSide: BorderSide.none,
        ),
      ),
      onChanged: (text) =>
          context.read<QuotesBloc>().add(QuotesEvent.searchChanged(text)),
    );
  }
}

class _Message extends StatelessWidget {
  const new({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: EdgeInsets.all(context.spacing.lg),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: context.textTheme.bodyLarge,
      ),
    ),
  );
}

class _Error extends StatelessWidget {
  const new({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: EdgeInsets.all(context.spacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            liveRegion: true,
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: context.textTheme.bodyLarge,
            ),
          ),
          SizedBox(height: context.spacing.sm),
          AdaptiveButton(
            label: context.l10n.retryButtonLabel,
            onPressed: () =>
                context.read<QuotesBloc>().add(const QuotesEvent.started()),
          ),
        ],
      ),
    ),
  );
}
