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
import 'package:quotability/features/deck/presentation/routes/deck_route.dart';
import 'package:quotability/features/people/domain/entities/people_directory.dart';
import 'package:quotability/features/people/presentation/routes/people_route.dart';
import 'package:quotability/features/quotes/domain/entities/quote.dart';
import 'package:quotability/features/quotes/presentation/bloc/quote_page_bloc.dart';
import 'package:quotability/features/quotes/presentation/l10n/quotes_failure_message.dart';
import 'package:quotability/features/quotes/presentation/routes/quotes_route.dart';
import 'package:quotability/features/quotes/presentation/widgets/favorite_stamp.dart';
import 'package:quotability/features/quotes/presentation/widgets/quote_script.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/theme/theme_context.dart';

/// One quote on its own page, read like a script. Swipe sideways for the
/// quote said before or after it. Expects a [QuotePageBloc] above it.
class QuotePageView extends StatelessWidget {
  /// Creates the page for the quote with [id]; `None` (an address that is
  /// not an id) shows that it is not there.
  const new({required this.id, super.key});

  /// Which quote opens.
  final Option<UniqueId> id;

  @override
  Widget build(BuildContext context) =>
      BlocConsumer<QuotePageBloc, QuotePageState>(
        listenWhen: (previous, current) => switch (current) {
          QuotePageReady(problem: Some()) => previous != current,
          QuotePageDeletedState() => true,
          QuotePageReady() || QuotePageLoading() || QuotePageError() => false,
        },
        listener: (context, state) {
          if (state case QuotePageReady(problem: Some(value: final failure))) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(content: Text(failure.message(context.l10n))),
              );
          } else {
            final router = GoRouter.of(context);
            router.canPop() ? router.pop() : const DeckRoute().go(context);
          }
        },
        builder: (context, state) => switch (state) {
          QuotePageLoading() || QuotePageDeletedState() => Scaffold(
            appBar: AppBar(),
            body: Center(
              child: CircularProgressIndicator.adaptive(
                semanticsLabel: context.l10n.loadingSemanticLabel,
              ),
            ),
          ),
          QuotePageError(:final failure) => Scaffold(
            appBar: AppBar(),
            body: _Message(
              text: failure.message(context.l10n),
              onRetry: () => context.read<QuotePageBloc>().add(
                const QuotePageEvent.started(),
              ),
            ),
          ),
          QuotePageReady(:final quotes, :final people) => switch (_indexOf(
            quotes,
          )) {
            Some(value: final start) => _Pages(
              quotes: quotes,
              start: start,
              people: people,
            ),
            None() => Scaffold(
              appBar: AppBar(),
              body: _Message(text: context.l10n.quoteGone),
            ),
          },
        },
      );

  Option<int> _indexOf(List<Quote> quotes) => id.flatMap(
    (id) => switch (quotes.indexWhere((q) => q.id == id)) {
      -1 => const None(),
      final index => Some(index),
    },
  );
}

/// The quotes as pages, opening on [start].
class _Pages extends HookWidget {
  const new({required this.quotes, required this.start, required this.people});

  final List<Quote> quotes;
  final int start;
  final PeopleDirectory people;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final pages = usePageController(initialPage: start);
    final current = useState(start);
    final quote = quotes[current.value.clamp(0, quotes.length - 1)];
    final bloc = context.read<QuotePageBloc>();
    return Scaffold(
      appBar: AppBar(
        actions: [
          FavoriteStamp(
            isFavorite: quote.isFavorite,
            child: AdaptiveIconButton(
              icon: quote.isFavorite ? AppIcons.favorite : AppIcons.notFavorite,
              label: quote.isFavorite
                  ? l10n.quoteUnfavoriteButton
                  : l10n.quoteFavoriteButton,
              emphasis: ButtonEmphasis.subtle,
              onPressed: () => bloc.add(QuotePageEvent.favoriteToggled(quote)),
            ),
          ),
          AdaptiveIconButton(
            icon: AppIcons.edit,
            label: l10n.quoteEditButton,
            emphasis: ButtonEmphasis.subtle,
            onPressed: () async {
              await EditQuoteRoute(id: quote.id.value).push<void>(context);
              bloc.add(const QuotePageEvent.started());
            },
          ),
          AdaptiveIconButton(
            icon: AppIcons.delete,
            label: l10n.quoteDeleteButton,
            emphasis: ButtonEmphasis.subtle,
            onPressed: () async {
              final confirmed = await confirmDestructiveAction(
                context,
                title: l10n.quoteDeleteTitle,
                message: l10n.quoteDeleteMessage,
                confirmLabel: l10n.quoteDeleteConfirm,
                cancelLabel: l10n.quoteDeleteCancel,
              );
              if (confirmed) bloc.add(QuotePageEvent.deleted(quote));
            },
          ),
        ],
      ),
      body: SafeArea(
        child: PageView.builder(
          controller: pages,
          itemCount: quotes.length,
          onPageChanged: (index) => current.value = index,
          itemBuilder: (context, index) => ConstrainedContent(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(context.spacing.md),
              child: QuoteScript(
                key: ValueKey(quotes[index].id),
                quote: quotes[index],
                people: people,
                onSpeakerPressed: (person) async {
                  await PersonRoute(id: person.id.value).push<void>(context);
                  bloc.add(const QuotePageEvent.started());
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const new({required this.text, this.onRetry});

  final String text;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: EdgeInsets.all(context.spacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            liveRegion: true,
            child: Text(text, textAlign: TextAlign.center),
          ),
          if (onRetry case final VoidCallback retry) ...[
            SizedBox(height: context.spacing.sm),
            AdaptiveButton(
              label: context.l10n.retryButtonLabel,
              onPressed: retry,
            ),
          ],
        ],
      ),
    ),
  );
}
